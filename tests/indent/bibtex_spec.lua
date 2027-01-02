local t = require('test.testutil')
local Runner = require('tests.indent.common').Runner

local run = Runner:new('tests/indent/bibtex', {
  tabstop = 2,
  shiftwidth = 2,
  expandtab = true,
})

t.describe('indent BibTeX:', function()
  t.describe('whole file:', function()
    run:whole_file('.', { scratch = true })
  end)

  t.describe('new line:', function()
    run:new_line('test.bib', { on_line = 7, text = '@misc{a}', indent = 0 })
    run:new_line('test.bib', { on_line = 9, text = 'year = 2020,', indent = 2 })
    run:new_line('test.bib', { on_line = 10, text = 'D, E. and', indent = 12 })
    run:new_line('test.bib', { on_line = 11, text = 'year = 2020,', indent = 2 })
    run:new_line('test.bib', { on_line = 14, text = 'and', indent = 11 })
    run:new_line('test.bib', { on_line = 22, text = 'More', indent = 4 })
    run:new_line('test.bib', { on_line = 26, text = 'year = 2020,', indent = 2 })
    run:new_line('test.bib', { on_line = 27, text = '@misc{a}', indent = 0 })
  end)

  t.describe('new line in an unfinished entry:', function()
    run:new_line('unfinished.bib', { on_line = 1, text = 'year = 2020,', indent = 2 })
    run:new_line('unfinished.bib', { on_line = 4, text = 'month = jan,', indent = 2 })
    run:new_line('unfinished.bib', { on_line = 7, text = 'title', indent = 11 })
    run:new_line('unfinished.bib', { on_line = 10, text = 'title', indent = 11 })
    run:new_line('unfinished.bib', { on_line = 13, text = 'Text', indent = 4 })
    run:new_line('unfinished.bib', { on_line = 15, text = 'B', indent = 16 })
    run:new_line('unfinished.bib', { on_line = 18, text = 'spaces', indent = 11 })
  end)
end)
