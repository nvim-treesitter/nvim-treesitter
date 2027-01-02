; Keywords
[
  "eval"
  "let"
] @keyword

; Function
(function) @function

; Method
(method) @function.method

; Parameter
(parameter) @variable.parameter

; Variables
(identifier) @variable

; Operators
[
  "="
  (step)
] @operator

"\\" @keyword.function

; Punctuation
[
  "("
  ")"
] @punctuation.bracket

[
  ":"
  "->"
] @punctuation.delimiter

; Comments
(comment) @comment @spell
