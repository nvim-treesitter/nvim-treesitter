local fn = vim.fn
local fs = vim.fs
local uv = vim.uv

local async = vim.async
local config = require('nvim-treesitter.config')
local log = require('nvim-treesitter.log')
local parsers = require('nvim-treesitter.parsers')

---@type fun(path: string, new_path: string, flags?: table): string?
local uv_copyfile = async.wrap(4, uv.fs_copyfile)

--- Yield to the main loop, so that the API can be called after a uv callback.
---@async
local function schedule()
  async.await(vim.schedule)
end

local MAX_JOBS = 100

--- Run tasks concurrently, at most `max_jobs` at a time, and wait until all are done.
--- A task that fails does not affect the others.
--- @async
--- @param max_jobs integer
--- @param tasks (async fun())[]
local function join(max_jobs, tasks)
  local limit = async.semaphore(max_jobs)
  local running = {} ---@type vim.async.Task<nil>[]
  for i, task in ipairs(tasks) do
    running[i] = async.run(function()
      limit:with(task)
    end)
  end
  for _, task in ipairs(running) do
    async.pawait(task)
  end
end

---@async
---@param cmd string[]
---@param opts? vim.SystemOpts
---@return vim.SystemCompleted
local function system(cmd, opts)
  local cwd = opts and opts.cwd or uv.cwd()
  log.trace('running job: (cwd=%s) %s', cwd, table.concat(cmd, ' '))

  ---vim.system throws an error when uv.spawn fails, in particular if cmd or cwd
  ---does not exist. This kills the coroutine, so the async'ed call simply hangs.
  ---Instead, we pass a wrapper that catches errors and propagates them as a proper
  ---`SystemObj`.
  ---TODO(clason): remove when https://github.com/neovim/neovim/issues/38257 is resolved.
  ---@param _cmd string[]
  ---@param _opts vim.SystemOpts
  ---@param on_exit fun(result: vim.SystemCompleted)
  ---@return vim.SystemObj?
  local function system_wrap(_cmd, _opts, on_exit)
    local ok, ret = pcall(vim.system, _cmd, _opts, on_exit)
    if not ok then
      on_exit({
        code = 125,
        signal = 0,
        stdout = '',
        stderr = ret --[[@as string]],
      })
      return nil
    end
    return ret --[[@as vim.SystemObj]]
  end

  local r = async.await(3, system_wrap, cmd, opts) --[[@as vim.SystemCompleted]]
  schedule()
  if r.stdout and r.stdout ~= '' then
    log.trace('stdout -> %s', r.stdout)
  end
  if r.stderr and r.stderr ~= '' then
    log.trace('stderr -> %s', r.stderr)
  end

  return r
end

local M = {}

---
--- ATOMIC FILE OPERATIONS
---
--- A task can be cancelled at every `await`, and Nvim can exit while a task is suspended there.
--- Parsers and queries are therefore staged under a hidden name in their target directory, where
--- they are not found by Nvim, and renamed into place synchronously (see `try_install_lang()`).
--- Hidden names contain the pid, so that `sweep()` can remove what an interrupted install left.

--- Hidden name for `path` in the same directory, unique to this call: `.<name>.<pid>.<hrtime>`
---@param path string
---@return string
local function hidden(path)
  local name = ('.%s.%d.%d'):format(fs.basename(path), uv.os_getpid(), uv.hrtime())
  return fs.joinpath(fs.dirname(path), name)
end

--- Remove a file, link, or directory, if possible. (Synchronous: a cancelled task cannot await.)
---@param path string
local function remove(path)
  pcall(fs.rm, path, { recursive = true, force = true })
end

--- Rename `staged` to `target`, replacing what is there.
---@param staged string
---@param target string
---@return string? err
local function replace(staged, target)
  if uv.fs_rename(staged, target) then
    return
  end

  -- A directory, or a loaded parser on Windows, cannot be replaced: move it out of the way.
  local old = hidden(target)
  local moved = uv.fs_rename(target, old)
  local ok, err = uv.fs_rename(staged, target)
  if not ok then
    if moved then
      uv.fs_rename(old, target)
    end
    return err
  end
  remove(old) -- (not possible for a loaded parser on Windows: left to `sweep()`)
end

--- Move `path` to a hidden name and remove it, so that it is never partially removed.
---@param path string
---@return string? err
local function discard(path)
  if not uv.fs_lstat(path) then
    return
  end
  local old = hidden(path)
  local ok, err = uv.fs_rename(path, old)
  if not ok then
    return err
  end
  remove(old)
end

--- Remove the hidden files and directories of processes that are no longer running.
---@param cache_dir string
local function sweep(cache_dir)
  local dirs = {
    [cache_dir] = '^%.tree%-sitter%-.+%.(%d+)%.%d+$',
    [config.get_install_dir('parser')] = '^%..+%.(%d+)%.%d+$',
    [config.get_install_dir('queries')] = '^%..+%.(%d+)%.%d+$',
  }
  for dir, pattern in pairs(dirs) do
    for name in fs.dir(dir) do
      local pid = tonumber(name:match(pattern)) --[[@as integer?]]
      if pid and pid ~= uv.os_getpid() and select(3, uv.kill(pid, 0)) == 'ESRCH' then
        remove(fs.joinpath(dir, name))
      end
    end
  end
end

---
--- PARSER INFO
---

---@param lang string
---@return InstallInfo?
local function get_parser_install_info(lang)
  local parser_config = parsers[lang]

  if not parser_config then
    log.error('Parser not available for language "' .. lang .. '"')
    return
  end

  return parser_config.install_info
end

---@param ... string
---@return string
function M.get_package_path(...)
  local info = assert(debug.getinfo(1, 'S'))
  return fs.joinpath(fn.fnamemodify(info.source:sub(2), ':p:h:h:h'), ...)
end

---@param lang string
---@return string?
local function get_installed_revision(lang)
  local lang_file = fs.joinpath(config.get_install_dir('parser-info'), lang .. '.revision')
  return fn.filereadable(lang_file) == 1 and fn.readblob(lang_file) or nil
end

---@param lang string
---@return boolean
local function needs_update(lang)
  local info = get_parser_install_info(lang)
  if info and info.revision then
    return info.revision ~= get_installed_revision(lang)
  end

  -- No revision. Check the queries link to the same place

  local queries = fs.joinpath(config.get_install_dir('queries'), lang)
  local queries_src = M.get_package_path('runtime', 'queries', lang)

  return uv.fs_realpath(queries) ~= uv.fs_realpath(queries_src)
end

---
--- PARSER MANAGEMENT FUNCTIONS
---

---@async
---@param logger Logger
---@param repo InstallInfo
---@param compile_location string
---@return string? err
local function do_generate(logger, repo, compile_location)
  local from_json = true
  if repo.generate_from_json == false then
    from_json = false
  end

  logger:info(
    string.format('Generating parser.c from %s...', from_json and 'grammar.json' or 'grammar.js')
  )

  local r = system({
    'tree-sitter',
    'generate',
    '--abi',
    tostring(vim.treesitter.language_version),
    from_json and 'src/grammar.json' or nil,
  }, { cwd = compile_location, env = { TREE_SITTER_JS_RUNTIME = 'native' } })
  if r.code > 0 then
    return logger:error('Error during "tree-sitter generate": %s', r.stderr)
  end
end

--- Download and extract the sources of a parser to `<workdir>/src`.
---@async
---@param logger Logger
---@param url string
---@param project_name string
---@param revision string
---@param workdir string
---@return string? err
local function do_download(logger, url, project_name, revision, workdir)
  url = url:gsub('.git$', '')
  local target = string.format('%s/archive/%s.tar.gz', url, revision)

  do -- Download tarball
    logger:info('Downloading %s...', project_name)
    local r = system({
      'curl',
      '--silent',
      '--fail',
      '--show-error',
      '--retry',
      '7',
      '-L', -- follow redirects
      target,
      '--output',
      fs.joinpath(workdir, 'src.tar.gz'),
    })
    if r.code > 0 then
      return logger:error('Error during download: %s', r.stderr)
    end
  end

  do -- Extract tarball
    logger:debug('Extracting %s into %s...', project_name, workdir)
    local ok, err = pcall(fs.mkdir, fs.joinpath(workdir, 'src'))
    if not ok then
      return logger:error('Could not create source directory: %s', err)
    end
    -- Windows tar can't handle drive letters
    local r = system(
      { 'tar', '-xzf', 'src.tar.gz', '--strip-components=1', '-C', 'src' },
      { cwd = workdir }
    )
    if r.code > 0 then
      return logger:error('Error during tarball extraction: %s', r.stderr)
    end
  end
end

---@async
---@param logger Logger
---@param compile_location string
---@param output string
---@return string? err
local function do_compile(logger, compile_location, output)
  logger:info(string.format('Compiling parser'))

  local r = system({ 'tree-sitter', 'build', '-o', output }, { cwd = compile_location })
  if r.code > 0 then
    return logger:error('Error during "tree-sitter build": %s', r.stderr)
  end
end

--- Copy the queries in `query_src` to the directory `staged`.
---@async
---@param query_src string
---@param staged string
---@return string? err
local function do_copy_queries(query_src, staged)
  local ok, mkdir_err = pcall(fs.mkdir, staged)
  if not ok then
    return mkdir_err --[[@as string]]
  end

  for f in fs.dir(query_src) do
    local err = uv_copyfile(fs.joinpath(query_src, f), fs.joinpath(staged, f))
    schedule()
    if err then
      return err
    end
  end
end

--- Build the parser and stage it and the queries under hidden names, then install them.
---@async
---@param logger Logger
---@param lang string
---@param workdir string
---@param install_dir string
---@param generate boolean?
---@param temp string[] paths to remove afterwards
---@return string? err
local function stage_and_commit(logger, lang, workdir, install_dir, generate, temp)
  local repo = get_parser_install_info(lang)
  local revision = repo and repo.revision
  local parser = fs.joinpath(install_dir, lang) .. '.so'
  local staged_parser ---@type string?

  if repo then
    local ok, mkdir_err = pcall(fs.mkdir, workdir, { parents = true })
    if not ok then
      return logger:error('Could not create build directory: %s', mkdir_err)
    end

    local compile_location ---@type string
    if repo.path then
      compile_location = fs.normalize(repo.path)
    else
      revision = revision or repo.branch or 'main'
      local err = do_download(logger, repo.url, 'tree-sitter-' .. lang, revision, workdir)
      if err then
        return err
      end
      compile_location = fs.joinpath(workdir, 'src')
    end

    if repo.location then
      compile_location = fs.joinpath(compile_location, repo.location)
    end

    if repo.generate or generate then
      local err = do_generate(logger, repo, compile_location)
      if err then
        return err
      end
    end

    do -- compile parser
      local output = fs.joinpath(workdir, 'parser.so')
      local err = do_compile(logger, compile_location, output)
      if err then
        return err
      end

      logger:info('Installing parser')
      staged_parser = hidden(parser)
      temp[#temp + 1] = staged_parser
      err = uv_copyfile(output, staged_parser)
      schedule()
      if err then
        return logger:error('Error during parser installation: %s', err)
      end
    end
  end

  local queries = fs.joinpath(config.get_install_dir('queries'), lang)
  local staged_queries ---@type string?
  do -- stage queries
    local runtime_queries = M.get_package_path('runtime', 'queries', lang)
    local query_src ---@type string?
    local link = true
    if repo and repo.queries and repo.path then -- link queries from local repo
      query_src = fs.joinpath(fs.normalize(repo.path), repo.queries)
    elseif repo and repo.queries then -- copy queries from tarball
      query_src = fs.joinpath(workdir, 'src', repo.queries)
      link = false
    elseif uv.fs_stat(runtime_queries) then -- link queries from runtime
      query_src = runtime_queries
    end

    local stat = uv.fs_lstat(queries)
    local linked = stat and stat.type == 'link' and uv.fs_realpath(queries)
    if query_src and not (link and linked and linked == uv.fs_realpath(query_src)) then
      staged_queries = hidden(queries)
      temp[#temp + 1] = staged_queries
      local err ---@type string?
      if link then
        local _
        _, err = uv.fs_symlink(query_src, staged_queries, { dir = true, junction = true })
      else
        err = do_copy_queries(query_src, staged_queries)
      end
      if err then
        return logger:error('Error during query installation: %s', err)
      end
    end
  end

  -- Install: synchronous from here on, so the task cannot be cancelled in between. Without the
  -- revision file, which is written last, the language is installed again by the next update.
  local revfile = fs.joinpath(config.get_install_dir('parser-info'), lang .. '.revision')
  if staged_parser then
    remove(revfile)
    local err = replace(staged_parser, parser)
    if err then
      return logger:error('Error during parser installation: %s', err)
    end
  end
  if staged_queries then
    local err = replace(staged_queries, queries)
    if err then
      return logger:error('Error during query installation: %s', err)
    end
  end
  if staged_parser then
    fn.writefile(revision or '', revfile)
  end
end

---@async
---@param lang string
---@param cache_dir string
---@param install_dir string
---@param generate? boolean
---@return string? err
local function try_install_lang(lang, cache_dir, install_dir, generate)
  local logger = log.new('install/' .. lang)

  -- unique, so that installs of the same language (by another Nvim) do not interfere
  local workdir = hidden(fs.joinpath(cache_dir, 'tree-sitter-' .. lang))
  local temp = { workdir }
  local ok, err = pcall(stage_and_commit, logger, lang, workdir, install_dir, generate, temp)
  vim.iter(temp):each(remove)
  if not ok then
    error(err, 0) -- (cancelled)
  elseif err then
    return err
  end

  logger:info('Language installed')
end

local installing = {} ---@type table<string,vim.async.Task<string? ...>>

---@async
---@param lang string
---@param cache_dir string
---@param install_dir string
---@param generate? boolean
---@return boolean success
local function install_lang(lang, cache_dir, install_dir, generate)
  -- a language that is already being installed is not installed twice
  local task = installing[lang]
  if not task then
    task = async.run(try_install_lang, lang, cache_dir, install_dir, generate)
    installing[lang] = task
    task:on_complete(function()
      installing[lang] = nil
    end)
  end
  local ok, err = async.pawait(task)
  return ok and not err
end

--- Reload the parser table and user modifications in case of update
local function reload_parsers()
  package.loaded['nvim-treesitter.parsers'] = nil
  ---@diagnostic disable-next-line:duplicate-require
  parsers = require('nvim-treesitter.parsers')
  vim.api.nvim_exec_autocmds('User', { pattern = 'TSUpdate' })
end

---@class InstallOptions
---@field force? boolean
---@field generate? boolean
---@field max_jobs? integer
---@field summary? boolean

--- Install a parser
---@async
---@param languages string[]
---@param options? InstallOptions
---@return boolean true if installation successful
local function install(languages, options)
  options = options or {}

  local cache_dir = fs.normalize(fn.stdpath('cache') --[[@as string]])
  fs.mkdir(cache_dir, { parents = true })
  sweep(cache_dir)

  local install_dir = config.get_install_dir('parser')
  local installed = options.force and {} or config.get_installed()

  local tasks = {} ---@type (async fun())[]
  local done = 0
  for _, lang in ipairs(languages) do
    if options.force or not vim.list_contains(installed, lang) then
      tasks[#tasks + 1] = function()
        schedule()
        if install_lang(lang, cache_dir, install_dir, options.generate) then
          done = done + 1
        end
      end
    end
  end

  join(options.max_jobs or MAX_JOBS, tasks)
  if #languages > 1 then
    schedule()
    if options.summary then
      if #tasks == 0 then
        log.info('All parsers are already installed')
      else
        log.info('Installed %d/%d languages', done, #tasks)
      end
    end
  end
  return done == #tasks
end

---@param languages string[]|string
---@param options? InstallOptions
---@return vim.async.Task<boolean...>
function M.install(languages, options)
  return async.run(function()
    reload_parsers()
    languages = config.norm_languages(languages, { unsupported = true })
    return install(languages, options)
  end)
end

---@param languages? string[]|string
---@param options? InstallOptions
---@return vim.async.Task<boolean...>
function M.update(languages, options)
  return async.run(function()
    reload_parsers()
    if not languages or #languages == 0 then
      languages = 'all'
    end
    languages = config.norm_languages(languages, { missing = true, unsupported = true })
    languages = vim.tbl_filter(needs_update, languages) ---@type string[]

    local summary = options and options.summary
    if #languages > 0 then
      return install(
        languages,
        { force = true, summary = summary, max_jobs = options and options.max_jobs }
      )
    else
      if summary then
        log.info('All parsers are up-to-date')
      end
      return true
    end
  end)
end

---@param logger Logger
---@param lang string
---@param parser string
---@param queries string
---@return string? err
local function uninstall_lang(logger, lang, parser, queries)
  logger:debug('Uninstalling ' .. lang)

  for _, path in ipairs({ parser, queries }) do
    logger:debug('Removing ' .. path)
    local err = discard(path)
    if err then
      return logger:error(err)
    end
  end
  remove(fs.joinpath(config.get_install_dir('parser-info'), lang .. '.revision'))

  logger:info('Language uninstalled')
end

---@param languages string[]|string
---@param options? InstallOptions
---@return vim.async.Task<nil>
function M.uninstall(languages, options)
  return async.run(function()
    vim.api.nvim_exec_autocmds('User', { pattern = 'TSUpdate' })
    languages = config.norm_languages(languages or 'all', { missing = true, dependencies = true })

    local parser_dir = config.get_install_dir('parser')
    local query_dir = config.get_install_dir('queries')
    sweep(fs.normalize(fn.stdpath('cache') --[[@as string]]))
    local installed = config.get_installed()

    local tasks = {} ---@type (async fun())[]
    local done = 0
    for _, lang in ipairs(languages) do
      local logger = log.new('uninstall/' .. lang)
      if not vim.list_contains(installed, lang) then
        log.warn('Parser for ' .. lang .. ' is not managed by nvim-treesitter')
      else
        local parser = fs.joinpath(parser_dir, lang) .. '.so'
        local queries = fs.joinpath(query_dir, lang)
        tasks[#tasks + 1] = function()
          local err = uninstall_lang(logger, lang, parser, queries)
          if not err then
            done = done + 1
          end
        end
      end
    end

    join(MAX_JOBS, tasks)
    if #tasks > 1 then
      schedule()
      if options and options.summary then
        log.info('Uninstalled %d/%d languages', done, #tasks)
      end
    end
  end)
end

return M
