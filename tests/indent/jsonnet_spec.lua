local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/jsonnet', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Jsonnet:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.jsonnet', { on_line = 6, text = 'x: 1,', indent = 2 })
    run:new_line('basic.jsonnet', { on_line = 8, text = "'c',", indent = 4 })
    run:new_line('basic.jsonnet', { on_line = 3, text = "'Hi';", indent = 2 })
    run:new_line('basic.jsonnet', { on_line = 12, text = 'y: 2,', indent = 4 })
  end)
end)
