(comment) @comment @spell

(null) @constant.builtin

[
  (true)
  (false)
] @boolean

[
  (number)
  (unit)
] @number

(string) @string

(multiline_string) @string

(string
  (escape_sequence) @string.escape)

(unquoted_string) @string

[
  "url"
  "file"
  "classpath"
  "required"
  "include"
] @keyword.import

(substitution
  [
    "${"
    "${?"
    "}"
  ] @punctuation.special)

(substitution
  (_) @variable.member)

(path
  (_) @property)

(substitution
  (path
    (_) @variable.member))

(value
  [
    "="
    "+="
  ] @operator)

(value
  ":" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"," @punctuation.delimiter

(unquoted_path
  "." @punctuation.delimiter)
