((if_expression) @match.scope
  (#not-has-parent? @match.scope else_clause))

(if_expression
  "if" @match)

(then_clause
  "then" @match)

(else_clause
  "else" @match)

[
  (parenthesized_expression)
  (structure)
  (signature)
  (object_expression)
  (class_body_type)
] @match.scope

[
  (for_expression)
  (while_expression)
] @match.scope.loop

[
  "begin"
  "struct"
  "sig"
  "object"
  "end"
] @match

[
  "for"
  "while"
  "done"
] @match @match.loop

(do_clause
  "do" @match.loop)

[
  (match_expression)
  (try_expression)
] @match.scope

(match_expression
  [
    "match"
    "with"
  ] @match)

(try_expression
  [
    "try"
    "with"
  ] @match)
