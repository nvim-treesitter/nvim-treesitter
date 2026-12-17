local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/ruby', {
  shiftwidth = 2,
  expandtab = true,
})

t.describe('indent Ruby:', function()
  t.describe('whole file:', function()
    run:whole_file('.', {
      scratch = true,
      -- `self.` followed by `end` is parsed as a call of the method `end`
      expected_failures = { './period-issue-3364.rb' },
    })
  end)

  t.describe('new line:', function()
    run:new_line('indent-unless.rb', { on_line = 1, text = 'stmt', indent = 2 })
    run:new_line('indent-assignment.rb', { on_line = 1, text = '1 +', indent = 2 })
    run:new_line('indent-parenthesized-statements.rb', { on_line = 1, text = 'stmt', indent = 2 })
    run:new_line('indent-rescue.rb', { on_line = 1, text = 'rescue', indent = 0 })
    run:new_line('indent-ensure.rb', { on_line = 1, text = 'ensure', indent = 0 })
  end)
end)
