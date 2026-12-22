local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/d', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent D:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.d', { on_line = 4, text = 'int z;', indent = 4 })
    run:new_line('basic.d', { on_line = 12, text = 'a = 1;', indent = 8 })
    run:new_line('basic.d', { on_line = 14, text = 'a = 1;', indent = 4 })
    run:new_line('basic.d', { on_line = 24, text = 'int c;', indent = 0 })
  end)
end)
