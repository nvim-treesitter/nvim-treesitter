local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/vrl', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent VRL:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.vrl', { on_line = 1, text = '.x = 1', indent = 2 })
    run:new_line('basic.vrl', { on_line = 3, text = '.x = 1', indent = 4 })
    run:new_line('basic.vrl', { on_line = 7, text = '.x = 1', indent = 2 })
    run:new_line('basic.vrl', { on_line = 8, text = '.x = 1', indent = 0 })
    run:new_line('basic.vrl', { on_line = 9, text = '"c": 1,', indent = 2 })
  end)
end)
