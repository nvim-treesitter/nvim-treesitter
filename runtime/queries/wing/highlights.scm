(identifier) @variable

(reference_identifier) @variable

((reference_identifier) @variable.builtin
  (#eq? @variable.builtin "this"))

[
  (super_call)
  (super_constructor_statement)
] @variable.builtin

(super_call
  (identifier) @function.method.call)

(member_identifier) @variable.member

; Classes
(custom_type) @type

(class_field
  name: (identifier) @variable.member)

(struct_field
  name: (identifier) @variable.member)

(struct_literal_member
  (identifier) @variable.member)

(enum_field) @constant

(class_definition
  name: (identifier) @type)

(struct_definition
  name: (identifier) @type)

(interface_definition
  name: (identifier) @type)

(enum_definition
  enum_name: (identifier) @type)

(method_definition
  name: (identifier) @function.method)

(json_literal_member
  (identifier) @property)

; Functions
(keyword_argument_key) @variable.parameter

(parameter_definition
  name: (identifier) @variable.parameter)

(call
  caller: (reference
    (nested_identifier
      property: (member_identifier) @function.method.call)))

(call
  caller: (reference
    (reference_identifier) @function.call))

; Primitives
[
  (number)
  (duration)
] @number

(string) @string

(bool) @boolean

(nil_value) @constant.builtin

[
  (builtin_type)
  "MutSet"
  "MutMap"
  "MutArray"
  "Json"
  "Set"
  "Map"
  "Array"
  "MutJson"
] @type.builtin

(json_container_type) @type.builtin

; Special
(comment) @comment @spell

[
  "-"
  "-="
  "+"
  "+="
  "*"
  "**"
  "/"
  "%"
  "<"
  "<="
  "="
  "=="
  "!"
  "!="
  ">"
  ">="
  "&&"
  "??"
  "||"
  "?"
] @operator

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

(variadic) @punctuation.special

(template_substitution
  [
    "{"
    "}"
  ] @punctuation.special)

(mutable_container_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(immutable_container_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ";"
  "."
  ","
  ":"
  "=>"
] @punctuation.delimiter

[
  "as"
  "let"
  "impl"
  "test"
  "extends"
  "lift"
  "defer"
] @keyword

(new_expression
  "new" @keyword.operator)

(initializer
  "new" @keyword.function)

"bring" @keyword.import

(import_statement
  "as" @keyword.import)

[
  "class"
  "struct"
  "interface"
  "enum"
] @keyword.type

[
  "for"
  "in"
  "while"
  "break"
  "continue"
] @keyword.repeat

(new_expression
  "in" @keyword)

[
  "if"
  "else"
] @keyword.conditional

[
  "pub"
  "protected"
  "internal"
  "extern"
  (static)
  (phase_specifier)
  (reassignable)
] @keyword.modifier

"return" @keyword.return

"await" @keyword.coroutine

[
  "try"
  "catch"
  "finally"
  "throw"
] @keyword.exception

(import_statement
  module_name: (identifier) @module)

(import_statement
  alias: (identifier) @module)

(call
  (reference
    (nested_identifier
      object: (reference) @_ref
      property: (member_identifier) @_ident))
  (argument_list
    (positional_argument
      (string) @string.regexp))
  (#eq? @_ref "regex")
  (#eq? @_ident "compile")
  (#offset! @string.regexp 0 1 0 -1))
