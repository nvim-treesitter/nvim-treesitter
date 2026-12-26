local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/cuda', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent CUDA:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.cu', { on_line = 1, text = 'int j;', indent = 2 })
    run:new_line('basic.cu', { on_line = 3, text = 'i = 0;', indent = 4 })
    run:new_line('basic.cu', { on_line = 7, text = 'i = 0;', indent = 2 })
    run:new_line('basic.cu', { on_line = 10, text = 'int j;', indent = 2 })
  end)
end)
