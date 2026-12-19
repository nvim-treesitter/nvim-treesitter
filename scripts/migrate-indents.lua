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

---@alias Item { kind: 'comment'|'blank'|'pattern', text: string, line: integer }

--- Splits the source of a query into comments, blank lines and top-level patterns.
---@param src string
---@return Item[]
local function split(src)
  local items = {} ---@type Item[]
  local i, n, line = 1, #src, 1
  while i <= n do
    local c = src:sub(i, i)
    if c == '\n' then
      items[#items + 1] = { kind = 'blank', text = '', line = line }
      i, line = i + 1, line + 1
    elseif c == ' ' or c == '\t' then
      i = i + 1
    elseif c == ';' then
      local j = src:find('\n', i, true) or n + 1
      items[#items + 1] = { kind = 'comment', text = src:sub(i, j - 1), line = line }
      i, line = j + 1, line + 1
    else
      -- a pattern: up to the end of the line on which its brackets are balanced
      local depth, j, in_string = 0, i, false
      while j <= n do
        local d = src:sub(j, j)
        if in_string then
          if d == '\\' then
            j = j + 1
          elseif d == '"' then
            in_string = false
          end
        elseif d == '"' then
          in_string = true
        elseif d == ';' then
          j = (src:find('\n', j, true) or n + 1) - 1
        elseif d == '(' or d == '[' then
          depth = depth + 1
        elseif d == ')' or d == ']' then
          depth = depth - 1
        elseif d == '\n' and depth == 0 then
          break
        end
        j = j + 1
      end
      local text = src:sub(i, j - 1)
      items[#items + 1] = { kind = 'pattern', text = text, line = line }
      line = line + select(2, text:gsub('\n', '')) + 1
      i = j + 1
    end
  end
  return items
end

--- Removes the comments (outside of strings) from a pattern.
---@param pattern string
---@return string
local function strip_comments(pattern)
  local out = {} ---@type string[]
  local in_string = false
  local i = 1
  while i <= #pattern do
    local c = pattern:sub(i, i)
    if in_string then
      out[#out + 1] = c
      if c == '\\' then
        i = i + 1
        out[#out + 1] = pattern:sub(i, i)
      elseif c == '"' then
        in_string = false
      end
    elseif c == '"' then
      in_string = true
      out[#out + 1] = c
    elseif c == ';' then
      i = (pattern:find('\n', i, true) or #pattern + 1) - 1
    else
      out[#out + 1] = c
    end
    i = i + 1
  end
  return table.concat(out)
end

--- Migrates the source of an indent query.
---@param src string
---@return string migrated
---@return string[] manual constructs that have to be migrated by hand
local function migrate(src)
  local out = {} ---@type string[]
  local pending = {} ---@type string[] comments directly above the next pattern
  local manual = {} ---@type string[]
  for _, item in ipairs(split(src)) do
    if item.kind == 'comment' then
      pending[#pending + 1] = item.text
    elseif item.kind == 'blank' then
      vim.list_extend(out, pending)
      out[#out + 1] = ''
      pending = {}
    else
      local text = item.text
      for _, name in ipairs({ '@indent%.dedent', '@indent%.align', '#set! indent%.[%w_]+' }) do
        for found in strip_comments(text):gmatch(name) do
          manual[#manual + 1] = ('line %d: %s'):format(item.line, found)
        end
      end
      text = text:gsub('[ \t]*@indent%.end%f[^%w_.]', '')
      text = text:gsub('@indent%.begin%f[^%w_.]', '@indent')
      text = text:gsub('@indent%.branch%f[^%w_.]', '@outdent')
      text = text:gsub('@indent%.auto%f[^%w_.]', '@opaque')
      text = text:gsub('@indent%.ignore%f[^%w_.]', '@opaque')
      -- (the same capture twice on a node, e.g. after `@indent.auto @indent.ignore`)
      text = text:gsub('(@[%w_.]+) %1%f[^%w_.]', '%1')
      if strip_comments(text):gsub('@_', ''):find('@%l') then
        vim.list_extend(out, pending)
        out[#out + 1] = text
      end
      -- (else the pattern only ended scopes: it is dropped, with its comment)
      pending = {}
    end
  end
  vim.list_extend(out, pending)
  local migrated = table.concat(out, '\n'):gsub('\n\n\n+', '\n\n'):gsub('^\n+', ''):gsub('\n+$', '')
  return migrated .. '\n', manual
end

if #_G.arg == 0 then
  io.stderr:write('usage: nvim -l scripts/migrate-indents.lua path/to/indents.scm ...\n')
  os.exit(1)
end

local needs_work = false
for _, file in ipairs(_G.arg) do
  local f = assert(io.open(file, 'r'))
  local src = f:read('*a')
  f:close()
  local migrated, manual = migrate(src)
  if migrated ~= src then
    f = assert(io.open(file, 'w'))
    f:write(migrated)
    f:close()
  end
  if #manual > 0 then
    needs_work = true
    print(('%s: migrated, except (to be migrated by hand):'):format(file))
    for _, m in ipairs(manual) do
      print('  ' .. m)
    end
  elseif migrated ~= src then
    print(('%s: migrated'):format(file))
  else
    print(('%s: nothing to migrate'):format(file))
  end
end
os.exit(needs_work and 2 or 0)
