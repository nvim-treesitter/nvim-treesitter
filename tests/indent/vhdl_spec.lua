local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/vhdl', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent VHDL:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.vhd', { on_line = 2, text = 'rst : in std_logic;', indent = 4 })
    run:new_line('basic.vhd', { on_line = 8, text = 'signal a : bit;', indent = 2 })
    run:new_line('basic.vhd', { on_line = 12, text = 'count <= 0;', indent = 4 })
    run:new_line('basic.vhd', { on_line = 13, text = 'count <= 0;', indent = 6 })
  end)
end)
