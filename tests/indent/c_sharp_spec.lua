local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/c_sharp', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent C#:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.cs', { on_line = 19, text = '{', indent = 4 })
    run:new_line('basic.cs', { on_line = 8, text = 'void Draw();', indent = 8 })
    run:new_line('basic.cs', { on_line = 37, text = '{', indent = 12 })
    run:new_line('basic.cs', { on_line = 39, text = '"x",', indent = 20 })
    run:new_line('basic.cs', { on_line = 68, text = 'x++;', indent = 20 })
    run:new_line('basic.cs', { on_line = 45, text = 'x++;', indent = 16 })
  end)
end)
