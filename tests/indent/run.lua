-- Runs in the Nvim under test (see tests/indent/common.lua).
local M = {}

local function set_buf_indent_opts(opts)
  local optnames =
    { 'tabstop', 'shiftwidth', 'softtabstop', 'expandtab', 'filetype', 'lispoptions' }
  for _, opt in ipairs(optnames) do
    if opts[opt] ~= nil then
      vim.bo[opt] = opts[opt]
    end
  end
end

--- Open `file`, run `runner` and return the buffer lines before and after.
--- @param file string
--- @param runner fun()
--- @param opts table buffer options passed to set_buf_indent_opts
--- @return string[] before, string[] after
local function run_indent_test(file, runner, opts)
  assert(vim.uv.fs_access(file, 'R'), string.format('File "%s" not readable', file))

  -- load reference file
  vim.cmd.edit(vim.fn.fnameescape(file))
  vim.bo.indentexpr = require('nvim-treesitter').indentexpr
  local before = vim.api.nvim_buf_get_lines(0, 0, -1, true)

  set_buf_indent_opts(opts)

  -- perform the test
  runner()

  -- get file content after the test
  local after = vim.api.nvim_buf_get_lines(0, 0, -1, true)

  -- clear any changes to avoid 'No write since last change (add ! to override)'
  vim.cmd.edit({ bang = true })

  return before, after
end

--- Reindent the whole file with `gg=G`.
--- @return string[] before, string[] after
function M.whole_file(file, opts)
  return run_indent_test(file, function()
    vim.cmd.normal({ 'gg=G', bang = true, mods = { silent = true } })
  end, opts)
end

--- Remove the indentation of all lines whose indent is computed, then reindent with `gg=G`.
local function reindent_from_scratch()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, true)
  local indent = require('nvim-treesitter.indent')
  -- lines that keep their indent (e.g., in multi-line strings) must not lose it
  local keep = {} ---@type table<integer, boolean>
  for lnum = 1, #lines do
    keep[lnum] = indent.indentexpr(lnum) == -1
  end
  for lnum = #lines, 1, -1 do
    if not keep[lnum] then
      vim.api.nvim_buf_set_lines(0, lnum - 1, lnum, true, { (lines[lnum]:gsub('^%s+', '')) })
    end
  end
  vim.cmd.normal({ 'gg=G', bang = true, mods = { silent = true } })
end

--- Reindent the whole file from unindented text.
--- @return string[] before, string[] after
function M.from_scratch(file, opts)
  return run_indent_test(file, reindent_from_scratch, opts)
end

--- Indent `lines` with an inline `query` for `lang`.
--- @param lang string
--- @param query string
--- @param lines string[]
--- @param tabs boolean? indent with tabs ('noexpandtab')
--- @return { direct: integer[], new: integer[], scratch: string[] }
---   direct: indent computed for each line; new: indent computed for a new line after each line;
---   scratch: the lines after reindenting from unindented text
function M.engine(lang, query, lines, tabs)
  vim.treesitter.query.set(lang, 'indents', query)
  vim.cmd.enew({ bang = true })
  vim.bo.swapfile = false
  vim.bo.filetype = lang
  vim.treesitter.stop()
  vim.treesitter.start(0, lang)
  set_buf_indent_opts({ tabstop = 4, shiftwidth = 4, softtabstop = 0, expandtab = not tabs })
  vim.bo.indentexpr = require('nvim-treesitter').indentexpr
  vim.api.nvim_buf_set_lines(0, 0, -1, true, lines)

  local indent = require('nvim-treesitter.indent')
  local direct, new = {}, {}
  for lnum = 1, #lines do
    direct[lnum] = indent.indentexpr(lnum)
  end
  for lnum = 1, #lines do
    vim.api.nvim_buf_set_lines(0, lnum, lnum, true, { '' })
    new[lnum] = indent.indentexpr(lnum + 1)
    vim.api.nvim_buf_set_lines(0, lnum, lnum + 1, true, {})
  end
  reindent_from_scratch()
  local scratch = vim.api.nvim_buf_get_lines(0, 0, -1, true)
  vim.bo.modified = false
  return { direct = direct, new = new, scratch = scratch }
end

--- Insert `text` in a new line after line `on_line`, once with `o` and once with `a<CR>`.
--- @return string[][] # { before, after } for each way of inserting
function M.new_line(file, on_line, text, opts)
  local o_before, o_after = run_indent_test(file, function()
    vim.cmd.normal({ on_line .. 'G', bang = true })
    vim.cmd.normal({ 'o' .. text, bang = true })
  end, opts)

  local cr_before, cr_after = run_indent_test(file, function()
    vim.cmd.normal({ on_line .. 'G$', bang = true })
    vim.cmd.normal({ 'a' .. vim.keycode('<CR>') .. text, bang = true })
  end, opts)

  return { { o_before, o_after }, { cr_before, cr_after } }
end

return M
