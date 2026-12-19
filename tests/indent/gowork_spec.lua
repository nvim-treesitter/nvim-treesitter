local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/gowork', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = false,
})

t.describe('indent go.work:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('go.work', { on_line = 3, text = './tools', indent = 1 })
    run:new_line('go.work', { on_line = 4, text = './tools', indent = 1 })
    run:new_line('go.work', { on_line = 1, text = 'toolchain go1.22.0', indent = 0 })
  end)
end)
