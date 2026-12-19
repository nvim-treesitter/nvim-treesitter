(core) @function

(operator) @operator

(word) @variable

((word) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(number) @number

(string) @string

[
  (start_definition)
  (end_definition)
] @punctuation.delimiter

(comment) @comment @spell
