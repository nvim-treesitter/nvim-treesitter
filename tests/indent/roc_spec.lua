local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/roc', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = false,
})

t.describe('indent Roc:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('constructs.roc', { on_line = 24, text = 'x : Str,', indent = 1 })
    run:new_line('constructs.roc', { on_line = 15, text = 'x', indent = 2 })
    run:new_line('constructs.roc', { on_line = 18, text = 'x', indent = 4 })
    run:new_line('constructs.roc', { on_line = 39, text = 'x', indent = 3 })
    run:new_line('constructs.roc', { on_line = 48, text = 'x', indent = 2 })
    run:new_line('constructs.roc', { on_line = 68, text = 'x = 1', indent = 0 })
    run:new_line('constructs.roc', { on_line = 72, text = 'x', indent = 2 })
    run:new_line('unfinished_function.roc', { on_line = 2, text = 'a', indent = 1 })
    run:new_line('unfinished_block.roc', { on_line = 2, text = 'a', indent = 2 })
    run:new_line('unfinished_match.roc', { on_line = 2, text = 'dog', indent = 2 })
    run:new_line('unfinished_else.roc', { on_line = 4, text = '2', indent = 2 })
  end)
end)
