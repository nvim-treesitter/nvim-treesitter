local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/php_only', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent PHP without tags:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.php_only', { on_line = 4, text = 'private int $y;', indent = 4 })
    run:new_line('basic.php_only', { on_line = 8, text = '$a = 1;', indent = 8 })
    run:new_line('basic.php_only', { on_line = 10, text = '$a = 1;', indent = 16 })
    run:new_line('basic.php_only', { on_line = 16, text = '0,', indent = 12 })
    run:new_line('basic.php_only', { on_line = 19, text = '$a = 1;', indent = 8 })
  end)
end)
