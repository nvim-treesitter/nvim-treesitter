local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/cue', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = false,
})

t.describe('indent CUE:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.cue', { on_line = 3, text = '"math"', indent = 1 })
    run:new_line('basic.cue', { on_line = 8, text = 'age: int', indent = 1 })
    run:new_line('basic.cue', { on_line = 10, text = '"c",', indent = 2 })
    run:new_line('basic.cue', { on_line = 13, text = 'age: int', indent = 1 })
    run:new_line('basic.cue', { on_line = 17, text = 'x: 1', indent = 0 })
  end)
end)
