local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/enforce', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = false,
})

t.describe('indent Enforce Script:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.enforce', { on_line = 2, text = 'int m_Size;', indent = 1 })
    run:new_line('basic.enforce', { on_line = 6, text = 'int i;', indent = 2 })
    run:new_line('basic.enforce', { on_line = 8, text = 'int i;', indent = 3 })
    run:new_line('basic.enforce', { on_line = 10, text = 'int i;', indent = 2 })
    run:new_line('basic.enforce', { on_line = 20, text = 'int i;', indent = 0 })
  end)
end)
