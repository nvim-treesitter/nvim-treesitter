(header_delimiter) @markup.heading

(name) @markup.heading @spell

(divider) @punctuation.delimiter

(attribute_name) @attribute

((attribute
  name: (attribute_name) @_name
  parameter: (parameter) @label)
  (#eq? @_name ":language"))

((attribute
  name: (attribute_name) @_name
  parameter: (parameter) @constant.builtin)
  (#eq? @_name ":platform"))

(attribute
  [
    "("
    ")"
  ] @punctuation.bracket)

(preamble) @comment @spell
