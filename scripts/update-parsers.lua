#!/usr/bin/env -S nvim -l
-- Update parsers to latest version (tier 1, stable) or commit (tier 2, unstable)
--
-- Usage:
-- nvim -l update-parsers.lua            # update all (stable and unstable) parsers
-- nvim -l update-parsers.lua --tier=1   # update stable parsers to latest version
-- nvim -l update-parsers.lua --tier=2   # update unstable parsers to latest commit

vim.opt.rtp:append('.')
local async = vim.async
local parsers = require('nvim-treesitter.parsers')

local tier = tonumber(table.concat(_G.arg, ' '):match('%-%-tier=(%d+)'))

--- Latest revision of a parser: the highest semver release tag (with or without `v` prefix) for
--- tier 1, the head of the (default) branch for tier 2.
---@async
---@param p ParserInfo
---@return string? revision
---@return string? err
local function latest(p)
  local info = assert(p.install_info)
  local cmd = p.tier == 1 and { 'git', 'ls-remote', '--tags', '--refs', info.url }
    or { 'git', 'ls-remote', info.url, info.branch and 'refs/heads/' .. info.branch or 'HEAD' }
  local r = async.await(3, vim.system, cmd, { text = true, timeout = 60000 }) --[[@as vim.SystemCompleted]]
  local stdout = r.stdout or ''
  if r.code ~= 0 then
    return nil, vim.trim(r.stderr or '')
  elseif p.tier == 2 then
    return stdout:match('^%x+')
  end
  local version, tag ---@type vim.Version?, string?
  for t in stdout:gmatch('refs/tags/(v?%d+%.%d+%.%d+)\n') do
    local v = vim.version.parse(t)
    if v and (not version or v > version) then
      version, tag = v, t
    end
  end
  return tag
end

local updates = {} ---@type string[]
local limit = async.semaphore(100)
async
  .run(function()
    for name, p in vim.spairs(parsers) do
      if p.install_info and p.tier <= 2 and (not tier or p.tier == tier) then
        async.run(function()
          local revision, err = limit:with(function()
            return latest(p)
          end)
          if err then
            print(('::warning::%s: %s'):format(name, err))
          elseif revision and revision ~= p.install_info.revision then
            p.install_info.revision = revision
            updates[#updates + 1] = name
          end
        end)
      end
    end
  end)
  :wait()

if #updates == 0 then
  print('All parsers up to date!')
  return
end

local stylua = vim
  .system({ 'stylua', '-' }, { stdin = '---@type nvim-ts.parsers\nreturn ' .. vim.inspect(parsers) })
  :wait()
assert(stylua.code == 0, stylua.stderr)
vim.fn.writefile(assert(stylua.stdout), 'lua/nvim-treesitter/parsers.lua')

table.sort(updates)
local update_list = table.concat(updates, ', ')
print('Updated parsers: ' .. update_list)
-- pass list to workflow
if vim.env.GITHUB_ENV then
  vim.fn.writefile({ 'UPDATED_PARSERS=' .. update_list }, vim.env.GITHUB_ENV, 'a')
end
