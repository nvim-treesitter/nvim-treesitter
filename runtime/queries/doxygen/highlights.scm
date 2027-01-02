((tag_name) @keyword
  (#set! priority 105))

[
  "@code"
  "@endcode"
  "\\a"
  "\\c"
] @keyword

(identifier) @variable

((tag
  (tag_name) @_param
  (identifier) @variable.parameter)
  (#any-of? @_param "@param" "\\param"))

(function
  (identifier) @function)

(function_link) @function

(emphasis) @markup.italic

(code_block_language) @label

[
  "in"
  "out"
  "inout"
] @keyword.modifier

"~" @punctuation.special

[
  "<a"
  "</a>"
] @tag

">" @tag.delimiter

[
  "."
  ","
  "::"
  (code_block_start)
  (code_block_end)
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket
