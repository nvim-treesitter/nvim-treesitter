-- Indentation by scope containment.
--
-- A node captured `@indent` opens a scope that covers the lines after its first line through its
-- last line. A line is indented one level more than the line on which the innermost scope around
-- it opens, minus the `@outdent` nodes the line begins with. See CONTRIBUTING.md for the query
-- captures.

local ts = vim.treesitter
local api = vim.api

local M = {}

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

-- A node inside which injected languages do not indent lines.
local NO_INJECTION = 'indent.no-injection'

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
---@field header? boolean `@indent` with scope "header": opens at the first line of the parent
---@field align? TSNode the anchor

--- The position that determines the indent of a line: its first non-blank character, or the end
--- of the previous non-blank line (a blank line is indented like a new line after that line).
---@class nvim-treesitter.indent.Position
---@field row integer row of the line
---@field new boolean whether the line is blank
---@field prow integer
---@field pcol integer

---@class nvim-treesitter.indent.Level
---@field root TSNode root of the tree whose query indents the line
---@field injected boolean
---@field opaque? integer first row of the literal text inside which the line begins
---@field zero? boolean
---@field unknown? boolean no capture applies to a line in an ERROR node
---@field opener integer row on which the innermost scope around the line opens (-1 if there is none)
---@field net integer indent levels relative to the line `opener`
---@field scopes table<integer, true> first rows of the scopes around the line
---@field exits integer `@outdent` nodes the line begins with
---@field align? integer column of the anchor
---@field align_first? integer first row of the node in which the line is aligned
---@field aligned table<integer, true> first rows of the aligned nodes around the line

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
  if not ok then
    vim.notify_once(
      ('nvim-treesitter: invalid indent query for "%s":\n%s'):format(lang, query),
      vim.log.levels.ERROR
    )
    return
  elseif not query then
    return
  end
  if not checked[query] then
    checked[query] = true
    check_captures(lang, query)
  end
  return query
end

--- Gets the text of a line.
---@param row integer
---@return string
local function getline(row)
  return api.nvim_buf_get_lines(0, row, row + 1, false)[1] or ''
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

--- Gets the last token before `node`, skipping extra nodes.
---@param node TSNode
---@param row integer
---@param col integer
---@return TSNode?
local function token_before(node, row, col)
  local current = node ---@type TSNode?
  while current do
    local sibling = current:prev_sibling()
    while sibling and is_extra(sibling) do
      sibling = sibling:prev_sibling()
    end
    if sibling then
      local child = last_child(sibling, row, col)
      while child do
        sibling = child
        child = last_child(sibling, row, col)
      end
      return sibling
    end
    current = current:parent()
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

--- Gets the position that determines the indent of the line `row`.
---@param row integer
---@return nvim-treesitter.indent.Position?
local function position(row)
  local line = getline(row)
  if line:find('%S') then
    return { row = row, new = false, prow = row, pcol = #line:match('^%s*') }
  end
  local prow = vim.fn.prevnonblank(row) - 1
  if prow < 0 then
    return
  end
  local text = getline(prow):gsub('%s+$', '')
  return { row = row, new = true, prow = prow, pcol = #text }
end

--- Gets the row of the first line of text in an injected tree. (If a newline is a token in the
--- injected language, the tree starts at the end of the line before the text.)
---@param root TSNode
---@return integer
local function first_row(root)
  local row, col = root:start()
  if getline(row):find('%S', col + 1) then
    return row
  end
  local lnum = vim.fn.nextnonblank(row + 2)
  return lnum > 0 and lnum - 1 or row
end

--- Gets the innermost tree at the position whose language has an indent query.
---@param parser vim.treesitter.LanguageTree
---@param pos nvim-treesitter.indent.Position
---@return TSNode? root
---@return vim.treesitter.Query? query
---@return boolean? injected
local function layer_at(parser, pos)
  local row, col, first = pos.prow, pos.pcol, not pos.new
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

  --- Checks whether the position is in a node whose lines are not indented by an injected language.
  ---@param query vim.treesitter.Query
  ---@param root TSNode
  ---@return boolean
  local function prevents_injection(query, root)
    if not vim.list_contains(query.captures, NO_INJECTION) then
      return false
    end
    for id, node in query:iter_captures(root, 0, row, row + 1) do
      if query.captures[id] == NO_INJECTION and not outside(node:range()) then
        return true
      end
    end
    return false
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
          candidate = not outside(root:range()) and not (first and first_row(root) == row)
        end
        if candidate then
          best_root, best_query, best_injected = root, query, injected
          if prevents_injection(query, root) then
            return
          end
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
---@param first integer
---@param last integer
---@return table<string, nvim-treesitter.indent.Captures> captures
---@return TSNode[] opaque
local function collect(query, root, first, last)
  local captures = {} ---@type table<string, nvim-treesitter.indent.Captures>
  local opaque = {} ---@type TSNode[]
  for _, match, metadata in query:iter_matches(root, 0, first, last + 1) do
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
            c.header = true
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
---@param preceding TSNode? deepest node ending before the position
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

--- Gets the innermost node containing the position and, for a new line, the deepest node ending
--- before it and the node that may be the body opened by the new line.
---@param root TSNode
---@param pos nvim-treesitter.indent.Position
---@return TSNode node
---@return TSNode? preceding
---@return TSNode? body
local function nodes_at(root, pos)
  local prow, pcol = pos.prow, pos.pcol
  if not pos.new then
    -- (the range of the first character of the line: an empty range at the start of a token can
    -- also match a hidden token that ends there)
    return root:descendant_for_range(prow, pcol, prow, pcol + 1) or root
  end
  local node = root:descendant_for_range(prow, pcol, prow, pcol) or root
  local preceding = last_child(node, prow, pcol)
  while preceding do
    local child = last_child(preceding, prow, pcol)
    if not child then
      break
    end
    preceding = child
  end
  -- Several unfinished nodes can be closed at the same position, the innermost one first. (A node
  -- without text is only a placeholder and not open.)
  local missing = preceding
  while missing and missing:missing() do
    local parent = missing:parent()
    if parent and parent:byte_length() > 0 then
      preceding = missing
    end
    missing = token_before(missing, prow, pcol)
  end
  return node, preceding, preceding and candidate_body(preceding, prow, pcol)
end

--- Gets the node captured `@opaque` inside which the line begins. A new line is inside if the line
--- before it is (the first line after the start of the text is still indented), and an unfinished
--- node closed with a MISSING token is still open; an existing line also if the text starts with the
--- whitespace before it, as in a heredoc.
---@param opaque TSNode[]
---@param pos nvim-treesitter.indent.Position
---@param preceding TSNode? deepest node ending before a new line
---@return TSNode?
local function opaque_at(opaque, pos, preceding)
  local missing = preceding and preceding:missing() and preceding
  for _, node in ipairs(opaque) do
    local srow, scol = node:start()
    local inside = srow < pos.prow or (not pos.new and srow == pos.prow and scol < pos.pcol)
    if
      inside
      and (
        (end_row(node) >= pos.row and not ends_before(node, pos.prow, pos.pcol))
        or (missing and ts.is_ancestor(node, missing))
      )
    then
      return node
    end
  end
end

--- Gets the innermost node around the position that is closed with a MISSING token between the
--- position and the end of the new line. (If the newline that ends the last line of the node is, or
--- is part of, a token, the MISSING token comes after it.)
---@param node TSNode innermost node containing the position
---@param pos nvim-treesitter.indent.Position
---@return TSNode? node
---@return TSNode? missing
local function unfinished_node(node, pos)
  local current = node ---@type TSNode?
  while current do
    local count = current:child_count()
    local last = count > 0 and current:child(count - 1)
    if
      last
      and last:missing()
      and starts_after(last, pos.prow, pos.pcol)
      and last:start() <= pos.row
    then
      return current, last
    end
    current = current:parent()
  end
end

--- For a new line, gets the node that is still open at the position, and whether it (and the nodes
--- around it) reach the new line.
---@param pos nvim-treesitter.indent.Position
---@param node TSNode innermost node containing the position
---@param preceding TSNode? deepest node ending before the position
---@param body TSNode? node that may be the body opened by the new line
---@param captures table<string, nvim-treesitter.indent.Captures>
---@param trace string[]?
---@return TSNode node
---@return boolean open_ended
local function open_node(pos, node, preceding, body, captures, trace)
  local c = body and captures[body:id()]
  if body and c and c.header then
    -- the new line is the first line of a body
    note(trace, 'first line of the body %s', body)
    return body, false
  elseif preceding and preceding:missing() then
    -- an unfinished node closed with a MISSING token is still open, and so is a node inside it that
    -- is not closed at all
    local previous = token_before(preceding, pos.prow, pos.pcol)
    local parent = preceding:parent()
    while previous and parent and not ts.is_ancestor(parent, previous) do
      parent = parent:parent()
    end
    local extended = previous and parent and extended_node(parent, previous, captures)
    if extended then
      note(trace, 'still open: %s @extend', extended)
      return extended, true
    end
    note(trace, 'still open: %s is missing', preceding)
    return preceding, true
  end
  local extended = extended_node(node, preceding, captures)
  if extended then
    note(trace, 'still open: %s @extend', extended)
    return extended, true
  end
  if not pos.new then
    -- (an existing line is inside its own node, also if a node around it is unfinished)
    return node, false
  end
  local unfinished, missing = unfinished_node(node, pos)
  if unfinished then
    note(trace, 'still open: %s is missing', missing)
    return unfinished, true
  end
  return node, false
end

--- Gets `node` and its ancestors, from the root down. (Walking up with `parent()` starts from the
--- root at every step.)
---@param root TSNode
---@param node TSNode
---@return TSNode[]
local function ancestors_of(root, node)
  local ancestors = { root } ---@type TSNode[]
  while not ancestors[#ancestors]:equal(node) do
    local child = ancestors[#ancestors]:child_with_descendant(node)
    if not child then
      break
    end
    ancestors[#ancestors + 1] = child
  end
  return ancestors
end

--- Collects the scopes and the alignment around the line from `node` and its ancestors.
---@param level nvim-treesitter.indent.Level
---@param pos nvim-treesitter.indent.Position
---@param node TSNode
---@param open_ended boolean whether the nodes that end before a new line reach it
---@param captures table<string, nvim-treesitter.indent.Captures>
---@param trace string[]?
local function walk(level, pos, node, open_ended, captures, trace)
  local row = pos.row
  local starts = {} ---@type integer[] first rows of the counted scopes, innermost first
  local always_starts = {} ---@type integer[] first rows of the `@indent.always` scopes
  local outdent = 0
  local hanging = false
  local in_error = false
  local applies_in_error = false -- a capture on a node inside the (innermost) ERROR node applies

  --- Adds a scope that opens on the row `first`. Scopes that open on the same row count once.
  ---@param current TSNode
  ---@param name string
  ---@param first integer
  local function add_scope(current, name, first)
    level.scopes[first] = true
    if starts[#starts] == first then
      note(trace, '%s %s: not counted (another scope opens on line %d)', current, name, first + 1)
    else
      -- (the scopes further out determine the indent of the line where this one opens)
      local innermost = math.max(starts[1] or -1, always_starts[1] or -1) <= first
      starts[#starts + 1] = first
      note(
        trace,
        '%s %s: %s (opens on line %d)',
        current,
        name,
        innermost and '+1' or 'further out',
        first + 1
      )
    end
  end

  local ancestors = ancestors_of(level.root, node)
  for depth = #ancestors, 1, -1 do
    local current = ancestors[depth]
    if not in_error and current:type() == 'ERROR' then
      in_error = true
      applies_in_error = #starts + #always_starts + outdent > 0
        or level.align ~= nil
        or level.zero == true
    end
    local c = captures[current:id()]
    if c then
      local nstart = current:start()
      local nend = end_row(current)
      if open_ended then
        nend = math.max(nend, row)
      end
      -- (the first line of a node without text, a placeholder in unfinished code, is the new line)
      local contains = nstart < row and row <= nend and current:byte_length() > 0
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
          level.aligned[nstart] = true
          if not level.align and not hanging and #starts + #always_starts == 0 then
            level.align = vim.fn.strdisplaywidth(getline(arow):sub(1, acol))
            level.align_first = nstart
            note(trace, '%s @align: column %d of %s', current, level.align, c.align)
          end
        end
      end

      if c.indent and contains then
        add_scope(current, '@indent', nstart)
      elseif c.indent then
        note(trace, '%s @indent: does not contain the line', current)
      end
      if c.header and hcontains then
        add_scope(current, '@indent (scope "header")', hstart)
      elseif c.header then
        note(trace, '%s @indent (scope "header"): does not contain the line', current)
      end
      if c.indent_always and contains then
        always_starts[#always_starts + 1] = nstart
        level.scopes[nstart] = true
        note(trace, '%s @indent.always: +1', current)
      end
      if c.outdent and opens then
        outdent = outdent + 1
        note(trace, '%s @outdent: -1', current)
      end
    end
  end
  level.exits = outdent

  -- An unfinished line in broken code: the ERROR node hides the structure between the line and
  -- the nodes around it, so nothing is known about the line unless a capture inside applies.
  if not pos.new and in_error and not applies_in_error then
    note(trace, 'inside an ERROR node, and no capture inside it applies')
    level.unknown = true
  end

  -- the line on which the innermost scope opens, and the levels relative to that line: one for the
  -- scopes opening there, and one for each `@indent.always` among them
  local opener = math.max(starts[1] or -1, always_starts[1] or -1)
  level.opener = opener
  level.net = (starts[1] == opener and 1 or 0) - outdent
  for _, start in ipairs(always_starts) do
    if start == opener then
      level.net = level.net + 1
    end
  end
end

--- Finds the scopes and the alignment around a line. For a blank line, these are the ones around
--- a new line after the previous non-blank line.
---@param parser vim.treesitter.LanguageTree
---@param row integer
---@param trace string[]? collects the output of `M.inspect()`
---@return nvim-treesitter.indent.Level?
local function get_level(parser, row, trace)
  local pos = position(row)
  if not pos then
    return
  end
  if pos.new then
    note(trace, 'line %d is blank: new line after line %d', row + 1, pos.prow + 1)
  end

  local root, query, injected = layer_at(parser, pos)
  if not root or not query then
    note(trace, 'no indent query')
    return
  end
  note(trace, 'language: %s%s', query.lang, injected and ' (injected)' or '')
  ---@type nvim-treesitter.indent.Level
  local level = {
    root = root,
    injected = injected or false,
    opener = -1,
    net = 0,
    scopes = {},
    exits = 0,
    aligned = {},
  }

  local node, preceding, body = nodes_at(root, pos)
  local last_row = body and math.max(row, (body:start())) or row
  local captures, opaque = collect(query, root, pos.prow, last_row)

  local text = opaque_at(opaque, pos, preceding)
  if text then
    note(trace, '%s @opaque: keep the indent', text)
    level.opaque = (text:start())
    return level
  end

  local open_ended ---@type boolean
  node, open_ended = open_node(pos, node, preceding, body, captures, trace)
  walk(level, pos, node, open_ended, captures, trace)
  return level
end

--- Finds the line relative to which a line is indented: the previous line if it is in the same scope
--- (changes made by hand are kept), else the line on which the innermost scope opens. If that line is
--- itself indented by a scope (or aligned in a node) that is not around this line (`b) {` after
--- `function f(a,`), it is the line on which that scope opens.
---@param parser vim.treesitter.LanguageTree
---@param level nvim-treesitter.indent.Level
---@param prev integer row of the previous non-blank line (-1 if there is none)
---@param trace string[]?
---@return integer? row
---@return nvim-treesitter.indent.Level?
local function reference(parser, level, prev, trace)
  --- Gets the level of a line, if its indent can be compared to this line.
  ---@param row integer
  local function comparable(row)
    local other = get_level(parser, row)
    return other and other.root:equal(level.root) and other or nil
  end

  local row = prev
  local other ---@type nvim-treesitter.indent.Level?
  while row > level.opener do
    other = comparable(row)
    if other and other.opaque then
      -- the line on which the literal text starts (for a heredoc, the line before the text)
      row = other.opaque < row and other.opaque or vim.fn.prevnonblank(row) - 1
    elseif other and other.zero and level.opener < 0 then
      row = vim.fn.prevnonblank(row) - 1
    else
      break
    end
  end

  local in_scope = row > level.opener
    and other
    and not other.zero
    and other.opener == level.opener
    and other.align == level.align
  if not in_scope then
    if level.opener >= 0 then
      row = level.opener
      other = comparable(row)
    elseif row < 0 or not other then
      return
    end
  end

  while other and not other.opaque and not other.zero do
    local outer ---@type integer?
    if other.align then
      outer = not level.aligned[other.align_first] and other.align_first or nil
    else
      local ended = -other.exits
      for first in pairs(other.scopes) do
        if not level.scopes[first] then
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
      row + 1,
      outer + 1
    )
    row = outer
    other = comparable(row)
  end
  return row, other
end

--- Computes the indent for a line in the current buffer.
---@param lnum integer (1-indexed)
---@param trace string[]? collects the output of `M.inspect()`
---@return integer
local function compute(lnum, trace)
  local parser = ts.get_parser(0, nil, { error = false })
  if not parser then
    return -1
  end
  local row = lnum - 1
  local prev = vim.fn.prevnonblank(lnum - 1) - 1

  parser:parse({ math.max(prev, 0), row + 1 })

  local level = get_level(parser, row, trace)
  if not level or level.opaque or level.unknown then
    -- (as a reference for other lines, an unknown line still counts with its level)
    return -1
  elseif level.zero then
    return 0
  end

  local ref, other = reference(parser, level, prev, trace)
  local base = 0 ---@type integer
  local net = level.net
  local column = level.align
  if column then
    -- (an aligned line stays in the column of the anchor, also if it begins with a closing
    -- delimiter)
    net = 0
    if ref == prev and other and other.align == column then
      base = vim.fn.indent(prev + 1)
      note(trace, 'relative to line %d (indent %d), which is aligned as well', prev + 1, base)
    else
      base = column
      note(trace, 'aligned with column %d', base)
    end
  elseif not ref then
    if level.injected then
      base = vim.fn.indent(first_row(level.root) + 1)
    end
    note(trace, 'no reference line: level %d from column %d', net, base)
  else
    base = vim.fn.indent(ref + 1)
    if ref == level.opener then
      note(
        trace,
        'relative to line %d (indent %d), where the innermost scope opens: level %d',
        ref + 1,
        base,
        net
      )
    elseif other and level.opener >= 0 and ref > level.opener then
      note(
        trace,
        'relative to line %d (indent %d, level %d) in the same scope: level %d',
        ref + 1,
        base,
        other.net,
        net
      )
      net = net - other.net
    else
      -- (an `@outdent` without a scope around the reference line has changed its own indent only)
      note(trace, 'relative to line %d (indent %d): level %d', ref + 1, base, net)
    end
  end
  return math.max(0, base + vim.fn.shiftwidth() * net)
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
