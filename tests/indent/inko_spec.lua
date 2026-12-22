local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/inko', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Inko:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.inko', { on_line = 3, text = 'let @z: Int', indent = 2 })
    run:new_line('basic.inko', { on_line = 7, text = 'let a = 1', indent = 4 })
    run:new_line('basic.inko', { on_line = 8, text = 'let a = 1', indent = 6 })
    run:new_line('basic.inko', { on_line = 9, text = '2,', indent = 8 })
    run:new_line('basic.inko', { on_line = 16, text = 'case 0 -> 1', indent = 6 })
    run:new_line('basic.inko', { on_line = 21, text = 'let A = 1', indent = 0 })
  end)
end)
