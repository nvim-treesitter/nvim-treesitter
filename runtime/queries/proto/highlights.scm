(full_ident
  (identifier) @variable)

(full_ident
  (identifier)
  (identifier) @variable.member)

; only the name of an enum member is possible here
(constant
  (full_ident
    (identifier) @constant .))

(package
  (full_ident
    (identifier) @module))

(field
  (identifier) @variable.member)

(field_option
  (identifier) @property)

(enum_value_option
  (identifier) @property)

(block_lit
  (identifier) @property)

[
  "extensions"
  "option"
  "reserved"
  "syntax"
  "edition"
  "to"
  "max"
] @keyword

[
  "enum"
  "extend"
  "group"
  "service"
  "message"
  "oneof"
] @keyword.type

"rpc" @keyword.function

"returns" @keyword.return

[
  "export"
  "local"
  "optional"
  "repeated"
  "required"
  "stream"
] @keyword.modifier

[
  "package"
  "import"
  "public"
  "weak"
] @keyword.import

[
  (key_type)
  (type)
  "map"
] @type.builtin

[
  (message_name)
  (enum_name)
  (service_name)
  (message_or_enum_type)
] @type

(rpc_name) @function.method

(enum_field
  (identifier) @constant)

(string) @string

(reserved_identifier) @string

(syntax
  version: (string) @string.special)

(edition
  year: (string) @string.special)

(escape_sequence) @string.escape

(int_lit) @number

(float_lit) @number.float

[
  (true)
  (false)
] @boolean

(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
] @punctuation.bracket

[
  ";"
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "="
  "-"
  "+"
] @operator
