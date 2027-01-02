(comment) @comment @spell

[
  "."
  ":"
] @punctuation.delimiter

"*" @operator

[
  "request"
  "response"
] @keyword

(type_definition
  name: (identifier) @type)

(nested_type_definition
  name: (identifier) @type)

(type_specifier) @type

[
  "integer"
  "boolean"
  "string"
  "binary"
  "double"
] @type.builtin

(protocol_definition
  name: (identifier) @function)

(field_definition
  name: (identifier) @variable.member)

(map_specifier
  key: (identifier) @variable.member)

(integer) @number

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket
