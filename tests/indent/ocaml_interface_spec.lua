local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/ocaml_interface', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent OCaml interface:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.mli', { on_line = 1, text = 'type u = int', indent = 2 })
    run:new_line('basic.mli', { on_line = 2, text = 'z : int;', indent = 4 })
    run:new_line('basic.mli', { on_line = 8, text = 'type u = int', indent = 0 })
  end)
end)
