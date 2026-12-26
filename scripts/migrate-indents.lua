#!/usr/bin/env -S nvim -l
-- Migrates indent queries from the previous captures to the current ones (see "Migrating indent
-- queries" in CONTRIBUTING.md):
--
--   nvim -l scripts/migrate-indents.lua path/to/indents.scm ...
--
-- The files are changed in place:
--
--   @indent.begin               -> @indent
--   @indent.branch              -> @outdent
--   @indent.auto, @indent.ignore -> @opaque
--   @indent.end                 -> removed (a scope ends with its node); a pattern that is left
--                                  without captures is removed, with the comment directly above it
--
-- `@indent.dedent`, `@indent.align` and the `indent.*` properties have no direct counterpart. They
-- are left as they are and reported, to be migrated by hand.

local ts = vim.treesitter

local RENAMED = {
  ['indent.begin'] = 'indent',
  ['indent.branch'] = 'outdent',
  ['indent.auto'] = 'opaque',
  ['indent.ignore'] = 'opaque',
}
local MANUAL = { ['indent.dedent'] = true, ['indent.align'] = true }

-- (queries are parsed with the `query` parser bundled with Nvim)
local query = ts.query.parse(
  'query',
  [[
    (capture (identifier) @capture)
    (predicate
      (identifier) @_set (#eq? @_set "set")
      (parameters . (identifier) @property (#lua-match? @property "^indent%.")))
  ]]
)

--- Migrates the source of an indent query.
---@param src string
---@return string migrated
---@return string[] manual constructs that have to be migrated by hand
local function migrate(src)
  local lines = vim.split(src, '\n')
  local root = ts.get_string_parser(src, 'query'):parse()[1]:root()
  local edits = {} ---@type [integer, integer, integer, string][] row, start col, end col, new text
  local dropped = {} ---@type table<integer,true> rows
  local manual = {} ---@type string[]

  for pattern in root:iter_children() do
    local first, _, last = pattern:range()
    local kept = pattern:type() == 'comment' and 1 or 0 ---@type integer
    local seen = {} ---@type table<string,true> captures on a node
    for id, node in query:iter_captures(pattern, src) do
      local name = ts.get_node_text(node, src)
      local row, col, _, end_col = node:range()
      if query.captures[id] == 'property' then
        manual[#manual + 1] = ('line %d: #set! %s'):format(row + 1, name)
      elseif query.captures[id] == 'capture' then
        local new = RENAMED[name] or name
        local key = assert(assert(node:parent()):parent()):id() .. new
        if name == 'indent.end' or seen[key] then
          -- with the "@" and the whitespace before it
          col = #assert(lines[row + 1]):sub(1, col - 1):gsub('[ \t]*$', '')
          edits[#edits + 1] = { row, col, end_col, '' }
        else
          seen[key] = true
          edits[#edits + 1] = { row, col, end_col, new }
          kept = kept + (name:sub(1, 1) == '_' and 0 or 1)
          if MANUAL[name] then
            manual[#manual + 1] = ('line %d: @%s'):format(row + 1, name)
          end
        end
      end
    end
    if kept == 0 then
      -- the pattern only ended scopes: drop it, with the comment directly above it
      while first > 0 and assert(lines[first]):find('^%s*;') do
        first = first - 1
      end
      for row = first, last do
        dropped[row] = true
      end
    end
  end

  for i = #edits, 1, -1 do
    local row, col, end_col, text = unpack(edits[i])
    local line = assert(lines[row + 1])
    lines[row + 1] = line:sub(1, col) .. text .. line:sub(end_col + 1)
  end
  local out = {} ---@type string[]
  for i, line in ipairs(lines) do
    if not dropped[i - 1] then
      out[#out + 1] = line
    end
  end
  local migrated = table.concat(out, '\n'):gsub('\n\n\n+', '\n\n'):gsub('^\n+', ''):gsub('\n+$', '')
  return migrated .. '\n', manual
end

if #_G.arg == 0 then
  io.stderr:write('usage: nvim -l scripts/migrate-indents.lua path/to/indents.scm ...\n')
  os.exit(1)
end

local needs_work = false
for _, file in ipairs(_G.arg) do
  local src = vim.fn.readblob(file)
  local migrated, manual = migrate(src)
  if migrated ~= src then
    vim.fn.writefile(migrated, file)
  end
  if #manual > 0 then
    needs_work = true
    print(('%s: migrated, except (to be migrated by hand):'):format(file))
    print('  ' .. table.concat(manual, '\n  '))
  else
    print(('%s: %s'):format(file, migrated ~= src and 'migrated' or 'nothing to migrate'))
  end
end
os.exit(needs_work and 2 or 0)
