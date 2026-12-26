local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner
-- local XFAIL = require("tests.indent.common").XFAIL

local run = Runner:new('tests/indent/julia', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 4,
  expandtab = true,
})

t.describe('indent Julia:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('unfinished.jl', { on_line = 1, text = 'z = 1', indent = 4 })
    run:new_line('unfinished.jl', { on_line = 2, text = 'z = 1', indent = 4 })
    run:new_line('unfinished_else.jl', { on_line = 3, text = 'z', indent = 8 })
    run:new_line('unfinished_else.jl', { on_line = 4, text = 'z', indent = 8 })
    run:new_line('unfinished_catch.jl', { on_line = 4, text = 'h(e)', indent = 8 })
    run:new_line('unfinished_type.jl', { on_line = 1, text = 'Char,', indent = 4 })
    run:new_line('unfinished_type.jl', { on_line = 2, text = 'Char,', indent = 4 })
  end)
end)
