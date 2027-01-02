; Variables
(identifier) @variable

(self) @variable.builtin

; Preproc
[
  "%builtins"
  "%lang"
] @keyword.directive

; Includes
(import_statement
  [
    "from"
    "import"
  ] @keyword.import
  module_name: (dotted_name
    (identifier) @module .))

[
  "as"
  "use"
] @keyword.import

; Namespaces
(namespace_definition
  (identifier) @module)

(mod_item
  name: (identifier) @module)

(use_list
  (self) @module)

(scoped_use_list
  (self) @module)

(scoped_identifier
  path: (identifier) @module)

(scoped_identifier
  (scoped_identifier
    name: (identifier) @module))

(scoped_type_identifier
  path: (identifier) @module)

((scoped_identifier
  path: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((scoped_identifier
  name: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((scoped_identifier
  name: (identifier) @constant)
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

((scoped_identifier
  path: (identifier) @type
  name: (identifier) @constant)
  (#lua-match? @type "^[A-Z]")
  (#lua-match? @constant "^[A-Z]"))

((scoped_type_identifier
  path: (identifier) @type
  name: (type_identifier) @constant)
  (#lua-match? @type "^[A-Z]")
  (#lua-match? @constant "^[A-Z]"))

(scoped_use_list
  path: (identifier) @module)

(scoped_use_list
  path: (scoped_identifier
    (identifier) @module))

(use_list
  (scoped_identifier
    (identifier) @module
    .
    (_)))

(use_list
  (identifier) @type
  (#lua-match? @type "^[A-Z]"))

(use_as_clause
  alias: (identifier) @type
  (#lua-match? @type "^[A-Z]"))

; Keywords
[
  ; 0.x
  "let"
  "const"
  "local"
  "tempvar"
  "dw"
  "alloc_locals"
  "with_attr"
  "with"
  "nondet"
  ; 1.0
  "implicits"
  "of"
] @keyword

[
  "struct"
  "enum"
  "namespace"
  "type"
  "trait"
  "using"
  "impl"
  "mod"
] @keyword.type

(abstract_type
  "impl" @keyword)

(mod_item
  "mod" @keyword.import
  !body)

[
  "func"
  "fn"
  "end"
] @keyword.function

[
  "return"
  (inst_ret)
] @keyword.return

[
  "cast"
  "new"
  "and"
] @keyword.operator

[
  "extern"
  "ref"
  "mut"
  "rel"
  "abs"
] @keyword.modifier

[
  "if"
  "else"
  "match"
] @keyword.conditional

"loop" @keyword.repeat

"nopanic" @keyword.exception

[
  "assert"
  "static_assert"
] @keyword.debug

; Fields
(member_expression
  "."
  (identifier) @variable.member)

(call_expression
  (assignment_expression
    left: (identifier) @variable.member))

(tuple_expression
  (assignment_expression
    left: (identifier) @variable.member))

(field_identifier) @variable.member

(shorthand_field_initializer
  (identifier) @variable.member)

; Parameters
(implicit_arguments
  (typed_identifier
    (identifier) @variable.parameter))

(arguments
  (typed_identifier
    (identifier) @variable.parameter))

(call_expression
  (tuple_expression
    (assignment_expression
      left: (identifier) @variable.parameter)))

(return_type
  (tuple_type
    (named_type
      .
      (identifier) @variable.parameter)))

(parameter
  (identifier) @variable.parameter)

; Builtins
(builtin_directive
  (identifier) @constant.builtin)

(lang_directive
  (identifier) @constant.builtin)

[
  "ap"
  "fp"
] @variable.builtin

; Functions
(function_definition
  "func"
  (identifier) @function)

(function_definition
  "fn"
  (identifier) @function)

(function_signature
  "fn"
  (identifier) @function)

(extern_function_statement
  (identifier) @function)

(impl_item
  (block
    (function_definition
      (identifier) @function.method)))

(trait_item
  (declaration_list
    [
      (function_definition
        (identifier) @function.method)
      (function_signature
        (identifier) @function.method)
    ]))

(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (scoped_identifier
    (identifier) @function.call .))

(call_expression
  function: (field_expression
    field: (field_identifier) @function.method.call))

[
  "jmp"
  "call"
] @function.builtin

; Types
(struct_definition
  .
  (identifier) @type
  (typed_identifier
    (identifier) @variable.member)?)

(named_type
  (identifier) @type .)

[
  (builtin_type)
  (primitive_type)
] @type.builtin

((identifier) @type
  (#lua-match? @type "^[A-Z][a-zA-Z0-9_]*$"))

(type_identifier) @type

; Constants
((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

(enum_variant
  name: (identifier) @constant)

(call_expression
  function: (scoped_identifier
    "::"
    name: (identifier) @constant)
  (#lua-match? @constant "^[A-Z]"))

((match_arm
  pattern: (match_pattern
    (identifier) @constant))
  (#lua-match? @constant "^[A-Z]"))

((match_arm
  pattern: (match_pattern
    (scoped_identifier
      name: (identifier) @constant)))
  (#lua-match? @constant "^[A-Z]"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Some" "None" "Ok" "Err"))

; Constructors
((call_expression
  .
  (identifier) @constructor)
  (#lua-match? @constructor "^%u"))

(unary_expression
  "new"
  (call_expression
    .
    (identifier) @type))

; Attributes
(attribute_item
  (identifier) @attribute)

(attribute_item
  (scoped_identifier
    (identifier) @attribute .))

; Labels
(label
  .
  (identifier) @label)

(inst_jmp_to_label
  "jmp"
  .
  (identifier) @label)

(inst_jnz_to_label
  "jmp"
  .
  (identifier) @label)

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "**"
  "=="
  "!="
  "&"
  "="
  "++"
  "+="
  "@"
  "!"
  "~"
  ".."
  "&&"
  "||"
  "^"
  "<"
  "<="
  ">"
  ">="
  "<<"
  ">>"
  "%"
  "-="
  "*="
  "/="
  "%="
  "&="
  "|="
  "^="
  "<<="
  ">>="
  "?"
] @operator

(decorator
  "@" @attribute
  (identifier) @attribute)

; Literals
(number) @number

(boolean) @boolean

[
  (string)
  (short_string)
] @string

; Punctuation
(base_field_initializer
  ".." @punctuation.special)

(attribute_item
  "#" @punctuation.special)

[
  "%{"
  "%}"
] @punctuation.special

[
  "."
  ","
  ":"
  ";"
  "::"
  "->"
  "=>"
] @punctuation.delimiter

[
  "{"
  "}"
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

; Comment
(comment) @comment @spell
