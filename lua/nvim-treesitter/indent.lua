-- Indentation by scope containment.
--
-- A node captured `@indent` opens a scope that covers the lines after its first line through its
-- last line. The level of a line is the number of scopes that cover it (scopes opening on the same
-- line count once), minus the `@outdent` nodes the line begins with. See CONTRIBUTING.md for the
-- query captures.
--
-- Languages whose query still uses the previous captures are served by `_indent_legacy.lua`.

local ts = vim.treesitter
local api = vim.api

local M = {}

-- Number of previous lines tried as reference for the relative indent.
local MAX_REFERENCES = 4

---@type table<string, string>
local KINDS = {
  ['indent'] = 'indent',
  ['indent.always'] = 'indent_always',
  ['outdent'] = 'outdent',
  ['outdent.always'] = 'outdent_always',
  ['indent.zero'] = 'zero',
  ['align'] = 'align',
  ['extend'] = 'extend',
  ['extend.prevent-once'] = 'prevent',
  ['opaque'] = 'opaque',
}

local LEGACY = {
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
---@field outdent_always? boolean
---@field zero? boolean
---@field extend? boolean
---@field prevent? boolean
---@field opaque? boolean
---@field unknown? boolean no capture applies to a line in an ERROR node
---@field header_indent? boolean `@indent` with scope "header": opens at the first line of the parent
---@field header_always? boolean `@indent.always` with scope "header"
---@field align? TSNode the anchor

---@class nvim-treesitter.indent.Level
---@field net integer indent levels (relative to `align` if set)
---@field opener? integer row on which the innermost scope around the line opens
---@field opener_net? integer indent levels relative to the line `opener`
---@field scopes? table<integer, true> first rows of the scopes around the line
---@field exits? integer `@outdent` nodes the line begins with
---@field align_first? integer first row of the aligned node around the line
---@field align? integer column of the anchor
---@field align_key? string identifies the anchor
---@field zero? boolean
---@field opaque? boolean
---@field unknown? boolean no capture applies to a line in an ERROR node
---@field legacy? boolean
---@field root TSNode
---@field injected boolean

---@type table<vim.treesitter.Query, boolean>
local is_legacy = setmetatable({}, { __mode = 'k' })

--- Gets the indent query for `lang`, and whether it uses the previous captures.
---@param lang string
---@return vim.treesitter.Query? query
---@return boolean? legacy
local function get_query(lang)
  local ok, query = pcall(ts.query.get, lang, 'indents')
  if not ok or not query then
    return
  end
  if is_legacy[query] == nil then
    is_legacy[query] = vim.iter(LEGACY):any(function(name)
      return vim.list_contains(query.captures, name)
    end)
  end
  return query, is_legacy[query]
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

--- Checks whether `node` is an ERROR or its last token is MISSING.
---@param node TSNode
---@return boolean
local function is_unclosed(node)
  while true do
    if node:missing() or node:type() == 'ERROR' then
      return true
    end
    local last ---@type TSNode?
    for i = node:child_count() - 1, 0, -1 do
      local child = assert(node:child(i))
      if not is_extra(child) then
        last = child
        break
      end
    end
    if not last then
      return false
    end
    node = last
  end
end

--- Gets the last child of `node` that ends before the position, skipping extra nodes. If the
--- parser closed both `node` and the child before it with MISSING tokens, that child is the
--- innermost open node and is returned instead.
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

  local last, prev ---@type TSNode?, TSNode?
  for i = lo - 1, 0, -1 do
    local child = assert(node:child(i))
    if not is_extra(child) then
      if not last then
        last = child
      else
        prev = child
        break
      end
    end
  end
  if last and prev and last:missing() then
    local lrow, lcol = last:start()
    local _, _, prow, pcol = prev:range()
    if prow == lrow and pcol == lcol and is_unclosed(prev) then
      return prev
    end
  end
  return last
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
---@return boolean? legacy
---@return boolean? injected
local function layer_at(parser, row, col, first)
  local best_root, best_query, best_legacy, best_injected ---@type TSNode?, vim.treesitter.Query?, boolean?, boolean?
  parser:for_each_tree(function(tstree, ltree)
    local root = tstree:root()
    local injected = ltree:parent() ~= nil
    -- an injected tree must contain the position
    -- (a position at the end of a line can also be at the end of the tree)
    if
      injected
      and (starts_after(root, row, col + 1) or ends_before(root, row, first and col or col - 1))
    then
      return
    end
    -- the first line of an injected tree is indented by the language around it
    if injected and first and root:start() == row then
      return
    end
    if best_root and root:byte_length() > best_root:byte_length() then
      return
    end
    local query, legacy = get_query(ltree:lang())
    if query then
      best_root, best_query, best_legacy, best_injected = root, query, legacy, injected
    end
  end)
  return best_root, best_query, best_legacy, best_injected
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

--- Checks whether a node captured `@extend` before the position reaches the new line. In that
--- case, returns that node.
---@param node TSNode innermost node containing the position
---@param preceding TSNode deepest node ending before the position
---@param captures table<string, nvim-treesitter.indent.Captures>
---@param prow integer row of the position
---@return TSNode?
local function extended_node(node, preceding, captures, prow)
  local stop = false
  local content_row = end_row(preceding)
  local current = preceding ---@type TSNode?
  while current and not current:equal(node) do
    local c = captures[current:id()]
    local captured, extend = false, false
    if c and c.prevent then
      stop = true
    end
    if c and c.extend then
      captured = true
      -- the new line directly follows the node, or is indented more than the node's first line
      extend = content_row == prow or vim.fn.indent(prow + 1) > vim.fn.indent(current:start() + 1)
    end
    if captured and stop then
      stop = false
    elseif extend then
      return current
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

  local root, query, legacy, injected = layer_at(parser, prow, pcol, not new_line)
  if not root or not query then
    note(trace, 'no indent query')
    return
  end
  note(trace, 'language: %s%s', query.lang, injected and ' (injected)' or '')
  local level = { net = 0, root = root, injected = injected or false } ---@type nvim-treesitter.indent.Level
  if legacy then
    note(trace, 'the query uses the previous captures')
    level.legacy = true
    return level
  end

  local node = root:descendant_for_range(prow, pcol, prow, pcol) or root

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
  -- before it is: the first line after the start of the text is still indented.)
  for _, o in ipairs(opaque) do
    if o:start() < prow and end_row(o) >= row and not ends_before(o, prow, pcol) then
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
      local extended = extended_node(node, preceding, captures, prow)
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
  local align_start, align_always ---@type integer?, integer?
  local hanging = false
  local in_error = false
  local applies_in_error = false -- a capture on a node inside the (innermost) ERROR node applies
  local current = node ---@type TSNode?
  while current do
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
      local parent = current:parent()
      local hstart = parent and parent:start() or nstart
      local hcontains = hstart < row and row <= nend
      local start = nstart

      if c.zero and opens then
        note(trace, '%s @indent.zero', current)
        level.zero = true
      end

      -- The innermost alignment wins. It applies if the anchor is on the first line of the node;
      -- otherwise the content of the node hangs below its first line, which also ends the
      -- alignment of the nodes around it.
      if c.align and contains and not level.align and not hanging then
        local arow, acol = c.align:start()
        if arow == nstart then
          level.align = vim.fn.strdisplaywidth(getline(buf, arow):sub(1, acol))
          level.align_key = ('%d:%d'):format(arow, acol)
          align_start, align_always = start, always
          level.align_first = nstart
          note(trace, '%s @align: column %d of %s', current, level.align, c.align)
        else
          hanging = true
          note(trace, '%s @align: not applied (the anchor is not on its first line)', current)
        end
      end

      local has_indent = c.indent or c.indent_always or c.header_indent or c.header_always
      local has_outdent = c.outdent or c.outdent_always
      -- a node with both captures cancels its own level
      if has_indent and has_outdent then
        note(trace, '%s @indent and @outdent: no effect', current)
      else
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
        if has_outdent and opens then
          outdent = outdent + 1
          note(trace, '%s @outdent: -1', current)
        end
      end
    end
    current = current:parent()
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
  if opener >= 0 and not (level.align and opener <= assert(align_start)) then
    local opener_net = (starts[1] == opener and 1 or 0) - outdent
    for _, start in ipairs(always_starts) do
      if start == opener then
        opener_net = opener_net + 1
      end
    end
    level.opener, level.opener_net = opener, opener_net
    -- a scope inside an aligned node replaces the alignment
    level.align, level.align_key = nil, nil
  end

  level.scopes, level.exits = scopes, outdent

  local levels = #starts
  if level.align then
    -- no scope opens inside the aligned node (after its first line)
    levels = 0
    always = assert(align_always)
    -- a closing delimiter stays in the aligned column
    outdent = math.min(outdent, levels + always)
  end
  -- (an `@outdent` without a scope around the line has no effect)
  level.net = math.max(0, levels + always - outdent)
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

  -- previous non-blank lines as reference for the relative indent
  local references = {} ---@type integer[]
  local ref = vim.fn.prevnonblank(lnum - 1)
  while ref > 0 and #references < MAX_REFERENCES do
    references[#references + 1] = ref - 1
    ref = vim.fn.prevnonblank(ref - 1)
  end

  parser:parse({ references[#references] or row, row + 1 })

  local level = get_level(buf, parser, row, trace)
  if not level then
    return -1
  elseif level.legacy then
    return require('nvim-treesitter._indent_legacy').get_indent(lnum)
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
    for _, r in ipairs(references) do
      local other = r > level.opener and get_level(buf, parser, r)
      if not other or not other.opaque then
        if
          other
          and other.opener == level.opener
          and not other.legacy
          and not other.zero
          and other.root:equal(level.root)
        then
          local indent = vim.fn.indent(r + 1)
          note(
            trace,
            'relative to line %d (indent %d, level %d) in the same scope: level %d',
            r + 1,
            indent,
            other.opener_net,
            net
          )
          return math.max(0, indent + shiftwidth * (net - assert(other.opener_net)))
        end
        break
      end
    end
    -- The line on which the scope opens can itself be indented by a scope (or aligned in a node)
    -- that is not around this line, since it ends before the scope of this line opens, as in
    --   function f(a,
    --     b) {
    -- Then the line is indented relative to the line on which that scope opens instead.
    local opener = level.opener
    for _ = 1, MAX_REFERENCES do
      local other = get_level(buf, parser, opener)
      if
        not other
        or other.legacy
        or other.opaque
        or other.zero
        or not other.root:equal(level.root)
      then
        break
      end
      local outer ---@type integer?
      if other.align and other.align_first ~= level.align_first then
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

  -- outside of any scope: indent relative to a previous line with the same alignment
  for _, r in ipairs(references) do
    local other = get_level(buf, parser, r)
    if
      other
      and not other.legacy
      and not other.opaque
      and not other.zero
      and other.root:equal(level.root)
      and other.align_key == level.align_key
    then
      note(
        trace,
        'relative to line %d (indent %d, level %d): level %d',
        r + 1,
        vim.fn.indent(r + 1),
        other.net,
        level.net
      )
      return math.max(0, vim.fn.indent(r + 1) + shiftwidth * (level.net - other.net))
    end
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
