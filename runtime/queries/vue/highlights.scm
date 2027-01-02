; inherits: html_tags

[
  "["
  "]"
] @punctuation.bracket

[
  "{{"
  "}}"
  "@"
  ":"
  "#"
] @punctuation.special

"." @punctuation.delimiter

; `.foo` is short for `:foo.prop`
(directive_attribute
  "." @punctuation.special)

; v-on:click
(directive_attribute
  (directive_name)
  .
  ":" @punctuation.delimiter)

(dynamic_directive_inner_value) @variable

(directive_name) @tag.attribute

; Accessing a component object's field
(":"
  .
  (directive_value) @variable.member)

("."
  .
  (directive_value) @property)

; @click is like onclick for HTML
("@"
  .
  (directive_value) @function.method)

; Used in v-slot, declaring position the element should be put in
("#"
  .
  (directive_value) @variable)

(directive_attribute
  (quoted_attribute_value) @punctuation.special)

(directive_modifier) @function.method

((template_element) @_template
  (#set! @_template bo.commentstring "<!-- %s -->"))
