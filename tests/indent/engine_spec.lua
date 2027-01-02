-- Tests of the indent module with inline queries: one test per capture and rule, independent of
-- the bundled queries. (The buffers use 'shiftwidth' 4 and 'expandtab'.)
local t = require('test.testutil')
local sut = require('tests.sut')

local C_BLOCKS = [[
  (compound_statement) @indent
  "}" @outdent
]]

--- Indents `text` with `query` in the Nvim under test.
--- @param opts { lang: string, query: string, text: string, base: integer?, tabs: boolean?, new: table<integer, integer>?, direct: table<integer, integer>?, scratch: boolean? }
---   text: the expected result of reindenting from unindented text (unless `scratch` is false)
---   base: additional indent of all lines of `text`
---   tabs: indent with tabs (every four leading spaces of `text` are a tab)
---   new: line -> expected indent of a new line after that line (-1: keep)
---   direct: line -> expected indent computed for that line of `text` (-1: keep)
local function check(opts)
  -- remove the indentation of the string literal
  local lines = vim.split(opts.text, '\n')
  lines[#lines] = nil
  local margin = math.huge
  for _, line in ipairs(lines) do
    if line:find('%S') then
      margin = math.min(margin, #line:match('^ *'))
    end
  end
  for i, line in ipairs(lines) do
    lines[i] = (' '):rep(opts.base or 0) .. line:sub(margin + 1)
    if opts.tabs then
      local indent = #lines[i]:match('^ *')
      lines[i] = ('\t'):rep(math.floor(indent / 4)) .. lines[i]:sub(indent - indent % 4 + 1)
    end
  end

  local result = sut.exec_lua(function(...)
    return require('tests.indent.run').engine(...)
  end, opts.lang, opts.query, lines, opts.tabs or false)

  if opts.scratch ~= false then
    t.eq(lines, result.scratch)
  end
  for line, indent in pairs(opts.new or {}) do
    t.eq(indent, result.new[line], ('new line after line %d'):format(line))
  end
  for line, indent in pairs(opts.direct or {}) do
    t.eq(indent, result.direct[line], ('line %d'):format(line))
  end
end

t.describe('indent module:', function()
  sut.setup()

  t.it('@indent covers the lines after the first, @outdent the line it begins', function()
    check({
      lang = 'c',
      query = C_BLOCKS,
      text = [[
        void f() {
            a();
            {
                b();
            }
        }
      ]],
      new = { [1] = 4, [3] = 8, [4] = 8, [5] = 4, [6] = 0 },
    })
  end)

  t.it('scopes that open on the same line count once', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (argument_list) @indent
        ")" @outdent
      ]],
      text = [[
        void f() {
            g(h(
                a
            ));
        }
      ]],
      new = { [2] = 8 },
    })
  end)

  t.it('@indent.always counts every scope', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (argument_list) @indent.always
        ")" @outdent
      ]],
      text = [[
        void f() {
            g(h(
                    a
                ));
        }
      ]],
    })
  end)

  t.it('a node can have @indent and @outdent', function()
    -- (its first line is outdented, the lines after it are indented)
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (if_statement) @indent
        (else_clause) @indent @outdent
      ]],
      text = [[
        void f() {
            if (x)
                a();
            else
                b();
        }
      ]],
    })
  end)

  t.it('scope "header" opens the scope at the parent', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (if_statement
          consequence: (_) @indent
          (#not-kind-eq? @indent "compound_statement")
          (#set! scope "header"))
      ]],
      text = [[
        void f() {
            if (x)
                a();
            if (x)
            {
                a();
            }
            b();
        }
      ]],
      -- a new line after the header is the first line of the body
      new = { [2] = 8, [3] = 4 },
    })
  end)

  t.it('a node can open a scope at itself and at its parent', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (conditional_expression) @indent
        (init_declarator
          value: (_) @indent
          (#set! scope "header"))
      ]],
      text = [[
        void f() {
            int x =
                a
                    ? b
                    : c;
        }
      ]],
    })
  end)

  t.it('only the innermost scope counts, relative to the line on which it opens', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        [
          (argument_list)
          (initializer_list)
        ] @indent
        ")" @outdent
      ]],
      text = [[
        void f() {
            g((int[]){
                1,
            }, (int[]){
                2,
            });
        }
      ]],
      new = { [2] = 8, [4] = 8 },
    })
  end)

  t.it('a scope that ends on the line where another opens does not indent the latter', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (parameter_list) @indent
      ]],
      text = [[
        void f(int a,
            int b) {
            g();
        }
      ]],
    })
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (parameter_list
          .
          "("
          .
          (_) @anchor) @align
      ]],
      text = [[
        void f(int a,
               int b) {
            g();
        }
      ]],
    })
  end)

  t.it('@outdent outside of a scope is relative to the previous line', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        ")" @outdent
      ]],
      text = [[
        void f(
        ) {}
        void h();
      ]],
    })
    -- (the next line is not indented again)
    check({
      lang = 'lua',
      query = [[
        "end" @outdent
      ]],
      text = [[
        if x then
              y = 1
          end
          z = 2
      ]],
      scratch = false,
      direct = { [3] = 2, [4] = 2 },
    })
  end)

  t.it('@align aligns with an @anchor on the first line', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (argument_list) @indent
        ")" @outdent
        (argument_list
          .
          "("
          .
          (_) @anchor) @align
      ]],
      text = [[
        void f() {
            foobar(a,
                   b,
                   c);
            foobar(a,
                   b
                   );
        }
      ]],
      new = { [2] = 11, [3] = 11 },
    })
  end)

  t.it('@align does not apply if the content hangs below the first line', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (argument_list) @indent
        ")" @outdent
        (argument_list
          .
          "("
          .
          (_) @anchor) @align
      ]],
      text = [[
        void f() {
            foobar(
                a,
                b
            );
            foobar(a, baz(
                b
            ));
        }
      ]],
      new = { [2] = 8, [6] = 8 },
    })
  end)

  t.it('scopes inside an aligned node add to its column', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (argument_list
          .
          "("
          .
          (_) @anchor) @align
        (initializer_list) @indent
      ]],
      text = [[
        void f() {
            foobar(a,
                   (int[]){
                       1,
                   });
        }
      ]],
    })
  end)

  t.it('@extend covers a new line after the node, @extend.prevent-once ends it', function()
    check({
      lang = 'python',
      query = [[
        [
          (function_definition)
          (if_statement)
        ] @indent @extend
        (return_statement) @extend.prevent-once
      ]],
      text = [[
        def f():
            if x:
                y = 1
            return 2
      ]],
      -- the indentation is syntax: only check that the lines keep their indent
      scratch = false,
      direct = { [2] = 4, [3] = 8, [4] = 4 },
      new = { [1] = 4, [2] = 8, [3] = 8, [4] = 0 },
    })
  end)

  t.it('the first line of injected text is indented by the language around it', function()
    -- (the Vim tree starts with the newline after the opening bracket)
    check({
      lang = 'lua',
      query = '(string) @opaque (arguments) @indent',
      text = [=[
        vim.cmd([[
            if a
                echo b
            endif
            set c
        ]])
      ]=],
      new = { [1] = 4, [2] = 8, [4] = 4 },
      direct = { [2] = -1, [5] = 4 },
    })
  end)

  t.it('@opaque keeps lines that begin inside the node', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (comment) @opaque
      ]],
      text = [[
        void f() {
            /* a
              b
                 c */
            d();
        }
      ]],
      direct = { [2] = 4, [3] = -1, [4] = -1 },
      -- the first line after the start of the node is still indented
      new = { [2] = 4, [3] = -1 },
    })
  end)

  t.it('@opaque keeps lines inside a node closed with a MISSING token', function()
    check({
      lang = 'c',
      query = [[
        (compound_statement) @indent @opaque
      ]],
      text = [[
        void f() {
              a();
      ]],
      new = { [1] = 4, [2] = -1 },
    })
  end)

  t.it('outside of a scope, a line after literal text is relative to the line before', function()
    check({
      lang = 'c',
      query = [[
        (comment) @opaque
      ]],
      text = [[
        a();
        /* b
         * c
         */
        d();
      ]],
      base = 4,
      scratch = false,
      direct = { [5] = 4 },
      new = { [4] = 4 },
    })
  end)

  t.it('outside of a scope, a line is not relative to an @indent.zero line', function()
    check({
      lang = 'c',
      query = [[
        [
          "#if"
          "#endif"
        ] @indent.zero
      ]],
      text = [[
        #if 1
            a();
        #endif
            b();
      ]],
      scratch = false,
      direct = { [4] = 4 },
      new = { [3] = 4 },
    })
  end)

  t.it('a line after nested scopes does not depend on their width', function()
    check({
      lang = 'python',
      query = '(if_statement) @indent',
      text = [[
        if a:
                if b:
                        c()
        d()
      ]],
      scratch = false,
      direct = { [4] = 0 },
    })
  end)

  t.it('@indent.zero removes the indent', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        [
          "#if"
          "#endif"
        ] @indent.zero
      ]],
      text = [[
        void f() {
            a();
        #if 1
            b();
        #endif
            c();
        }
      ]],
      new = { [3] = 4, [5] = 4 },
    })
  end)

  t.it('a node closed with a MISSING token is still open', function()
    check({
      lang = 'c',
      query = C_BLOCKS,
      text = [[
        void f() {
      ]],
      new = { [1] = 4 },
    })
  end)

  t.it('a node closed with a MISSING token after a token with a newline is still open', function()
    check({
      lang = 'rust',
      query = [[
        (declaration_list) @indent
        "}" @outdent
      ]],
      text = [[
        impl A {
            /// b
      ]],
      new = { [1] = 4, [2] = 4 },
    })
  end)

  t.it('the innermost of several nodes closed with a MISSING token is still open', function()
    check({
      lang = 'java',
      query = [[
        [
          (block)
          (class_body)
        ] @indent
        "}" @outdent
      ]],
      text = [[
        class A {
            void b() {
      ]],
      new = { [1] = 4, [2] = 8 },
    })
  end)

  t.it('an unclosed token inside a node closed with a MISSING token can be extended', function()
    check({
      lang = 'zig',
      query = [[
        (struct_declaration) @indent
        "}" @outdent
        (ERROR
          "{" @indent @extend)
      ]],
      text = [[
        struct {
            fn b() void {
      ]],
      new = { [1] = 4, [2] = 8 },
    })
  end)

  t.it('a line before a MISSING token is indented by the scopes around the line', function()
    check({
      lang = 'java',
      query = [[
        [
          (block)
          (class_body)
        ] @indent
        "}" @outdent
        (if_statement
          consequence: (_) @indent
          (#not-kind-eq? @indent "block")
          (#set! scope "header"))
      ]],
      text = [[
        class A {
            void b() {
                if (c)
                    return d;
      ]],
      new = { [4] = 8 },
    })
  end)

  t.it('a node without text is not open', function()
    check({
      lang = 'lua',
      query = [[
        (field) @indent
        (ERROR
          "{" @indent @extend)
      ]],
      text = [[
        local a = require('a')
        local b = require('b').c
        local d = require('d').e

        local x = b('f', {
          g = 1,
      ]],
      new = { [6] = 2 },
    })
  end)

  t.it('an ERROR node can be extended', function()
    check({
      lang = 'lua',
      query = [[
        (ERROR
          "function") @indent @extend
      ]],
      text = [[
        foo(function()
      ]],
      new = { [1] = 4 },
    })
  end)

  t.it(
    'a line in an ERROR node keeps its indent unless a capture inside the node applies',
    function()
      check({
        lang = 'lua',
        query = [[
        (function_declaration) @indent
        "end" @outdent
      ]],
        text = [[
        foo(function()
              x = 1
          y = 2
      ]],
        scratch = false,
        direct = { [2] = -1, [3] = -1 },
        -- a new line is indented like the previous line
        new = { [2] = 6 },
      })
      -- captures on the ERROR node (or around it) do not apply to existing lines
      check({
        lang = 'lua',
        query = [[
        (ERROR) @indent
      ]],
        text = [[
        foo(function()
              x = 1
          y = 2
      ]],
        scratch = false,
        direct = { [2] = -1, [3] = -1 },
      })
    end
  )

  t.it('the indent is relative to the previous line', function()
    check({
      lang = 'c',
      query = C_BLOCKS,
      text = [[
        void f() {
            a();
            {
                b();
            }
        }
      ]],
      base = 2,
      scratch = false,
      direct = { [2] = 6, [3] = 6, [4] = 10, [5] = 6, [6] = 2 },
      new = { [1] = 6, [4] = 10 },
    })
  end)

  t.it('indents with tabs and aligns with spaces', function()
    check({
      lang = 'c',
      query = C_BLOCKS .. [[
        (argument_list
          .
          "("
          .
          (_) @anchor) @align
      ]],
      text = [[
        void f() {
            a();
            {
                foobar(a,
                       b);
            }
        }
      ]],
      tabs = true,
      direct = { [2] = 4, [4] = 8, [5] = 15, [6] = 4 },
      new = { [3] = 8, [4] = 15 },
    })
  end)

  t.it('inspect() lists the captures that affect a line', function()
    local lines = sut.exec_lua(function()
      vim.treesitter.query.set('c', 'indents', '(compound_statement) @indent "}" @outdent')
      vim.cmd.enew({ bang = true })
      vim.bo.filetype = 'c'
      vim.bo.shiftwidth = 4
      vim.api.nvim_buf_set_lines(0, 0, -1, true, { 'void f() {', '    a();', '}' })
      vim.treesitter.get_parser(0, 'c'):parse()
      local inspect = require('nvim-treesitter.indent').inspect
      local result = { inspect(2), inspect(3) }
      vim.bo.modified = false
      return result
    end)
    t.eq({
      'language: c',
      '(compound_statement) [1:10 - 3:1] @indent: +1 (opens on line 1)',
      'relative to line 1 (indent 0), where the innermost scope opens: level 1',
      'line 2: indent 4',
    }, lines[1])
    t.eq({
      'language: c',
      '"}" [3:1 - 3:1] @outdent: -1',
      '(compound_statement) [1:10 - 3:1] @indent: +1 (opens on line 1)',
      'relative to line 2 (indent 4, level 1) in the same scope: level 0',
      'line 3: indent 0',
    }, lines[2])
  end)

  t.it('@indent.no-injection indents injected text with the query around it', function()
    local query = [=[
      (arguments) @indent
      (string "]]" @outdent)
    ]=]
    local text = [=[
      vim.cmd([[
          if a
              echo b
          endif
      ]])
    ]=]
    -- by default, the block is indented by the Vim query
    check({ lang = 'lua', query = query, text = text, scratch = false, new = { [2] = 8 } })
    check({
      lang = 'lua',
      query = query .. '(string) @indent.no-injection',
      text = text:gsub('    echo', 'echo'),
      new = { [2] = 4, [3] = 4 },
    })
  end)

  t.it('reports an invalid query once', function()
    local result = sut.exec_lua(function()
      local dir = vim.fn.tempname()
      vim.fn.mkdir(dir .. '/queries/vimdoc', 'p')
      vim.fn.writefile({ '(no_such_node) @indent' }, dir .. '/queries/vimdoc/indents.scm')
      vim.opt.rtp:prepend(dir)
      vim.cmd.enew({ bang = true })
      vim.bo.filetype = 'help'
      vim.api.nvim_buf_set_lines(0, 0, -1, true, { 'a', '  b' })
      local indent = require('nvim-treesitter.indent')
      local indents = { indent.indentexpr(2), indent.indentexpr(2) }
      vim.opt.rtp:remove(dir)
      vim.bo.modified = false
      return {
        indents = indents,
        messages = vim.api.nvim_exec2('messages', { output = true }).output,
      }
    end)
    t.eq({ -1, -1 }, result.indents)
    local _, count = result.messages:gsub('invalid indent query for "vimdoc"', '')
    t.eq(1, count)
  end)

  t.it('warns once about the previous captures, which have no effect', function()
    local messages = sut.exec_lua(function()
      local messages = {} ---@type string[]
      local notify_once = vim.notify_once
      ---@diagnostic disable-next-line: duplicate-set-field
      vim.notify_once = function(msg)
        messages[#messages + 1] = msg
        return true
      end
      vim.treesitter.query.set(
        'c',
        'indents',
        '(compound_statement) @indent.begin @indent "}" @indent.branch @outdent'
      )
      vim.cmd.enew({ bang = true })
      vim.api.nvim_buf_set_lines(0, 0, -1, true, { 'void f() {', 'a();', '}' })
      vim.treesitter.start(0, 'c')
      vim.bo.shiftwidth = 4
      local indent = require('nvim-treesitter.indent')
      local result = { indent.indentexpr(2), indent.indentexpr(3), indent.indentexpr(2) }
      vim.notify_once = notify_once
      vim.bo.modified = false
      return { messages = messages, result = result }
    end)
    -- the new captures in the same query still work
    t.eq({ 4, 0, 4 }, messages.result)
    t.eq(1, #messages.messages)
    t.ok(messages.messages[1]:find('@indent.begin, @indent.branch', 1, true) ~= nil)
  end)
end)
