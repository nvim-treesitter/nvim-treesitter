local config = require('nvim-treesitter.config')
local tsq = vim.treesitter.query
local health = vim.health

local M = {}

local TREE_SITTER_MIN_VER = { 0, 26, 1 }

local TREE_SITTER_ADVICE = 'Install it with your package manager (not npm) or from '
  .. 'https://github.com/tree-sitter/tree-sitter/releases'
local TROUBLESHOOTING = 'See :help nvim-treesitter-troubleshooting'

---@param name string
---@return table?
local function check_exe(name)
  if vim.fn.executable(name) == 1 then
    local path = vim.fn.exepath(name)
    local out = vim.trim(vim.system({ name, '--version' }, { text = true }):wait().stdout or '')
    local version = vim.version.parse(out)
    return { path = path, version = version, out = out }
  end
end

local function install_health()
  health.start('Requirements')

  do -- nvim check
    if vim.fn.has('nvim-0.13') ~= 1 then
      health.error('Nvim-treesitter requires Neovim 0.13.0 or later.')
    end
  end

  do -- treesitter check
    local ts = check_exe('tree-sitter')
    if ts then
      if not ts.version then
        health.warn(string.format('unknown version of tree-sitter-cli (%s): %s', ts.path, ts.out))
      elseif vim.version.ge(ts.version, TREE_SITTER_MIN_VER) then
        health.ok(string.format('tree-sitter-cli %s (%s)', ts.version, ts.path))
      else
        health.error(
          string.format('tree-sitter-cli v%d.%d.%d is required', unpack(TREE_SITTER_MIN_VER)),
          TREE_SITTER_ADVICE
        )
      end
    else
      health.error('tree-sitter-cli not found', TREE_SITTER_ADVICE)
    end
  end

  do -- curl+tar check
    local tar = check_exe('tar')
    if tar then
      health.ok(string.format('tar %s (%s)', tar.version, tar.path))
    else
      health.error('tar not found')
    end

    local curl = check_exe('curl')
    if curl then
      health.ok(string.format('curl %s (%s)', curl.version, curl.path))
    else
      health.error('curl not found')
    end
  end

  health.start('OS Info')
  local osinfo = assert(vim.uv.os_uname()) ---@type table<string,string>
  for k, v in pairs(osinfo) do
    health.info(k .. ': ' .. v)
  end

  local installdir = config.get_install_dir('')
  health.start('Install directory for parsers and queries')
  health.info(installdir)
  if vim.uv.fs_access(installdir, 'w') then
    health.ok('is writable.')
  else
    health.error('is not writable.')
  end
  if
    vim.list_contains(vim.tbl_map(vim.fs.normalize, vim.api.nvim_list_runtime_paths()), installdir)
  then
    health.ok('is in runtimepath.')
  else
    health.error('is not in runtimepath.')
  end
end

--- Checks whether the installed parser and queries are up to date and the ones that are used.
---@param lang string
---@param info InstallInfo?
local function check_installed(lang, info)
  local queries = vim.fs.joinpath(config.get_install_dir('queries'), lang)
  if vim.uv.fs_lstat(queries) and not vim.uv.fs_stat(queries) then
    health.warn(('%s: broken link to queries, run `:TSInstall! %s`'):format(lang, lang))
  elseif info and info.revision and require('nvim-treesitter.install').needs_update(lang) then
    health.warn(lang .. ': not up to date, run `:TSUpdate`')
  end

  local used = vim.api.nvim_get_runtime_file('parser/' .. lang .. '.*', false)[1]
  local dir = config.get_install_dir('parser')
  if used and vim.uv.fs_realpath(vim.fs.dirname(used)) ~= vim.uv.fs_realpath(dir) then
    health.warn(('%s: parser from another source is used: %s'):format(lang, used), TROUBLESHOOTING)
  end
end

local function query_status(lang, query_group)
  local ok, err = pcall(tsq.get, lang, query_group)
  if not ok then
    return 'x', err
  elseif not err then
    return '.'
  else
    return '✓'
  end
end

function M.check()
  --- @type {[1]: string, [2]: string, [3]: string}[]
  local error_collection = {}
  -- Installation dependency checks
  install_health()

  -- Parser installation checks
  health.start('Installed languages' .. string.rep(' ', 5) .. 'H L F I J')
  vim.api.nvim_exec_autocmds('User', { pattern = 'TSUpdate' }) -- (user modifications)
  local parsers = require('nvim-treesitter.parsers')
  local languages = config.get_installed()
  table.sort(languages)
  for _, lang in ipairs(languages) do
    local parser = parsers[lang]
    local out = lang .. string.rep(' ', 22 - #lang)
    if parser and parser.install_info then
      for _, query_group in pairs(M.bundled_queries) do
        local status, err = query_status(lang, query_group)
        out = out .. status .. ' '
        if err then
          table.insert(error_collection, { lang, query_group, err })
        end
      end
    end
    if parser and parser.requires then
      for _, p in pairs(parser.requires) do
        if not vim.list_contains(languages, p) then
          table.insert(error_collection, { lang, 'queries', 'dependency ' .. p .. ' missing' })
        end
      end
    end
    health.info(vim.trim(out))
  end
  health.start('  Legend: [H]ighlights, [L]ocals, [F]olds, [I]ndents, In[J]ections')
  for _, lang in ipairs(languages) do
    check_installed(lang, parsers[lang] and parsers[lang].install_info)
  end

  if #error_collection > 0 then
    health.start('The following errors have been detected in query files:')
    for _, p in ipairs(error_collection) do
      local lang, type, err = p[1], p[2], p[3]
      -- (without the position in Nvim's runtime)
      local lines =
        { ('%s(%s): %s'):format(lang, type, vim.trim((err:gsub('^.-%.lua:%d+: ', '')))) }
      for _, file in ipairs(tsq.get_files(lang, type)) do
        if not pcall(tsq.parse, lang, vim.fn.readblob(file)) then
          table.insert(lines, file)
        end
      end
      health.error(table.concat(lines, '\n'), TROUBLESHOOTING)
    end
  end
end

M.bundled_queries = { 'highlights', 'locals', 'folds', 'indents', 'injections' }

return M
