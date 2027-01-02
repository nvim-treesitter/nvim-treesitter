(keysym) @constant

((keysym) @constant.builtin
  (#eq? @constant.builtin "Multi_key"))

(text) @string

"include" @keyword.import

[
  (octal)
  (hex)
] @string.escape

[
  (modifier)
  "None"
] @constant.builtin

[
  "%L"
  "%H"
  "%S"
] @string.special

[
  "!"
  "~"
] @operator

[
  ":"
  "\""
] @punctuation.delimiter

[
  "<"
  ">"
] @punctuation.bracket

(comment) @comment @spell
