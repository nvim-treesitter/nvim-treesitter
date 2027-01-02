(comment) @comment @spell

(env) @constant

[
  (argv)
  (block_variable)
  (placeholder)
] @variable.builtin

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
  (value)
] @string

; the argument of `import` can also be the name of a snippet
(directive
  (keyword) @_import
  .
  (value) @string.special.path
  (#eq? @_import "import")
  (#lua-match? @string.special.path "[./*]"))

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
