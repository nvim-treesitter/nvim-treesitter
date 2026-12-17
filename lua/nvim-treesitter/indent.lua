-- Indentation by scope containment.
--
-- A node captured `@indent` opens a scope that covers the lines after its first line through its
-- last line. A line is indented one level more than the line on which the innermost scope around
-- it opens, minus the `@outdent` nodes the line begins with. See CONTRIBUTING.md for the query
-- captures.

local ts = vim.treesitter
local api = vim.api

local M = {}

-- Number of times the reference line is replaced by the line on which a scope that ends on it opens.
local MAX_OUTER = 4

---@type table<string, string>
local KINDS = {
  ['indent'] = 'indent',
  ['indent.always'] = 'indent_always',
  ['outdent'] = 'outdent',
  ['indent.zero'] = 'zero',
  ['align'] = 'align',
  ['extend'] = 'extend',
  ['extend.prevent-once'] = 'prevent',
  ['opaque'] = 'opaque',
}

-- Captures of the previous indent module, which are no longer supported.
local PREVIOUS = {
  'indent.begin',
  'indent.end',
  'indent.branch',
  'indent.dedent',
  'indent.auto',
  'indent.ignore',
  'indent.align',
}

---@class nvim-treesitter.indent.Captures
---@field indent? boolean
---@field indent_always? boolean
---@field outdent? boolean
---@field zero? boolean
---@field extend? boolean
---@field prevent? boolean
---@field opaque? boolean
---@field header_indent? boolean `@indent` with scope "header": opens at the first line of the parent
---@field header_always? boolean `@indent.always` with scope "header"
---@field align? TSNode the anchor

---@class nvim-treesitter.indent.Level
---@field net integer indent levels (relative to `align` if set)
---@field opener? integer row on which the innermost scope around the line opens
---@field opener_net? integer indent levels relative to the line `opener`
---@field scopes? table<integer, true> first rows of the scopes around the line
---@field exits? integer `@outdent` nodes the line begins with
---@field align_first? integer first row of the node in which the line is aligned
---@field aligned? table<integer, true> first rows of the aligned nodes around the line
---@field align? integer column of the anchor
---@field align_key? string identifies the anchor
---@field zero? boolean
---@field opaque? boolean
---@field unknown? boolean no capture applies to a line in an ERROR node
---@field root TSNode
---@field injected boolean

---@type table<vim.treesitter.Query, true>
local checked = setmetatable({}, { __mode = 'k' })

--- Warns (once) about captures of the previous indent module in the query for `lang`.
---@param lang string
---@param query vim.treesitter.Query
local function check_captures(lang, query)
  local found = vim.tbl_filter(function(name)
    return vim.list_contains(query.captures, name)
  end, PREVIOUS)
  if #found == 0 then
    return
  end
  local files = vim.tbl_filter(function(file)
    local ok, lines = pcall(vim.fn.readfile, file)
    local text = ok and table.concat(lines, '\n') or ''
    return vim.iter(found):any(function(name)
      return text:find('@' .. name, 1, true) ~= nil
    end)
  end, ts.query.get_files(lang, 'indents'))
  vim.notify_once(
    ('nvim-treesitter: the indent query for "%s" uses captures that are no longer supported (%s) and have no effect:\n%s\nSee "Migrating indent queries" in CONTRIBUTING.md.'):format(
      lang,
      table.concat(
        vim.tbl_map(function(name)
          return '@' .. name
        end, found),
        ', '
      ),
      table.concat(files, '\n')
    ),
    vim.log.levels.WARN
  )
end

--- Gets the indent query for `lang`.
---@param lang string
---@return vim.treesitter.Query?
local function get_query(lang)
  local ok, query = pcall(ts.query.get, lang, 'indents')
  if not ok or not query then
    return
  end
  if not checked[query] then
    checked[query] = true
    check_captures(lang, query)
  end
  return query
end

--- Gets the text of a line.
---@param buf integer
---@param row integer
---@return string
local function getline(buf, row)
  return api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ''
end

--- Formats `node` for the output of `M.inspect()`.
---@param node TSNode
---@return string
local function describe(node)
  local srow, scol, erow, ecol = node:range()
  local name = node:named() and ('(%s)'):format(node:type()) or ('"%s"'):format(node:type())
  return ('%s [%d:%d - %d:%d]'):format(name, srow + 1, scol + 1, erow + 1, ecol)
end

--- Adds a line to the output of `M.inspect()`. Nodes are replaced by their description.
---@param trace string[]?
---@param fmt string
---@param ... any
local function note(trace, fmt, ...)
  if not trace then
    return
  end
  local args = { ... }
  for i = 1, select('#', ...) do
    if type(args[i]) == 'userdata' then
      args[i] = describe(args[i])
    end
  end
  trace[#trace + 1] = fmt:format(unpack(args, 1, select('#', ...)))
end

--- Gets the row of the last character of `node` (a node ending at column 0 does not cover that
--- row).
---@param node TSNode
---@return integer
local function end_row(node)
  local srow, _, erow, ecol = node:range()
  if ecol == 0 and erow > srow then
    return erow - 1
  end
  return erow
end

--- Checks whether `node` ends at or before the position.
---@param node TSNode
---@param row integer
---@param col integer
---@return boolean
local function ends_before(node, row, col)
  local _, _, erow, ecol = node:range()
  return erow < row or (erow == row and ecol <= col)
end

--- Checks whether `node` starts at or after the position.
---@param node TSNode
---@param row integer
---@param col integer
---@return boolean
local function starts_after(node, row, col)
  local srow, scol = node:start()
  return srow > row or (srow == row and scol >= col)
end

--- Checks whether `node` is an extra node (such as a comment) and not an ERROR.
---@param node TSNode
---@return boolean
local function is_extra(node)
  return node:extra() and node:type() ~= 'ERROR'
end

--- Gets the last child of `node` that ends before the position, skipping extra nodes.
---@param node TSNode
---@param row integer
---@param col integer
---@return TSNode?
local function last_child(node, row, col)
  -- children are ordered: find the number of children ending before the position
  local lo, hi = 0, node:child_count()
  while lo < hi do
    local mid = math.floor((lo + hi) / 2)
    if ends_before(assert(node:child(mid)), row, col) then
      lo = mid + 1
    else
      hi = mid
    end
  end
  for i = lo - 1, 0, -1 do
    local child = assert(node:child(i))
    if not is_extra(child) then
      return child
    end
  end
end

--- Gets the node that may be the body opened by a new line: the next sibling of the first ancestor
--- of `node` that ends before the position. (When a new line follows a header such as `while (c)`
--- or `if x:`, its body is the sibling after the header, which the walk up the tree never reaches.)
---@param node TSNode
---@param row integer
---@param col integer
---@return TSNode?
local function candidate_body(node, row, col)
  while node:parent() do
    if not ends_before(node, row, col) then
      break
    end
    local sibling = node:next_sibling()
    while sibling and is_extra(sibling) and ends_before(sibling, row, col) do
      sibling = sibling:next_sibling()
    end
    if sibling and starts_after(sibling, row, col) then
      return sibling
    end
    node = assert(node:parent())
  end
end

--- Gets the innermost tree at the position whose language has an indent query.
---@param parser vim.treesitter.LanguageTree
---@param row integer
---@param col integer
---@param first boolean whether the position is the first non-blank character of its line
---@return TSNode? root
---@return vim.treesitter.Query? query
---@return boolean? injected
local function layer_at(parser, row, col, first)
  -- (a position at the end of a line can also be at the end of a tree, but a tree that starts
  -- there has not begun yet)
  local from, to = first and col + 1 or col, first and col or col - 1

  --- Checks whether the position is outside of the range.
  local function outside(srow, scol, erow, ecol)
    return srow > row
      or (srow == row and scol >= from)
      or erow < row
      or (erow == row and ecol <= to)
  end

  local best_root, best_query, best_injected ---@type TSNode?, vim.treesitter.Query?, boolean?

  ---@param ltree vim.treesitter.LanguageTree
  local function visit(ltree)
    local injected = ltree:parent() ~= nil
    -- (a language without indent query is skipped before looking at its trees, of which there can
    -- be many: one for every comment)
    local query = get_query(ltree:lang())
    if query then
      for _, tstree in pairs(ltree:trees()) do
        local root = tstree:root()
        local candidate = not (best_root and root:byte_length() > best_root:byte_length())
        if candidate and injected then
          -- an injected tree must contain the position; its first line is indented by the language
          -- around it
          -- (For a combined injection, the root also spans the text between its ranges. Such text
          -- is indented by the injected language as well: a template directive inside an HTML
          -- element is indented like the content of the element.)
          candidate = not outside(root:range()) and not (first and root:start() == row)
        end
        if candidate then
          best_root, best_query, best_injected = root, query, injected
        end
      end
    end
    for _, child in pairs(ltree:children()) do
      visit(child)
    end
  end

  visit(parser)
  return best_root, best_query, best_injected
end

--- Runs the query on the given rows and returns the captures by node.
---@param query vim.treesitter.Query
---@param root TSNode
---@param buf integer
---@param first integer
---@param last integer
---@return table<string, nvim-treesitter.indent.Captures> captures
---@return TSNode[] opaque
local function collect(query, root, buf, first, last)
  local captures = {} ---@type table<string, nvim-treesitter.indent.Captures>
  local opaque = {} ---@type TSNode[]
  for _, match, metadata in query:iter_matches(root, buf, first, last + 1) do
    local header = metadata.scope == 'header'
    local anchor ---@type TSNode?
    for id, nodes in pairs(match) do
      if query.captures[id] == 'anchor' then
        anchor = nodes[1]
      end
    end
    for id, nodes in pairs(match) do
      local kind = KINDS[query.captures[id]]
      if kind then
        for _, node in ipairs(nodes) do
          local c = captures[node:id()]
          if not c then
            c = {}
            captures[node:id()] = c
          end
          if kind == 'align' then
            c.align = c.align or anchor
          elseif header and kind == 'indent' then
            c.header_indent = true
          elseif header and kind == 'indent_always' then
            c.header_always = true
          else
            c[kind] = true
          end
          if kind == 'opaque' then
            opaque[#opaque + 1] = node
          end
        end
      end
    end
  end
  return captures, opaque
end

--- Gets the innermost node captured `@extend` that ends before the position, and therefore reaches
--- the new line. A node captured `@extend.prevent-once` in between ends one such node.
---@param node TSNode innermost node containing the position
---@param preceding TSNode deepest node ending before the position
---@param captures table<string, nvim-treesitter.indent.Captures>
---@return TSNode?
local function extended_node(node, preceding, captures)
  local stop = false
  local current = preceding ---@type TSNode?
  while current and not current:equal(node) do
    local c = captures[current:id()]
    if c and c.prevent then
      stop = true
    end
    if c and c.extend then
      if not stop then
        return current
      end
      stop = false
    end
    current = current:parent()
  end
end

--- Computes the indent level of a line. For a blank line, this is the level of a new line after
--- the previous non-blank line.
---@param buf integer
---@param parser vim.treesitter.LanguageTree
---@param row integer
---@param trace string[]? collects the output of `M.inspect()`
---@return nvim-treesitter.indent.Level?
local function get_level(buf, parser, row, trace)
  local line = getline(buf, row)
  local new_line = not line:find('%S')

  -- position that determines the indent
  local prow, pcol = row, #line:match('^%s*')
  if new_line then
    prow = vim.fn.prevnonblank(row) - 1
    if prow < 0 then
      return
    end
    pcol = #getline(buf, prow):gsub('%s+$', '')
  end

  if new_line then
    note(trace, 'line %d is blank: new line after line %d', row + 1, prow + 1)
  end

  local root, query, injected = layer_at(parser, prow, pcol, not new_line)
  if not root or not query then
    note(trace, 'no indent query')
    return
  end
  note(trace, 'language: %s%s', query.lang, injected and ' (injected)' or '')
  local level = { net = 0, root = root, injected = injected or false } ---@type nvim-treesitter.indent.Level

  -- (for an existing line, the range of its first character: an empty range at the start of a
  -- token can also match a hidden token that ends there)
  local node = root:descendant_for_range(prow, pcol, prow, new_line and pcol or pcol + 1) or root

  local preceding, body ---@type TSNode?, TSNode?
  local last_row = row
  if new_line then
    preceding = last_child(node, prow, pcol)
    while preceding do
      local child = last_child(preceding, prow, pcol)
      if not child then
        break
      end
      preceding = child
    end
    body = preceding and candidate_body(preceding, prow, pcol)
    if body then
      last_row = math.max(last_row, (body:start()))
    end
  end

  local captures, opaque = collect(query, root, buf, prow, last_row)

  -- Lines beginning inside literal text keep their indent. (A new line is inside if the line
  -- before it is: the first line after the start of the text is still indented; an unfinished node
  -- closed with a MISSING token is still open. An existing line is also inside if the text starts
  -- with the whitespace before it, as in a heredoc.)
  local missing = preceding and preceding:missing() and preceding
  for _, o in ipairs(opaque) do
    local srow, scol = o:start()
    local inside = srow < prow or (not new_line and srow == prow and scol < pcol)
    if
      inside
      and (
        (end_row(o) >= row and not ends_before(o, prow, pcol))
        or (missing and ts.is_ancestor(o, missing))
      )
    then
      note(trace, '%s @opaque: keep the indent', o)
      level.opaque = true
      return level
    end
  end

  -- for a new line, find the node that is still open at the position
  local open_ended = false
  if new_line and preceding then
    local c = body and captures[body:id()]
    if body and c and (c.header_indent or c.header_always) then
      -- the new line is the first line of a body
      node = body
      note(trace, 'first line of the body %s', body)
    elseif preceding:missing() then
      -- an unfinished node closed with a MISSING token is still open
      node = preceding
      open_ended = true
      note(trace, 'still open: %s is missing', preceding)
    else
      local extended = extended_node(node, preceding, captures)
      if extended then
        node = extended
        open_ended = true
        note(trace, 'still open: %s @extend', extended)
      end
    end
  end

  -- count the scopes containing the line
  local starts = {} ---@type integer[] first rows of the counted scopes
  local scopes = {} ---@type table<integer, true> first rows of all scopes
  local always, outdent = 0, 0
  local always_starts = {} ---@type integer[] first rows of the `@indent.always` scopes
  local hanging = false
  local aligned = {} ---@type table<integer, true> first rows of the aligned nodes around the line
  local in_error = false
  local applies_in_error = false -- a capture on a node inside the (innermost) ERROR node applies
  -- (the ancestors are collected from the root down: walking up with `parent()` starts from the
  -- root at every step)
  local ancestors = { root } ---@type TSNode[]
  while not ancestors[#ancestors]:equal(node) do
    local child = ancestors[#ancestors]:child_with_descendant(node)
    if not child then
      break
    end
    ancestors[#ancestors + 1] = child
  end
  for depth = #ancestors, 1, -1 do
    local current = ancestors[depth]
    if not in_error and current:type() == 'ERROR' then
      in_error = true
      applies_in_error = #starts + always + outdent > 0 or level.align ~= nil or level.zero == true
    end
    local c = captures[current:id()]
    if c then
      local nstart = current:start()
      local nend = end_row(current)
      if open_ended then
        nend = math.max(nend, row)
      end
      local contains = nstart < row and row <= nend
      local opens = nstart == row
      -- with scope "header", the scope opens at the first line of the parent
      local parent = ancestors[depth - 1]
      local hstart = parent and parent:start() or nstart
      local hcontains = hstart < row and row <= nend

      if c.zero and opens then
        note(trace, '%s @indent.zero', current)
        level.zero = true
      end

      -- A line is aligned in the innermost node around it, if the anchor is on the first line of
      -- that node. Otherwise the content of the node hangs below its first line. A line in a
      -- hanging node, or in a scope inside the node, is not aligned with the anchor.
      if c.align and contains then
        local arow, acol = c.align:start()
        if arow ~= nstart then
          hanging = true
          note(trace, '%s @align: not applied (the anchor is not on its first line)', current)
        else
          aligned[nstart] = true
          if not level.align and not hanging and #starts + always == 0 then
            level.align = vim.fn.strdisplaywidth(getline(buf, arow):sub(1, acol))
            level.align_key = ('%d:%d'):format(arow, acol)
            level.align_first = nstart
            note(trace, '%s @align: column %d of %s', current, level.align, c.align)
          end
        end
      end

      for _, scope in ipairs({
        { c.indent, nstart, contains, '@indent' },
        { c.header_indent, hstart, hcontains, '@indent (scope "header")' },
      }) do
        local captured, first, inside, name = scope[1], scope[2], scope[3], scope[4]
        if captured and inside then
          scopes[first] = true
          if vim.list_contains(starts, first) then
            note(
              trace,
              '%s %s: not counted (another scope opens on line %d)',
              current,
              name,
              first + 1
            )
          else
            -- (the scopes further out determine the indent of the line where this one opens)
            local innermost = math.max(starts[1] or -1, always_starts[1] or -1) <= first
            starts[#starts + 1] = first
            local effect = innermost and '+1' or 'further out'
            note(trace, '%s %s: %s (opens on line %d)', current, name, effect, first + 1)
          end
        elseif captured then
          note(trace, '%s %s: does not contain the line', current, name)
        end
      end
      if c.indent_always and contains then
        always = always + 1
        always_starts[#always_starts + 1] = nstart
        scopes[nstart] = true
        note(trace, '%s @indent.always: +1', current)
      end
      if c.header_always and hcontains then
        always = always + 1
        always_starts[#always_starts + 1] = hstart
        scopes[hstart] = true
        note(trace, '%s @indent.always (scope "header"): +1', current)
      end
      if c.outdent and opens then
        outdent = outdent + 1
        note(trace, '%s @outdent: -1', current)
      end
    end
  end

  -- An unfinished line in broken code: the ERROR node hides the structure between the line and
  -- the nodes around it, so nothing is known about the line unless a capture inside applies.
  if not new_line and in_error and not applies_in_error then
    note(trace, 'inside an ERROR node, and no capture inside it applies')
    level.unknown = true
  end

  -- The line on which the innermost scope opens, and the levels relative to that line: one for
  -- the scopes opening there, and one for each `@indent.always` among them.
  local opener = math.max(starts[1] or -1, always_starts[1] or -1)
  if opener >= 0 and not level.align then
    local opener_net = (starts[1] == opener and 1 or 0) - outdent
    for _, start in ipairs(always_starts) do
      if start == opener then
        opener_net = opener_net + 1
      end
    end
    level.opener, level.opener_net = opener, opener_net
  end

  level.scopes, level.exits, level.aligned = scopes, outdent, aligned

  -- (an aligned line stays in the column of the anchor, also if it begins with a closing delimiter)
  level.net = level.align and 0 or #starts + always - outdent
  return level
end

--- Computes the indent for a line in the current buffer.
---@param lnum integer (1-indexed)
---@param trace string[]? collects the output of `M.inspect()`
---@return integer
local function compute(lnum, trace)
  local buf = api.nvim_get_current_buf()
  local parser = ts.get_parser(buf, nil, { error = false })
  if not parser then
    return -1
  end
  local row = lnum - 1

  -- the previous non-blank line, as reference for the relative indent
  local prev = vim.fn.prevnonblank(lnum - 1) - 1

  parser:parse({ math.max(prev, 0), row + 1 })

  local level = get_level(buf, parser, row, trace)
  if not level then
    return -1
  elseif level.opaque or level.unknown then
    -- (as a reference for other lines, an unknown line still counts with its level)
    return -1
  elseif level.zero then
    return 0
  end

  local shiftwidth = vim.fn.shiftwidth()

  -- Inside a scope: indent relative to the line on which the innermost scope opens, or to the
  -- previous line if that is in the same scope (so that changes made by hand are kept).
  if level.opener then
    local net = assert(level.opener_net)
    local other = prev > level.opener and get_level(buf, parser, prev) or nil
    if
      other
      and other.opener == level.opener
      and not other.opaque
      and not other.zero
      and other.root:equal(level.root)
    then
      local indent = vim.fn.indent(prev + 1)
      note(
        trace,
        'relative to line %d (indent %d, level %d) in the same scope: level %d',
        prev + 1,
        indent,
        other.opener_net,
        net
      )
      return math.max(0, indent + shiftwidth * (net - assert(other.opener_net)))
    end

    -- The line on which the scope opens can itself be indented by a scope (or aligned in a node)
    -- that is not around this line, since it ends before the scope of this line opens, as in
    --   function f(a,
    --     b) {
    -- Then the line is indented relative to the line on which that scope opens instead.
    local opener = level.opener
    for _ = 1, MAX_OUTER do
      other = get_level(buf, parser, opener)
      if not other or other.opaque or other.zero or not other.root:equal(level.root) then
        break
      end
      local outer ---@type integer?
      if other.align and not assert(level.aligned)[other.align_first] then
        outer = other.align_first
      elseif not other.align then
        local ended = -assert(other.exits)
        for first in pairs(assert(other.scopes)) do
          if not assert(level.scopes)[first] then
            ended = ended + 1
            outer = math.min(outer or first, first)
          end
        end
        outer = ended > 0 and outer or nil
      end
      if not outer then
        break
      end
      note(
        trace,
        'line %d is indented by a scope that ends on it: relative to line %d instead',
        opener + 1,
        outer + 1
      )
      opener = outer
    end

    local indent = vim.fn.indent(opener + 1)
    note(
      trace,
      'relative to line %d (indent %d), where the innermost scope opens: level %d',
      opener + 1,
      indent,
      net
    )
    return math.max(0, indent + shiftwidth * net)
  end

  -- outside of any scope: indent relative to the previous line, if it has the same alignment
  local other = prev >= 0 and get_level(buf, parser, prev) or nil
  if
    other
    and not other.opaque
    and not other.zero
    and other.root:equal(level.root)
    and other.align_key == level.align_key
  then
    local indent = vim.fn.indent(prev + 1)
    note(
      trace,
      'relative to line %d (indent %d, level %d): level %d',
      prev + 1,
      indent,
      other.net,
      level.net
    )
    -- (an `@outdent` without a scope around the reference line has changed its own indent only)
    return math.max(0, indent + shiftwidth * (level.net - math.max(0, other.net)))
  end

  local base = level.align or 0
  if not level.align and level.injected then
    base = vim.fn.indent(level.root:start() + 1)
  end
  note(trace, 'no reference line: level %d from column %d', level.net, base)
  return math.max(0, base + shiftwidth * level.net)
end

--- Returns the indent for {lnum} in the current buffer. Can be set directly to 'indentexpr'.
---@param lnum integer? (1-indexed) default: |v:lnum|
---@return integer # indent in columns, or -1 to keep the indent
function M.indentexpr(lnum)
  return compute(lnum or vim.v.lnum)
end

--- Shows how the indent for {lnum} in the current buffer is computed: the nodes with captures
--- around the line, their effect, and the line the result is relative to. Useful for writing indent
--- queries.
---@param lnum integer? (1-indexed) default: the cursor line
---@return string[] # lines of text
function M.inspect(lnum)
  lnum = lnum or api.nvim_win_get_cursor(0)[1]
  local trace = {} ---@type string[]
  local indent = compute(lnum, trace)
  if indent < 0 then
    trace[#trace + 1] = ('line %d: keep the indent'):format(lnum)
  else
    trace[#trace + 1] = ('line %d: indent %d'):format(lnum, indent)
  end
  return trace
end

return M
