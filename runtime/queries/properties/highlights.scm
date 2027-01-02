(comment) @comment @spell

(key) @property

(value) @string

(value
  (escape) @string.escape)

((value) @boolean
  (#any-of? @boolean "true" "false"))

((value) @number
  (#lua-match? @number "^%d+$"))

((index) @number
  (#lua-match? @number "^%d+$"))

((substitution
  (key) @constant)
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(substitution
  (key) @function.call
  "::" @punctuation.delimiter
  (secret) @string.special)

(property
  "=" @operator)

(property
  ":" @punctuation.delimiter)

[
  "${"
  "}"
  "\\"
] @punctuation.special

(substitution
  ":" @punctuation.delimiter)

[
  "["
  "]"
] @punctuation.bracket

"." @punctuation.delimiter
