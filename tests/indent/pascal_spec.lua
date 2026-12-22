local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/pascal', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Pascal:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.pas', { on_line = 4, text = 'Z: Integer;', indent = 4 })
    run:new_line('basic.pas', { on_line = 13, text = 'I := 0;', indent = 2 })
    run:new_line('basic.pas', { on_line = 16, text = 'procedure B;', indent = 0 })
    run:new_line('basic.pas', { on_line = 18, text = 'WriteLn(1);', indent = 2 })
  end)
end)
