local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/typescript', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent TypeScript:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('types.ts', { on_line = 1, text = 'z: number;', indent = 2 })
    run:new_line('types.ts', { on_line = 3, text = 'z: number;', indent = 2 })
    run:new_line('types.ts', { on_line = 4, text = 'const x = 1;', indent = 0 })
    run:new_line('types.ts', { on_line = 6, text = 'Blue,', indent = 2 })
    run:new_line('types.ts', { on_line = 13, text = 'other: boolean;', indent = 4 })
    run:new_line('types.ts', { on_line = 15, text = 'other: boolean;', indent = 2 })
    run:new_line('types.ts', { on_line = 21, text = 'return;', indent = 4 })
    run:new_line('types.ts', { on_line = 27, text = '1 +', indent = 4 })
  end)
end)
