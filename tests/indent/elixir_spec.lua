local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/elixir', {
  tabstop = 2,
  shiftwidth = 2,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent Elixir:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('strings.ex', { on_line = 9, text = 'foo()', indent = 2 })
    run:new_line('strings.ex', { on_line = 19, text = 'foo()', indent = 4 })
    run:new_line('strings.ex', { on_line = 22, text = 'text', indent = 6 })
    run:new_line('strings.ex', { on_line = 23, text = 'text', indent = 8 })
  end)
end)
