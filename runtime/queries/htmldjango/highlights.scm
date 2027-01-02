; adapted from https://github.com/interdependence/tree-sitter-htmldjango
[
  (unpaired_comment)
  (paired_comment)
] @comment @spell

[
  "{{"
  "}}"
  "{%"
  "%}"
  (end_paired_statement)
] @punctuation.special

(tag_name) @keyword

((tag_name) @keyword.import
  (#any-of? @keyword.import "extends" "include" "load"))

((tag_name) @keyword.conditional
  (#any-of? @keyword.conditional "if" "elif" "else" "endif"))

((tag_name) @keyword.repeat
  (#any-of? @keyword.repeat "for" "empty" "endfor"))

(variable_name) @variable

(unpaired_statement
  (tag_name)
  (variable
    (variable_name) @variable.parameter)
  .
  "="
  .
  (_))

(filter_name) @function.call

(filter_argument) @variable

(keyword) @keyword

((unpaired_statement
  (tag_name) @_tag
  (keyword) @keyword.import)
  (#any-of? @_tag "include" "load"))

[
  "|"
  "="
  (operator)
] @operator

(keyword_operator) @keyword.operator

; for x in xs
((tag_name) @_tag
  .
  (variable)
  .
  (keyword_operator) @keyword.repeat
  (#eq? @_tag "for"))

; for x, y in xs
(","
  .
  (variable)
  .
  (keyword_operator) @keyword.repeat)

(string) @string

(filter
  [
    "'"
    "\""
  ]
  .
  (filter_argument) @string)

(number) @number

((filter
  (filter_argument) @number)
  (#lua-match? @number "^%d+$"))

(boolean) @boolean

((filter
  (filter_argument) @boolean)
  (#any-of? @boolean "True" "False"))

[
  ":"
  ","
] @punctuation.delimiter
