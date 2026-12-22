local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/cmake', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent CMake:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.cmake', { on_line = 1, text = 'set(B 1)', indent = 2 })
    run:new_line('basic.cmake', { on_line = 5, text = 'set(B 1)', indent = 2 })
    run:new_line('basic.cmake', { on_line = 6, text = 'set(B 1)', indent = 4 })
    run:new_line('basic.cmake', { on_line = 9, text = 'set(B 1)', indent = 0 })
    run:new_line('basic.cmake', { on_line = 11, text = 'set(B 1)', indent = 2 })
  end)
end)
