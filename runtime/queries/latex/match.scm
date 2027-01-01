[
  (generic_environment)
  (math_environment)
  (verbatim_environment)
  (comment_environment)
  (listing_environment)
  (minted_environment)
  (luacode_environment)
  (displayed_equation)
  (inline_formula)
  (math_delimiter)
  (block_comment)
] @match.scope

[
  (begin)
  (end)
  "\\["
  "\\]"
  "$$"
  "\\("
  "\\)"
  "$"
  "\\left"
  "\\right"
  "\\iffalse"
  "\\fi"
] @match

(generic_environment) @match.scope.case

(enum_item
  "\\item" @match.case)
