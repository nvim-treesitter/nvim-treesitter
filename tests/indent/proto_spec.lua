local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/proto', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Protocol Buffers:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.proto', { on_line = 3, text = 'int32 x = 4;', indent = 2 })
    run:new_line('basic.proto', { on_line = 5, text = 'C = 2;', indent = 4 })
    run:new_line('basic.proto', { on_line = 8, text = 'int32 x = 4;', indent = 2 })
    run:new_line('basic.proto', { on_line = 9, text = 'message A {}', indent = 0 })
  end)
end)
