local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/lean', {
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Lean:', function()
  t.describe('whole file:', function()
    run:whole_file('.')
  end)

  t.describe('new line:', function()
    run:new_line('basic.lean', { on_line = 2, text = '| point', indent = 2 })
    run:new_line('basic.lean', { on_line = 7, text = 'z : Nat', indent = 2 })
    run:new_line('basic.lean', { on_line = 11, text = 'z := 0', indent = 2 })
    run:new_line('basic.lean', { on_line = 16, text = '"c",', indent = 2 })
    run:new_line('basic.lean', { on_line = 26, text = '(_ : a < b)', indent = 4 })
    run:new_line('basic.lean', { on_line = 28, text = 'skip', indent = 2 })
    run:new_line('basic.lean', { on_line = 35, text = 'skip', indent = 4 })
    run:new_line('basic.lean', { on_line = 44, text = 'skip', indent = 4 })
    run:new_line('basic.lean', { on_line = 54, text = 'let y := 1', indent = 2 })
    run:new_line('basic.lean', { on_line = 56, text = 'n := n + 1', indent = 4 })
    run:new_line('basic.lean', { on_line = 57, text = 'n := n + 1', indent = 6 })
    run:new_line('basic.lean', { on_line = 59, text = 'n := n + 1', indent = 6 })
    run:new_line('basic.lean', { on_line = 64, text = 'let y := 1', indent = 4 })
    run:new_line('basic.lean', { on_line = 70, text = 'foo', indent = 4 })
    run:new_line('basic.lean', { on_line = 72, text = 'foo', indent = 4 })
    run:new_line('basic.lean', { on_line = 74, text = 'foo', indent = 4 })
    run:new_line('basic.lean', { on_line = 81, text = 'let y := 1', indent = 4 })
    run:new_line('unfinished_body.lean', { on_line = 1, text = 'x', indent = 2 })
    run:new_line('unfinished_by.lean', { on_line = 1, text = 'exact h', indent = 2 })
    run:new_line('unfinished_do.lean', { on_line = 1, text = 'return 1', indent = 2 })
    run:new_line('unfinished_for.lean', { on_line = 2, text = 'foo x', indent = 4 })
    run:new_line('unfinished_match.lean', { on_line = 3, text = '1', indent = 4 })
    run:new_line('unfinished_signature.lean', { on_line = 1, text = '(h : p) :', indent = 4 })
  end)
end)
