local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/hurl', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Hurl:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.hurl', { on_line = 2, text = '"x": 1,', indent = 2 })
    run:new_line('basic.hurl', { on_line = 4, text = '0,', indent = 4 })
    run:new_line('basic.hurl', { on_line = 7, text = '"x": 1,', indent = 2 })
  end)
end)
