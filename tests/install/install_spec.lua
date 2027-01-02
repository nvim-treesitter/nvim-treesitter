-- Tests of the installer with a small local grammar (needs the tree-sitter CLI and a C compiler).
local t = require('test.testutil')
local sut = require('tests.sut')

sut.setup(true)

--- Call a function of tests/install/run.lua in the Nvim under test.
---@param name string
---@param ... any
---@return any
local function run(name, ...)
  return sut.exec_lua(function(f, ...)
    return require('tests.install.run')[f](...)
  end, name, ...)
end

local INSTALLED = {
  installed = { 'tstest' },
  parser = { 'tstest.so' },
  queries = { 'tstest' },
  linked = true,
  revision = 'r1',
  builds = {},
}

t.describe('install', function()
  t.before_each(function()
    run('reset')
  end)

  t.it('installs parser, queries and revision, and leaves nothing else', function()
    t.eq(true, run('install'))
    t.eq(INSTALLED, run('state'))
    t.eq('(source_file (word) (word))', run('parse'))
  end)

  t.it('replaces a loaded parser', function()
    t.eq(true, run('install'))
    run('parse')
    run('revision', 'r2')
    t.eq(true, run('install', true))
    t.eq(vim.tbl_extend('force', INSTALLED, { revision = 'r2' }), run('state'))
    t.eq('(source_file (word) (word))', run('parse'))
  end)

  t.it('moves a parser that cannot be replaced out of the way', function()
    t.eq(true, run('install'))
    t.eq(true, run('install_with_failing_rename', 1))
    t.eq(INSTALLED, run('state'))
  end)

  t.it('keeps the old parser, without revision, if the new one cannot be installed', function()
    t.eq(true, run('install'))
    t.eq(false, run('install_with_failing_rename', 2))
    t.eq(vim.tbl_extend('force', INSTALLED, { revision = false }), run('state'))
    -- ... so that an update installs it again
    t.eq(true, run('install', true))
    t.eq(INSTALLED, run('state'))
  end)

  t.it('leaves nothing if cancelled', function()
    t.eq(true, run('install_cancelled'))
    t.eq({
      installed = {},
      parser = {},
      queries = {},
      linked = false,
      revision = false,
      builds = {},
    }, run('state'))
  end)

  t.it('keeps the installed language if a reinstall is cancelled', function()
    t.eq(true, run('install'))
    t.eq(true, run('install_cancelled'))
    t.eq(INSTALLED, run('state'))
  end)

  t.it('removes only the leftovers of processes that no longer run', function()
    run('leftovers')
    t.eq(true, run('install'))
    t.eq({ dead = 0, other = 3, self = 3 }, run('remaining'))
    t.eq({ 'tstest' }, run('state').installed)
  end)

  t.it('uninstalls parser, queries and revision', function()
    t.eq(true, run('install'))
    run('uninstall')
    t.eq({
      installed = {},
      parser = {},
      queries = {},
      linked = false,
      revision = false,
      builds = {},
    }, run('state'))
  end)
end)
