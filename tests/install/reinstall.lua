#!/usr/bin/env -S nvim -l
-- Installs a parser, loads it and installs it again (on Windows, a loaded parser can be neither
-- overwritten nor deleted), then checks that a new Nvim can load the result. Run by CI on Windows,
-- where the tests in install_spec.lua do not run.
vim.opt.rtp:append('.')

local LANG = 'ini'
local ts = require('nvim-treesitter')
assert(ts.install({ LANG }):wait(300000), 'install failed')
vim.o.rtp = vim.o.rtp -- (find the install directory if it did not exist at startup)
assert(vim.treesitter.language.add(LANG), 'installed parser cannot be loaded')
assert(ts.install({ LANG }, { force = true }):wait(300000), 'reinstall failed')

local check = ('lua if not vim.treesitter.language.add(%q) then vim.cmd.cq() end'):format(LANG)
local nvim = vim.system({ vim.v.progpath, '-u', 'NONE', '--headless', '+' .. check, '+q' }):wait()
assert(nvim.code == 0, 'reinstalled parser cannot be loaded')
print('Reinstalled the loaded parser')
