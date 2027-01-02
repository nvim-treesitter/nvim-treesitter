(type_identifier) @type

(identifier) @variable

(field_identifier) @variable.member

(escape_sequence) @string.escape

(primitive_type) @type.builtin

(boolean_literal) @boolean

(integer_literal) @number

(float_literal) @number.float

(char_literal) @character

; -------
; Paths
; -------
(use_wildcard
  [
    (identifier) @module
    (scoped_identifier
      name: (identifier) @module)
  ])

(mod_item
  name: (identifier) @module)

(scoped_use_list
  path: [
    (identifier) @module
    (scoped_identifier
      name: (identifier) @module)
  ])

; ---
; Remaining Paths
; ---
(scoped_identifier
  path: [
    (identifier) @module
    (scoped_identifier
      name: (identifier) @module)
  ])

(scoped_type_identifier
  path: [
    (identifier) @module
    (scoped_identifier
      name: (identifier) @module)
  ])

[
  "*"
  "'"
  "<="
  "="
  "=="
  "!"
  "!="
  "%"
  "%="
  "&"
  "&="
  "&&"
  "|"
  "|="
  "||"
  "^"
  "^="
  "*="
  "-"
  "-="
  "+"
  "+="
  "/"
  "/="
  ">"
  "<"
  ">="
  ">>"
  "<<"
  ">>="
  "<<="
  "@"
  ".."
  "..="
  "?"
] @operator

(use_wildcard
  "*" @character.special)

(remaining_field_pattern
  ".." @character.special)

[
  (string_literal)
  (raw_string_literal)
] @string

[
  (line_comment)
  (block_comment)
] @comment @spell

; ---
; Extraneous
; ---
(self) @variable.builtin

(storage
  "storage" @variable.builtin)

(field_initializer
  (field_identifier) @variable.member)

(shorthand_field_initializer
  (identifier) @variable.member)

(shorthand_field_identifier) @variable.member

(loop_label
  "'" @label
  (identifier) @label)

; ---
; Punctuation
; ---
[
  "::"
  ":"
  "."
  ";"
  ","
  "->"
  "=>"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "#"
  "..."
] @punctuation.special

(base_field_initializer
  ".." @punctuation.special)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(closure_parameters
  "|" @punctuation.bracket)

(let_declaration
  pattern: [
    (identifier) @variable
    (tuple_pattern
      (identifier) @variable)
  ])

; It needs to be anonymous to not conflict with `call_expression` further below.
(_
  value: (field_expression
    value: (identifier)? @variable
    field: (field_identifier) @variable.member))

(parameter
  pattern: (identifier) @variable.parameter)

(parameter
  pattern: (ref_pattern
    [
      (mut_pattern
        (identifier) @variable.parameter)
      (identifier) @variable.parameter
    ]))

(closure_parameters
  (identifier) @variable.parameter)

[
  "as"
  "where"
  "for"
  "let"
  "contract"
  "script"
  "predicate"
  "library"
  "const"
] @keyword

(for_expression
  "for" @keyword.repeat)

"in" @keyword.repeat

[
  "match"
  "if"
  "else"
] @keyword.conditional

[
  "while"
  "break"
  "continue"
] @keyword.repeat

[
  "return"
  "yield"
] @keyword.return

[
  "use"
  "mod"
] @keyword.import

(use_as_clause
  "as" @keyword.import)

(type_cast_expression
  "as" @keyword.operator)

[
  "struct"
  "enum"
  "configurable"
  "type"
  "trait"
  "impl"
  "abi"
] @keyword.type

(storage_item
  "storage" @keyword.type)

(abstract_type
  "impl" @keyword)

(abi_instance_expression
  "abi" @keyword.operator)

"fn" @keyword.function

[
  (mutable_specifier)
  "ref"
  "deref"
  "move"
  "pub"
] @keyword.modifier

; -------
; Guess Other Types
; -------
; PascalCase identifiers are assumed to be structs, unless a pattern below matches.
((identifier) @type
  (#lua-match? @type "^[A-Z]"))

((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(enum_variant
  (identifier) @constant)

; ---
; Assume that types in match arms are enums and not
; tuple structs. Same for `if let` expressions.
; ---
(match_pattern
  (scoped_identifier
    name: (identifier) @constructor))

(tuple_struct_pattern
  type: [
    (identifier) @constructor
    (scoped_identifier
      name: (identifier) @constructor)
  ])

(struct_pattern
  type: [
    (type_identifier) @constructor
    (scoped_type_identifier
      name: (type_identifier) @constructor)
  ])

; -------
; Functions
; -------
(call_expression
  function: [
    (identifier) @function.call
    (scoped_identifier
      name: (identifier) @function.call)
    (field_expression
      field: (field_identifier) @function.method.call)
  ])

(generic_function
  function: [
    (identifier) @function.call
    (scoped_identifier
      name: (identifier) @function.call)
    (field_expression
      field: (field_identifier) @function.method.call)
  ])

; ---
; PascalCase identifiers in call_expressions (e.g. `Ok()`)
; are assumed to be enum constructors.
; ---
(call_expression
  function: [
    ((identifier) @constant
      (#lua-match? @constant "^[A-Z]"))
    (scoped_identifier
      name: ((identifier) @constant
        (#lua-match? @constant "^[A-Z]")))
  ])

(function_item
  name: (identifier) @function)

(function_signature_item
  name: (identifier) @function)

(impl_item
  (declaration_list
    (function_item
      name: (identifier) @function.method)))

(trait_item
  (declaration_list
    [
      (function_item
        name: (identifier) @function.method)
      (function_signature_item
        name: (identifier) @function.method)
    ]))

(abi_item
  (declaration_list
    [
      (function_item
        name: (identifier) @function.method)
      (function_signature_item
        name: (identifier) @function.method)
    ]))
