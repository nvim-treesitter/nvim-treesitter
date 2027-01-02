; inherits: html_tags

(identifier) @variable

(style_unit) @variable

[
  (pipe_operator)
  (conditional_operator)
] @operator

(string) @string

[
  (number)
  (unit)
] @number

(pipe_call
  name: (identifier) @function.call)

(structural_directive
  "*" @punctuation.special
  (identifier) @tag.attribute)

(attribute
  (attribute_name) @variable
  (#lua-match? @variable "#.*"))

(binding_name
  (identifier) @keyword)

(class_binding
  (identifier) @tag.attribute)

(class_binding
  (class_name) @type)

(event_binding
  (binding_name
    (identifier) @keyword))

(event_binding
  "\"" @punctuation.delimiter)

(property_binding
  [
    "\""
    "\"\""
  ] @punctuation.delimiter)

(structural_assignment
  operator: (identifier) @keyword)

((structural_assignment
  operator: (identifier) @keyword.repeat)
  (#eq? @keyword.repeat "of"))

(member_expression
  property: (identifier) @variable.member)

(call_expression
  function: (identifier) @function.call)

(member_expression
  call: (call_expression
    function: (identifier) @function.method.call))

(call_expression
  function: ((identifier) @function.builtin
    (#eq? @function.builtin "$any")))

(pair
  key: (identifier) @property)

[
  (control_keyword)
  (special_keyword)
] @keyword

; `of` and `track`
(for_declaration
  (special_keyword) @keyword.repeat)

((special_keyword) @keyword.conditional
  (#eq? @keyword.conditional "else"))

((control_keyword) @keyword.repeat
  (#any-of? @keyword.repeat "for" "empty"))

((control_keyword) @keyword.conditional
  (#any-of? @keyword.conditional "if" "else" "switch" "case" "default"))

((control_keyword) @keyword.coroutine
  (#any-of? @keyword.coroutine "defer" "placeholder" "loading"))

((control_keyword) @keyword.exception
  (#eq? @keyword.exception "error"))

((identifier) @boolean
  (#any-of? @boolean "true" "false"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "this" "$event"))

((identifier) @constant.builtin
  (#eq? @constant.builtin "null"))

(ternary_operator) @keyword.conditional.ternary

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(two_way_binding
  [
    "[("
    ")]"
  ] @punctuation.bracket)

[
  "@"
  "{{"
  "}}"
] @punctuation.special

(template_substitution
  [
    "${"
    "}"
  ] @punctuation.special)

(template_chars) @string

[
  ";"
  "."
  ","
  "?."
  "!."
] @punctuation.delimiter

(nullish_coalescing_expression
  (coalescing_operator) @operator)

(concatenation_expression
  "+" @operator)

[
  (icu_clause)
  (icu_category)
] @keyword.conditional

(binary_expression
  [
    "-"
    "&&"
    "+"
    "<"
    "<="
    "="
    "=="
    "==="
    "!="
    "!=="
    ">"
    ">="
    "*"
    "/"
    "||"
    "%"
  ] @operator)

(arrow_function
  "=>" @punctuation.delimiter)

(object
  (spread
    "..." @punctuation.special))

(array
  (spread
    "..." @punctuation.special))

(arguments
  (spread
    "..." @punctuation.special))
