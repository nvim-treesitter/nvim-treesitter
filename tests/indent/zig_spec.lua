local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner
--local XFAIL = require("tests.indent.common").XFAIL

local run = Runner:new('tests/indent/zig', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 4,
  expandtab = true,
})

t.describe('indent Zig:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new lines:', function()
    run:new_line('pr-3269.zig', { on_line = 5, text = 'return;', indent = 4 })
    run:new_line('pr-3269.zig', { on_line = 6, text = '', indent = 0 })
    run:new_line('constructs.zig', { on_line = 1, text = 'NotFound,', indent = 4 })
    run:new_line('constructs.zig', { on_line = 6, text = 'const a = 1;', indent = 4 })
    run:new_line('constructs.zig', { on_line = 54, text = 'x = 1;', indent = 8 })
    run:new_line('constructs.zig', { on_line = 81, text = '.adapt()', indent = 8 })
    run:new_line('constructs.zig', { on_line = 95, text = 'return;', indent = 4 })
    run:new_line('if_else.zig', { on_line = 4, text = 'else', indent = 4 })
    run:new_line('if_else.zig', { on_line = 9, text = 'else', indent = 4 })
    run:new_line('if_else.zig', { on_line = 12, text = 'else', indent = 8 })
    run:new_line('if_else.zig', { on_line = 12, text = 'else => 3,', indent = 8 }, 'switch case')
    run:new_line('unfinished_value.zig', { on_line = 2, text = 'foo', indent = 8 })
    run:new_line('unfinished_error_set.zig', { on_line = 1, text = 'A', indent = 4 })
  end)
end)
