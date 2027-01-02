(tag_name) @attribute @nospell

(tag
  (tag_name) @_tag
  (#eq? @_tag "@param")
  (variable_name) @variable.parameter)

(tag
  (tag_name) @_tag
  (#eq? @_tag "@property")
  (variable_name) @variable.member)

(tag
  (tag_name) @_tag
  (#eq? @_tag "@var")
  (variable_name) @variable)

(tag
  (tag_name) @_tag
  (#eq? @_tag "@method")
  (name) @function.method)

(parameter
  (variable_name) @variable.parameter)

[
  (named_type)
  (optional_type)
] @type

(primitive_type) @type.builtin

(array_type
  "array" @type.builtin)

(union_type) @nospell

(variable_name) @nospell

(tag
  (description
    (text) @spell))

(tag
  (email_address) @string.special.url)

[
  "?"
  "|"
  "&"
] @operator

(array_element
  "?" @punctuation.special)

(variable_name
  "$" @punctuation.special)

(tag
  (tag_name) @_tag_name
  [
    "<"
    ">"
  ] @punctuation.bracket
  (#eq? @_tag_name "@author"))

(text) @spell
