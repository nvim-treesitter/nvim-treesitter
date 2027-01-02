local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/kotlin', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Kotlin:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.kt', { on_line = 5, text = 'fun name(): String', indent = 4 })
    run:new_line('basic.kt', { on_line = 23, text = 'println(radius)', indent = 12 })
    run:new_line('basic.kt', { on_line = 24, text = '"x",', indent = 16 })
    run:new_line('basic.kt', { on_line = 43, text = 'radius > 0 -> "medium"', indent = 12 })
    run:new_line('basic.kt', { on_line = 36, text = '.sorted()', indent = 12 })
    run:new_line('basic.kt', { on_line = 68, text = 'println()', indent = 4 })
  end)
end)
