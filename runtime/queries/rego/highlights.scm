; highlights.scm
[
  (import)
  (package)
] @keyword.import

[
  (with)
  (as)
  (some)
  (contains)
  (default)
] @keyword

(module
  (as) @keyword.import)

[
  (every)
  (in)
] @keyword.repeat

(membership
  (in) @keyword.operator)

(not) @keyword.operator

[
  (if)
  (else)
] @keyword.conditional

"null" @constant.builtin

[
  "true"
  "false"
] @boolean

[
  (assignment_operator)
  (bool_operator)
  (arith_operator)
  (bin_operator)
] @operator

[
  (string)
  (raw_string)
] @string

(term
  (ref
    (var))) @variable

(comment) @comment @spell

(number) @number

(expr_call
  func_name: (fn_name
    (var) @function.call .))

(rule_args
  (term) @variable.parameter)

[
  (open_paren)
  (close_paren)
  (open_bracket)
  (close_bracket)
  (open_curly)
  (close_curly)
] @punctuation.bracket

(rule
  (rule_head
    (var) @function))
