local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/bp', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Blueprint:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('Android.bp', { on_line = 5, text = 'x: 1,', indent = 4 })
    run:new_line('Android.bp', { on_line = 8, text = '"c.c",', indent = 8 })
    run:new_line('Android.bp', { on_line = 10, text = 'x: 1,', indent = 4 })
    run:new_line('Android.bp', { on_line = 16, text = 'y = 1', indent = 0 })
  end)
end)
