local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/rbs', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent RBS:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.rbs', { on_line = 1, text = 'X: Integer', indent = 2 })
    run:new_line('basic.rbs', { on_line = 2, text = 'attr_reader x: Integer', indent = 4 })
    run:new_line('basic.rbs', { on_line = 6, text = 'X: Integer', indent = 2 })
    run:new_line('basic.rbs', { on_line = 11, text = 'X: Integer', indent = 0 })
  end)
end)
