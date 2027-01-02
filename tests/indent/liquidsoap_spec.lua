local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/liquidsoap', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Liquidsoap:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.liq', { on_line = 1, text = 'z = 1', indent = 2 })
    run:new_line('basic.liq', { on_line = 2, text = 'z = 1', indent = 4 })
    run:new_line('basic.liq', { on_line = 4, text = 'z = 1', indent = 4 })
    run:new_line('basic.liq', { on_line = 6, text = 'z = 1', indent = 2 })
    run:new_line('basic.liq', { on_line = 8, text = 'z = 1', indent = 0 })
  end)
end)
