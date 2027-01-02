#!/usr/bin/env -S nvim -l
vim.opt.rtp:append('.')
local parsers = require('nvim-treesitter.parsers')
local tiers = require('nvim-treesitter.config').tiers

local QUERIES = { 'highlights', 'folds', 'indents', 'injections', 'locals' }
local FLAGS = { injections = 'J' }
local NBSP = '\u{a0}' -- placeholder for a missing query

local rows = { 'Language | Tier | Queries', '-------- |:----:|:-------:' }
local footnotes = {} ---@type string[]
for name, p in vim.spairs(parsers) do
  local queries = vim
    .iter(QUERIES)
    :map(function(q)
      local exists = vim.uv.fs_stat(('runtime/queries/%s/%s.scm'):format(name, q))
      return exists and (FLAGS[q] or q:sub(1, 1):upper()) or NBSP
    end)
    :join('')
  rows[#rows + 1] = ('%s%s | %s | `%s`'):format(
    p.install_info and ('[%s](%s)'):format(name, p.install_info.url) or name .. ' (queries only)',
    p.readme_note and ('[^%s]'):format(name) or '',
    tiers[
      p.tier --[[@as integer]]
    ] or '',
    queries
  )
  if p.readme_note then
    footnotes[#footnotes + 1] = ('[^%s]: %s'):format(name, p.readme_note)
  end
end
local table_text = table.concat(vim.list_extend(rows, footnotes), '\n') .. '\n'

local readme = 'SUPPORTED_LANGUAGES.md'
local marker = '<!--parserinfo-->'
local old = vim.fn.readblob(readme)
local head, tail = old:match(('^(.-%s\n).*(%s.*)$'):format(vim.pesc(marker), vim.pesc(marker)))
local new = head .. table_text .. tail
if new == old then
  print(readme .. ' is up-to-date')
else
  vim.fn.writefile(new, readme)
  print('New ' .. readme .. ' was written')
end
