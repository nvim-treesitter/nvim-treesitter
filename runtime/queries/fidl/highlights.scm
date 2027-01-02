[
  "compose"
  "const"
  "error"
  ; "optional" we did not specify a node for optional yet
  "reserved"
] @keyword

[
  "as"
  "using"
] @keyword.import

[
  "alias"
  "bits"
  "enum"
  "library"
  "overlay"
  "protocol"
  "struct"
  "table"
  "union"
  "service"
  "type"
] @keyword.type

[
  "ajar"
  "closed"
  "flexible"
  "open"
  "resource"
  "strict"
] @keyword.modifier

(primitives_type) @type.builtin

(builtin_complex_type) @type.builtin

(const_declaration
  (identifier) @constant)

[
  "="
  "|"
  "&"
] @operator

"->" @punctuation.delimiter

(attribute
  "@" @attribute
  (identifier) @attribute)

(string_literal) @string

(numeric_literal) @number

[
  (true)
  (false)
] @boolean

(comment) @comment @spell

[
  "("
  ")"
  "<"
  ">"
  "{"
  "}"
] @punctuation.bracket
