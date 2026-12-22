-- Runs in the Nvim under test (see tests/install/install_spec.lua): installs the parser `tstest`
-- from a copy of tests/install/grammar into a new install directory.
local uv = vim.uv

local M = {}

local LANG = 'tstest'
local DEAD_PID = 99999999 -- (larger than any pid)

local site ---@type string
local grammar ---@type string

--- Use a new install directory and a new copy of the grammar.
function M.reset()
  local root = vim.fn.tempname()
  site, grammar = root .. '/site', root .. '/grammar'
  for _, file in ipairs({ 'src/grammar.json', 'queries/highlights.scm' }) do
    vim.fs.mkdir(vim.fs.dirname(vim.fs.joinpath(grammar, file)), { parents = true })
    assert(uv.fs_copyfile('tests/install/grammar/' .. file, vim.fs.joinpath(grammar, file)))
  end
  vim.env.XDG_CACHE_HOME = root .. '/cache' -- (builds)
  require('nvim-treesitter').setup({ install_dir = site })
  vim.api.nvim_get_runtime_file('parser/*', true) -- (reads 'runtimepath' before `site` exists)
  M.revision('r1')
end

--- Set the revision of the parser to install.
---@param revision string
function M.revision(revision)
  vim.api.nvim_create_autocmd('User', {
    pattern = 'TSUpdate',
    group = vim.api.nvim_create_augroup('tests.install', {}),
    callback = function()
      require('nvim-treesitter.parsers')[LANG] = {
        install_info = { path = grammar, generate = true, queries = 'queries', revision = revision },
        tier = 2,
      }
    end,
  })
end

---@param dir string
---@return string[] entries of a directory, including hidden ones
local function list(dir)
  local names = {} ---@type string[]
  for name in vim.fs.dir(dir) do
    names[#names + 1] = name
  end
  table.sort(names)
  return names
end

---@return string
local function cache_dir()
  return vim.fs.normalize(vim.fn.stdpath('cache'))
end

--- What is installed, and what is left over.
function M.state()
  local revfile = site .. '/parser-info/' .. LANG .. '.revision'
  return {
    installed = require('nvim-treesitter').get_installed(),
    parser = list(site .. '/parser'),
    queries = list(site .. '/queries'),
    linked = uv.fs_realpath(site .. '/queries/' .. LANG) == uv.fs_realpath(grammar .. '/queries'),
    revision = vim.fn.filereadable(revfile) == 1 and vim.fn.readblob(revfile) or false,
    builds = vim.tbl_filter(function(name)
      return vim.startswith(name, '.tree-sitter-' .. LANG)
    end, list(cache_dir())),
  }
end

---@param update boolean? update instead of installing
---@return boolean success
function M.install(update)
  local ts = require('nvim-treesitter')
  local task = update and ts.update({ LANG }) or ts.install({ LANG }, { force = true })
  local ok, success = task:pwait(60000)
  return ok and success
end

--- Install, and let the first `failures` attempts to rename something to the parser fail (as for
--- a loaded parser on Windows).
---@param failures integer
---@return boolean success
function M.install_with_failing_rename(failures)
  local rename = uv.fs_rename
  ---@diagnostic disable-next-line: duplicate-set-field
  uv.fs_rename = function(path, new_path, ...)
    if vim.fs.basename(new_path) == LANG .. '.so' and failures > 0 then
      failures = failures - 1
      return nil, 'EPERM: injected', 'EPERM'
    end
    return rename(path, new_path, ...)
  end
  local success = M.install()
  uv.fs_rename = rename
  return success
end

--- Start an install and cancel it while the parser is being built.
---@return boolean started
function M.install_cancelled()
  local task = require('nvim-treesitter').install({ LANG }, { force = true })
  local started = vim.wait(10000, function()
    return #M.state().builds > 0
  end, 1)
  task:close()
  task:pwait(10000)
  return started
end

function M.uninstall()
  require('nvim-treesitter').uninstall({ LANG }):wait(10000)
end

--- Parse with the installed parser.
---@return string
function M.parse()
  return vim.treesitter.get_string_parser('a b', LANG):parse()[1]:root():sexpr()
end

--- Replace the installed highlight query.
---@param query string
function M.write_query(query)
  vim.fn.writefile({ query }, site .. '/queries/' .. LANG .. '/highlights.scm')
end

--- Let the parser require another language.
---@param lang string
function M.require(lang)
  vim.api.nvim_create_autocmd('User', {
    pattern = 'TSUpdate',
    callback = function()
      require('nvim-treesitter.parsers')[LANG].requires = { lang }
    end,
  })
  vim.api.nvim_exec_autocmds('User', { pattern = 'TSUpdate' })
end

--- Let the link to the installed queries point to a directory that does not exist.
function M.break_link()
  assert(uv.fs_rename(grammar, grammar .. '.moved'))
end

--- Put a copy of the parser first in 'runtimepath'.
function M.shadow_parser()
  local other = vim.fs.dirname(site) .. '/other'
  vim.fs.mkdir(other .. '/parser', { parents = true })
  assert(uv.fs_copyfile(site .. '/parser/tstest.so', other .. '/parser/tstest.so'))
  vim.opt.rtp:prepend(other)
end

--- Run the health check.
---@return string[] problems
function M.health()
  local problems = {} ---@type string[]
  for _, kind in ipairs({ 'warn', 'error' }) do
    ---@param msg string
    vim.health[kind] = function(msg)
      problems[#problems + 1] = kind .. ': ' .. msg
    end
  end
  require('nvim-treesitter.health').check()
  return problems
end

--- Create what installs by a process that no longer runs, by another running process (the parent
--- of this Nvim), and by this Nvim would leave or use.
function M.leftovers()
  vim.fs.mkdir(site .. '/parser', { parents = true })
  for _, pid in ipairs({ DEAD_PID, uv.os_getppid(), uv.os_getpid() }) do
    vim.fn.writefile({}, ('%s/parser/.%s.so.%d.1'):format(site, LANG, pid))
    vim.fs.mkdir(('%s/queries/.%s.%d.1'):format(site, LANG, pid), { parents = true })
    vim.fs.mkdir(('%s/.tree-sitter-%s.%d.1/src'):format(cache_dir(), LANG, pid), { parents = true })
  end
end

--- The leftovers that still exist, by process.
function M.remaining()
  local remaining = {} ---@type table<string, integer>
  for who, pid in pairs({ dead = DEAD_PID, other = uv.os_getppid(), self = uv.os_getpid() }) do
    local paths = {
      ('%s/parser/.%s.so.%d.1'):format(site, LANG, pid),
      ('%s/queries/.%s.%d.1'):format(site, LANG, pid),
      ('%s/.tree-sitter-%s.%d.1'):format(cache_dir(), LANG, pid),
    }
    remaining[who] = #vim.tbl_filter(uv.fs_stat, paths)
  end
  return remaining
end

return M
