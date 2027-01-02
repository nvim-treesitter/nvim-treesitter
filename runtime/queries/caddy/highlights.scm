(comment) @comment @spell

(env) @constant

[
  (argv)
  (block_variable)
  (placeholder)
] @variable.builtin

(value) @variable

(keyword) @keyword

((keyword) @keyword.import
  (#eq? @keyword.import "import"))

(boolean) @boolean

(placeholder
  [
    "{"
    "}"
  ] @punctuation.special)

(auto) @constant.builtin

[
  (string_literal)
  (quoted_string_literal)
  (address)
] @string

[
  (matcher)
  (route)
  (snippet_name)
] @string.special

[
  (numeric_literal)
  (time)
  (size)
  (ip_literal)
] @number

[
  "{"
  "}"
] @punctuation.bracket

"," @punctuation.delimiter
