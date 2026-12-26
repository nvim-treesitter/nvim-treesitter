#!/usr/bin/env -S nvim -l
-- Report node type changes between the pinned and the updated revisions of parsers
--
-- Usage:
-- nvim -l diff-node-types.lua [--base=<ref>] [lang ...]
--
-- Compares lua/nvim-treesitter/parsers.lua in the working tree against <ref> (default: HEAD).
-- Without languages, reports the parsers in $UPDATED_PARSERS (as set by update-parsers.lua).

vim.o.rtp = vim.o.rtp .. ',.'

local base = (_G.arg[1] or ''):match('^%-%-base=(.+)')
local langs = vim.list_slice(_G.arg, base and 2 or 1) ---@type string[]
if #langs == 0 then
  langs = vim.split(os.getenv('UPDATED_PARSERS') or '', ',%s*', { trimempty = true })
end

local new = require('nvim-treesitter.parsers')
local git = vim.system({ 'git', 'show', (base or 'HEAD') .. ':lua/nvim-treesitter/parsers.lua' })
local old_file = git:wait()
assert(old_file.code == 0, old_file.stderr)
local old = assert(load(assert(old_file.stdout)))() ---@type table<string,ParserInfo>

--- Download `src/node-types.json` of a parser at its revision
---@param info InstallInfo
---@return vim.SystemObj
local function fetch(info)
  local repo = info.url:gsub('^https://github%.com/', ''):gsub('%.git$', '')
  local path = (info.location and info.location .. '/' or '') .. 'src/node-types.json'
  local url = ('https://raw.githubusercontent.com/%s/%s/%s'):format(repo, info.revision, path)
  return vim.system({ 'curl', '-sSfL', '--retry', '3', url })
end

--- Visible named node types, anonymous nodes (quoted as in queries), and fields (`type.field`)
---@param json string
---@return table<string,table<string,true>>
local function collect(json)
  local named, anonymous, fields = {}, {}, {} ---@type table<string,true>, table<string,true>, table<string,true>
  -- named nodes may only occur as children of other nodes, so walk the whole tree
  local function walk(o)
    if type(o) == 'table' then
      if type(o.type) == 'string' and o.named == false then
        anonymous[vim.json.encode(o.type)] = true
      elseif type(o.type) == 'string' and o.named and not vim.startswith(o.type, '_') then
        named[o.type] = true
      end
      for _, v in pairs(o) do
        walk(v)
      end
    end
  end
  local node_types = vim.json.decode(json) ---@type table[]
  walk(node_types)
  for _, t in ipairs(node_types) do
    for field in pairs(type(t.fields) == 'table' and t.fields or {}) do
      fields[t.type .. '.' .. field] = true
    end
  end
  return { ['node types'] = named, ['anonymous nodes'] = anonymous, fields = fields }
end

--- Format the keys of `a` that are not in `b` as sorted list of inline code
---@param a table<string,true>
---@param b table<string,true>
---@return string
local function minus(a, b)
  local items = vim.tbl_filter(function(k)
    return not b[k]
  end, vim.tbl_keys(a))
  table.sort(items)
  return vim
    .iter(items)
    :map(function(s)
      -- inline code containing a backtick needs a longer delimiter
      return s:find('`') and ('`` %s ``'):format(s) or ('`%s`'):format(s)
    end)
    :join(', ')
end

--- Shorten commit hashes
---@param rev string
---@return string
local function short(rev)
  return rev:match('^%x+$') and rev:sub(1, 8) or rev
end

local lines = { '## Node type changes' }
for _, lang in ipairs(langs) do
  local o, n = old[lang] and old[lang].install_info, new[lang] and new[lang].install_info
  if not (o and n) then
    vim.list_extend(lines, { '', '### ' .. lang, '', (o and 'Removed' or 'New') .. ' parser.' })
  else
    vim.list_extend(
      lines,
      { '', ('### %s (%s → %s)'):format(lang, short(o.revision), short(n.revision)), '' }
    )
    local before, after = fetch(o), fetch(n)
    local b, a = before:wait(), after:wait()
    if b.stdout == '' or a.stdout == '' then -- (curl 8.14 can exit with 0 if `--retry` is used)
      local err = vim.trim(assert(b.stdout == '' and b.stderr or a.stderr)):match('[^\n]*$')
      lines[#lines + 1] = ('Node types unavailable (%s).'):format(err)
    else
      local old_types, new_types = collect(assert(b.stdout)), collect(assert(a.stdout))
      local count = #lines
      for _, kind in ipairs({ 'node types', 'anonymous nodes', 'fields' }) do
        local added = minus(new_types[kind], old_types[kind])
        local removed = minus(old_types[kind], new_types[kind])
        if added ~= '' then
          lines[#lines + 1] = ('- Added %s: %s'):format(kind, added)
        end
        if removed ~= '' then
          lines[#lines + 1] = ('- Removed %s: %s'):format(kind, removed)
        end
      end
      if #lines == count then
        lines[#lines + 1] = 'No node type changes.'
      end
    end
  end
end

print(table.concat(lines, '\n'))
