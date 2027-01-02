; Comments
(comment) @comment @spell

; Generic Key-value pairs and dictionary keywords
(key_value
  keyword: (identifier) @property)

(dict
  key: (identifier) @type)

; Macros
(macro
  [
    "$"
    "${"
    (prev_scope)
  ] @punctuation.special)

(macro
  (identifier) @variable)

; Directives
"#" @keyword.directive

(preproc_call
  directive: (identifier) @keyword.directive)

(preproc_call
  "#" @keyword.import
  .
  directive: (identifier) @keyword.import @_directive
  (#lua-match? @_directive "^include"))

(preproc_call
  argument: (identifier) @module)

; These have no node for the name of the directive
((preproc_call) @keyword.directive
  (#lua-match? @keyword.directive "^#ifeq"))

((preproc_call) @keyword.directive
  (#any-of? @keyword.directive "#else" "#endif"))

; Literals
(number_literal) @number.float

(string_literal) @string

(escape_sequence) @string.escape

(boolean) @boolean

; Treat [m^2 s^-2] the same as if it was put in numbers format
(dimensions
  dimension: (identifier) @number.float)

; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "#{"
  "#}"
  "|-"
  "-|"
  "<!--("
  ")-->"
  "$$"
] @punctuation.bracket

";" @punctuation.delimiter

((identifier) @constant.builtin
  (#any-of? @constant.builtin "uniform" "non-uniform" "and" "or"))
