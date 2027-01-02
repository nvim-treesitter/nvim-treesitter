local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/xml', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent XML:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('style.svg', { on_line = 3, text = 'b: c;', indent = 6 })
    run:new_line('style.svg', { on_line = 10, text = '<path/>', indent = 4 })
    run:new_line('style.svg', { on_line = 12, text = '<g/>', indent = 2 })
  end)
end)
