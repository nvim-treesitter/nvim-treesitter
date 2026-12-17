local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/gomod', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = false,
})

t.describe('indent go.mod:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('go.mod', { on_line = 5, text = 'example.com/x v1.0.0', indent = 1 })
    run:new_line('go.mod', { on_line = 6, text = 'example.com/x v1.0.0', indent = 1 })
    run:new_line('go.mod', { on_line = 3, text = 'toolchain go1.22.0', indent = 0 })
  end)
end)
