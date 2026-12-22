local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/hack', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Hack:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line(
      'basic.hack',
      { on_line = 10, text = 'public function name(): string;', indent = 2 }
    )
    run:new_line('basic.hack', { on_line = 20, text = 'echo 1;', indent = 6 })
    run:new_line('basic.hack', { on_line = 21, text = "'x',", indent = 8 })
    run:new_line('basic.hack', { on_line = 34, text = 'echo 1;', indent = 8 })
    run:new_line('basic.hack', { on_line = 25, text = '0,', indent = 8 })
  end)
end)
