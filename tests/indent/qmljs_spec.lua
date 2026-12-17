local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/qmljs', {
  tabstop = 4,
  shiftwidth = 4,
  softtabstop = 0,
  expandtab = true,
})

t.describe('indent QML:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('basic.qml', { on_line = 3, text = 'height: 100', indent = 4 })
    run:new_line('basic.qml', { on_line = 10, text = 'console.log(step)', indent = 8 })
    run:new_line('basic.qml', { on_line = 11, text = 'count++', indent = 12 })
    run:new_line('basic.qml', { on_line = 19, text = 'color: "red"', indent = 8 })
    run:new_line('basic.qml', { on_line = 31, text = 'State {}', indent = 8 })
  end)
end)
