local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/glimmer_typescript', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Glimmer TypeScript:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.gts', { on_line = 3, text = 'age: number;', indent = 2 })
    run:new_line('basic.gts', { on_line = 7, text = 'x = 1;', indent = 2 })
    run:new_line('basic.gts', { on_line = 8, text = 'let a = 1;', indent = 4 })
    run:new_line('basic.gts', { on_line = 9, text = 'let a = 1;', indent = 6 })
    run:new_line('basic.gts', { on_line = 16, text = '<p>a</p>', indent = 6 })
  end)
end)
