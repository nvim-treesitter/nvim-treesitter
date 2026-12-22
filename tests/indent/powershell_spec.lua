local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/powershell', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent PowerShell:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.ps1', { on_line = 1, text = '$a = 1', indent = 4 })
    run:new_line('basic.ps1', { on_line = 2, text = '$a = 1', indent = 8 })
    run:new_line('basic.ps1', { on_line = 3, text = '$a = 1', indent = 12 })
    run:new_line('basic.ps1', { on_line = 8, text = '$a = 1', indent = 4 })
    run:new_line('basic.ps1', { on_line = 9, text = 'C = 3', indent = 8 })
    run:new_line('basic.ps1', { on_line = 14, text = '$a = 1', indent = 0 })
  end)
end)
