[
  "killed"
  "by"
  "exited"
  "with"
  "<unfinished ...>"
  "<..."
  "resumed>"
] @keyword

(errorName) @constant.builtin

(errorDescription) @keyword.exception

(syscall) @function.builtin

; Literals
[
  (integer)
  (pointer)
] @number

(value) @constant

(string) @string

[
  "="
  "|"
  "*"
  "&&"
  "=="
  "=>"
  "~"
] @operator

; Punctuation
[
  "+++"
  "---"
  "..."
] @punctuation.special

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

"," @punctuation.delimiter

(comment) @comment @spell
