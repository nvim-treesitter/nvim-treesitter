(comment) @comment @spell

(filter_identifier) @function.call

(function_identifier) @function.call

(test) @function.builtin

(variable) @variable

(string) @string

(interpolated_string) @string

(operator) @operator

((operator) @keyword.operator
  (#lua-match? @keyword.operator "^%a"))

(number) @number

(boolean) @boolean

(null) @constant.builtin

[
  (keyword)
  (attribute)
  (tag)
] @keyword

((tag) @keyword.import
  (#any-of? @keyword.import "include" "embed" "endembed" "import" "from" "extends" "use"))

((tag) @keyword.function
  (#any-of? @keyword.function "macro" "endmacro"))

((tag_statement
  (tag) @_tag
  (attribute) @keyword.import)
  (#any-of? @_tag "include" "embed" "use"))

(import_statement
  (keyword) @keyword.import)

(from_statement
  (keyword) @keyword.import)

(conditional) @keyword.conditional

(repeat) @keyword.repeat

(for_statement
  (keyword) @keyword.repeat)

(method) @function

(parameter) @variable.parameter

[
  "{{"
  "}}"
  "{{-"
  "-}}"
  "{{~"
  "~}}"
  "{%"
  "%}"
  "{%-"
  "-%}"
  "{%~"
  "~%}"
] @punctuation.special

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "="
  "|"
] @operator

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

(interpolated_string
  [
    "#{"
    "}"
  ] @punctuation.special)

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(hash
  [
    "{"
    "}"
  ] @punctuation.bracket)
