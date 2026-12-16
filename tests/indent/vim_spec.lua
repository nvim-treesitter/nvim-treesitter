local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/vim', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Vim:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('blocks.vim', { on_line = 1, text = 'let y = 1', indent = 2 })
    run:new_line('blocks.vim', { on_line = 3, text = 'echo 0', indent = 4 })
    run:new_line('blocks.vim', { on_line = 4, text = 'echo 0', indent = 4 })
    run:new_line('blocks.vim', { on_line = 4, text = 'else', indent = 2 }, '4, else')
    run:new_line('blocks.vim', { on_line = 7, text = 'echo 0', indent = 4 })
    run:new_line('blocks.vim', { on_line = 9, text = 'echo 0', indent = 2 })
    run:new_line('blocks.vim', { on_line = 10, text = 'echo 0', indent = 4 })
    run:new_line('blocks.vim', { on_line = 11, text = 'endfor', indent = 2 })
    run:new_line('blocks.vim', { on_line = 16, text = 'echo 0', indent = 4 })
    run:new_line('blocks.vim', { on_line = 18, text = 'echo 0', indent = 4 })
    run:new_line('blocks.vim', { on_line = 24, text = 'echo 0', indent = 0 })
    run:new_line('blocks.vim', { on_line = 26, text = 'echo 0', indent = 0 })
    run:new_line('continuation.vim', { on_line = 3, text = "\\ 'c': 3,", indent = 8 })
    run:new_line('continuation.vim', { on_line = 5, text = 'echo 0', indent = 2 })
    run:new_line('continuation.vim', { on_line = 7, text = 'echo 0', indent = 2 })
    run:new_line('heredoc.vim', { on_line = 3, text = '2,', indent = 4 })
    run:new_line('heredoc.vim', { on_line = 6, text = 'echo 0', indent = 2 })
    run:new_line('unfinished.vim', { on_line = 1, text = 'echo 0', indent = 2 })
    run:new_line('unfinished.vim', { on_line = 2, text = 'echo 0', indent = 4 })
    run:new_line('unfinished.vim', { on_line = 2, text = 'endif', indent = 2 }, '2, endif')
  end)
end)
