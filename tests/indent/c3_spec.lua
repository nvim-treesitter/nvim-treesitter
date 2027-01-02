local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/c3', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent C3:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.c3', { on_line = 4, text = 'int z;', indent = 4 })
    run:new_line('basic.c3', { on_line = 12, text = 'a = 1;', indent = 8 })
    run:new_line('basic.c3', { on_line = 13, text = 'a = 1;', indent = 8 })
    run:new_line('basic.c3', { on_line = 14, text = 'a = 1;', indent = 4 })
    run:new_line('basic.c3', { on_line = 27, text = 'int c;', indent = 0 })
  end)
end)
