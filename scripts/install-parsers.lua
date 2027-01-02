#!/usr/bin/env -S nvim -l
vim.opt.rtp:append('.')

local opts = { force = true, summary = true } ---@type InstallOptions
local languages = {} ---@type string[]
local update = false
for _, a in ipairs(_G.arg) do
  if a == '--generate' then
    opts.generate = true
  elseif a == '--update' then
    update = true
  elseif vim.startswith(a, '--max-jobs=') then
    opts.max_jobs = tonumber(a:match('%d+$'))
  else
    languages[#languages + 1] = a
  end
end

local ts = require('nvim-treesitter')
local task = (update and ts.update or ts.install)(#languages > 0 and languages or 'all', opts)
if not task:wait(30 * 60 * 1000) then
  os.exit(1)
end
