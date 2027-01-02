local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/gdshader', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent GDShader:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.gdshader', { on_line = 5, text = 'float range;', indent = 4 })
    run:new_line('basic.gdshader', { on_line = 16, text = 'float x = 1.0;', indent = 4 })
    run:new_line('basic.gdshader', { on_line = 18, text = 'tex.a = 0.0;', indent = 8 })
    run:new_line('basic.gdshader', { on_line = 27, text = 'tex.r = 0.0;', indent = 12 })
    run:new_line('basic.gdshader', { on_line = 11, text = 'x,', indent = 8 })
  end)
end)
