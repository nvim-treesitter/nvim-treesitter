local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/latex', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent LaTeX:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.tex', { on_line = 15, text = [[\item zero]], indent = 2 })
    run:new_line('basic.tex', { on_line = 20, text = [[\item more]], indent = 6 })
    run:new_line('basic.tex', { on_line = 25, text = [[x = 1]], indent = 2 })
    run:new_line('basic.tex', { on_line = 32, text = [[x]], indent = 2 })
    run:new_line('basic.tex', { on_line = 37, text = [[z &= 3]], indent = 6 })
    run:new_line('basic.tex', { on_line = 8, text = [[Text]], indent = 0 })
    run:new_line('basic.tex', { on_line = 55, text = [[and more]], indent = 4 })
  end)
end)
