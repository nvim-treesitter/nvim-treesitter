local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/rst', {
  tabstop = 3,
  shiftwidth = 3,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent reStructuredText:', function()
  t.describe('whole file:', function()
    -- (indentation is part of the syntax)
    run:whole_file('.')
  end)

  t.describe('new line:', function()
    run:new_line('basic.rst', { on_line = 7, text = [[more text]], indent = 2 })
    run:new_line('basic.rst', { on_line = 8, text = [[more text]], indent = 2 })
    run:new_line('basic.rst', { on_line = 11, text = [[more text]], indent = 4 })
    run:new_line('basic.rst', { on_line = 14, text = [[more text]], indent = 3 })
    run:new_line('basic.rst', { on_line = 17, text = [[Text]], indent = 3 })
    run:new_line('basic.rst', { on_line = 19, text = [[more]], indent = 3 })
    run:new_line('basic.rst', { on_line = 5, text = [[more]], indent = 0 })
  end)
end)
