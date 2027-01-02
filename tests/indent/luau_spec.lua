local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/luau', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Luau:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('types.luau', { on_line = 1, text = 'z: number,', indent = 2 })
    run:new_line('types.luau', { on_line = 4, text = 'x = 1', indent = 0 })
  end)
end)
