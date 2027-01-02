-- Tests of the health check with an installed parser (see tests/install/install_spec.lua).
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

--- Check that the reported problems match the patterns.
---@param patterns string[]
local function matches(patterns)
  local problems = run('health')
  t.eq(#patterns, #problems, vim.inspect(problems))
  for i, pattern in ipairs(patterns) do
    t.matches(pattern, problems[i])
  end
end

t.describe('health check', function()
  t.before_each(function()
    run('reset')
    t.eq(true, run('install'))
  end)

  t.it('reports no problems after an installation', function()
    matches({})
  end)

  t.it('shows the message and the file of a query error', function()
    run('write_query', '(nonexistent) @variable')
    matches({
      '^error: tstest%(highlights%): Query error at 1:2%. Invalid node type "nonexistent".*'
        .. '/queries/tstest/highlights%.scm$',
    })
  end)

  t.it('shows a missing dependency', function()
    run('require', 'missing')
    matches({ '^error: tstest%(queries%): dependency missing missing$' })
  end)

  t.it('reports an outdated parser', function()
    run('revision', 'r2')
    matches({ '^warn: tstest: not up to date' })
  end)

  t.it('reports a broken link to the queries', function()
    run('break_link')
    matches({ '^warn: tstest: broken link to queries' })
  end)

  t.it('reports a parser from another source', function()
    run('shadow_parser')
    matches({ '^warn: tstest: parser from another source is used: .*/other/parser/tstest%.so$' })
  end)
end)
