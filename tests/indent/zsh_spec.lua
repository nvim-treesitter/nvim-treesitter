local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/zsh', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Zsh:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.zsh', { on_line = 3, text = 'local x', indent = 2 })
    run:new_line('basic.zsh', { on_line = 5, text = 'print 1', indent = 4 })
    run:new_line('basic.zsh', { on_line = 14, text = 'print $f', indent = 2 })
    run:new_line('basic.zsh', { on_line = 21, text = 'print 1', indent = 4 })
    run:new_line('basic.zsh', { on_line = 29, text = 'c.txt', indent = 2 })
  end)
end)
