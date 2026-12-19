local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/perl', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Perl:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.pl', { on_line = 5, text = [[x => 1,]], indent = 4 })
    run:new_line('basic.pl', { on_line = 7, text = [['c',]], indent = 8 })
    run:new_line('basic.pl', { on_line = 16, text = [[my $x = 1;]], indent = 4 })
    run:new_line('basic.pl', { on_line = 18, text = [[warn 'x';]], indent = 8 })
    run:new_line('basic.pl', { on_line = 19, text = [['x',]], indent = 12 })
    run:new_line('basic.pl', { on_line = 24, text = [[warn 'x';]], indent = 8 })
    run:new_line('basic.pl', { on_line = 31, text = [[if $tag;]], indent = 8 })
    run:new_line('basic.pl', { on_line = 41, text = [[more text]], indent = 0 })
  end)
end)
