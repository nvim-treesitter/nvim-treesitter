local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/tcl', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Tcl:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('strings.tcl', { on_line = 1, text = 'bar', indent = 4 })
    run:new_line('strings.tcl', { on_line = 4, text = 'bar', indent = 4 })
  end)
end)
