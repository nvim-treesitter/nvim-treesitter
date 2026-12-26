local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/kdl', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent KDL:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.kdl', { on_line = 1, text = 'x 1', indent = 4 })
    run:new_line('basic.kdl', { on_line = 3, text = 'x 1', indent = 8 })
    run:new_line('basic.kdl', { on_line = 6, text = 'x 1', indent = 4 })
    run:new_line('basic.kdl', { on_line = 8, text = 'x 1', indent = 0 })
  end)
end)
