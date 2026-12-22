local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner
local runner = Runner:new('tests/indent/html', {
  tabstop = 2,
  shiftwidth = 2,
  expandtab = true,
})

t.describe('indent HTML:', function()
  t.describe('whole file:', function()
    runner:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    runner:new_line('start_tag.html', { on_line = 1, text = 'anything', indent = 0 })
    runner:new_line('start_tag.html', { on_line = 4, text = 'anything', indent = 4 })
    runner:new_line('start_tag.html', { on_line = 6, text = 'charset = utf-8', indent = 6 })
    runner:new_line('start_tag.html', { on_line = 6, text = '>', indent = 4 })
    runner:new_line('start_tag.html', { on_line = 6, text = '/>', indent = 4 })
    runner:new_line('issue-3986.html', { on_line = 3, text = 'indent once', indent = 2 })
    runner:new_line('self_closing_tag.html', { on_line = 10, text = 'Something', indent = 4 })
    runner:new_line('self_closing_tag.html', { on_line = 12, text = 'disabled', indent = 6 })
    runner:new_line('self_closing_tag.html', { on_line = 12, text = '/>', indent = 4 })
    runner:new_line('script_style.html', { on_line = 5, text = 'body', indent = 2 })
    runner:new_line('script_style.html', { on_line = 6, text = '<div></div>', indent = 2 })
    runner:new_line('script_style.html', { on_line = 9, text = 'const x = 1', indent = 2 })
    runner:new_line('script_style.html', { on_line = 11, text = 'Text', indent = 2 })
    runner:new_line('optional_end_tags.html', { on_line = 3, text = '<li>', indent = 4 })
    runner:new_line('optional_end_tags.html', { on_line = 12, text = '<p>', indent = 2 })
    runner:new_line('optional_end_tags.html', { on_line = 25, text = '<td>', indent = 8 })
    runner:new_line('svg_image.html', { on_line = 2, text = '<desc></desc>', indent = 4 })
    runner:new_line('script_in_open_element.html', { on_line = 7, text = 'Text', indent = 2 })
  end)
end)
