local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/ocaml', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent OCaml:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.ml', { on_line = 1, text = 'type u = int', indent = 2 })
    run:new_line('basic.ml', { on_line = 2, text = 'z : int;', indent = 4 })
    run:new_line('basic.ml', { on_line = 8, text = '| 0 -> 1', indent = 2 })
    run:new_line('basic.ml', { on_line = 12, text = 'print_int 0;', indent = 2 })
    run:new_line('basic.ml', { on_line = 13, text = 'print_int 0;', indent = 4 })
  end)
end)
