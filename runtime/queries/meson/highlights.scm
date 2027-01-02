(comment) @comment @spell

(number) @number

(bool) @boolean

(identifier) @variable

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

[
  ":"
  ","
  "."
] @punctuation.delimiter

[
  "and"
  "not"
  "or"
  "in"
] @keyword.operator

[
  "="
  "=="
  "!="
  "+"
  "/"
  "/="
  "+="
  "-="
  ">"
  ">="
] @operator

(ternaryoperator
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "if"
  "elif"
  "else"
  "endif"
] @keyword.conditional

[
  "foreach"
  "endforeach"
  (keyword_break)
  (keyword_continue)
] @keyword.repeat

(string) @string

"@" @punctuation.special

(normal_command
  command: (identifier) @function.call)

(expression_statement
  "."
  .
  (normal_command
    command: (identifier) @function.method.call))

(expression_statement
  "."
  .
  (expression_statement
    .
    (normal_command
      command: (identifier) @function.method.call)))

(pair
  key: (identifier) @variable.parameter)

(escape_sequence) @string.escape

((identifier) @variable.builtin
  (#any-of? @variable.builtin "meson" "host_machine" "build_machine" "target_machine"))
