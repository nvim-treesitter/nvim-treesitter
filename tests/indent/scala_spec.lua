local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/scala', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Scala:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.scala', { on_line = 3, text = 'val a = 1', indent = 2 })
    run:new_line('basic.scala', { on_line = 6, text = 'val a = 1', indent = 4 })
    run:new_line('basic.scala', { on_line = 7, text = 'val a = 1', indent = 6 })
    run:new_line('basic.scala', { on_line = 10, text = 'case 0 => 1', indent = 6 })
    run:new_line('basic.scala', { on_line = 13, text = 'val a = 1', indent = 4 })
    run:new_line('basic.scala', { on_line = 19, text = 'val a = 1', indent = 0 })
  end)
end)
