; inherits: soql

; Apex + SOQL
[
  "["
  "]"
  "{"
  "}"
  "("
  ")"
] @punctuation.bracket

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

; lower priority to prefer the captures from soql
((identifier) @variable
  (#set! priority 99))

(type_identifier) @type

; Methods
(method_declaration
  name: (identifier) @function.method)

(method_invocation
  name: (identifier) @function.method.call)

; Annotations
(annotation
  "@" @attribute
  name: (identifier) @attribute)

(annotation_key_value
  key: (identifier) @property)

; Types
(interface_declaration
  name: (identifier) @type)

(class_declaration
  name: (identifier) @type)

(class_declaration
  (superclass) @type)

(enum_declaration
  name: (identifier) @type)

(enum_constant
  name: (identifier) @constant)

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

((field_access
  object: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((scoped_identifier
  scope: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((method_invocation
  object: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

(formal_parameters
  (formal_parameter
    name: (identifier) @variable.parameter))

(constructor_declaration
  name: (identifier) @constructor)

(assignment_operator) @operator

(update_operator) @operator

(trigger_declaration
  name: (identifier) @type
  object: (identifier) @type
  (trigger_event) @keyword
  (","
    (trigger_event) @keyword)*)

[
  "="
  "!="
  "<="
  ">="
] @operator

(binary_expression
  operator: [
    ">"
    "<"
    "=="
    "==="
    "!=="
    "&&"
    "||"
    "+"
    "-"
    "*"
    "/"
    "&"
    "|"
    "^"
    "%"
    "<<"
    ">>"
    ">>>"
  ] @operator)

(unary_expression
  operator: [
    "+"
    "-"
    "!"
    "~"
  ] @operator)

"=>" @punctuation.delimiter

[
  (boolean_type)
  (void_type)
] @type.builtin

; Fields
(field_declaration
  declarator: (variable_declarator
    name: (identifier) @variable.member))

(field_access
  field: (identifier) @variable.member)

(field_declaration
  (modifiers
    (modifier
      [
        (final)
        (static)
      ])
    (modifier
      [
        (final)
        (static)
      ]))
  (variable_declarator
    name: (identifier) @constant))

((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$")) ; SCREAM SNAKE CASE

; `new Account(Name = 'x')`
(object_creation_expression
  arguments: (argument_list
    (assignment_expression
      left: (identifier) @variable.member)))

; SOQL functions are usually upper case
[
  (function_expression
    function_name: (identifier) @function.call)
  (geo_location_type
    function_name: (identifier) @function.call)
]

[
  (this)
  (super)
] @variable.builtin

; Literals
[
  (int)
  (currency_literal)
] @number

(decimal) @number.float

(string_literal) @string

[
  (line_comment)
  (block_comment)
] @comment @spell

(null_literal) @constant.builtin

; ;; Keywords
[
  "abstract"
  "final"
  "private"
  "protected"
  "public"
  "static"
  (global)
  (inherited_sharing)
  (override)
  (testMethod)
  (transient)
  (virtual)
  (webservice)
  (with_sharing)
  (without_sharing)
] @keyword.modifier

[
  "if"
  "else"
  "switch"
  "when"
] @keyword.conditional

[
  "for"
  "while"
  "do"
  "break"
  "continue"
] @keyword.repeat

"return" @keyword.return

[
  "throw"
  "finally"
  "try"
  "catch"
] @keyword.exception

[
  "instanceof"
  "new"
] @keyword.operator

[
  (abstract)
  (all_rows_clause)
  (dml_type)
  "extends"
  (final)
  "get"
  "implements"
  "on"
  (private)
  (protected)
  (public)
  "set"
  (static)
  "trigger"
] @keyword

[
  "interface"
  "class"
  "enum"
] @keyword.type

"System.runAs" @function.builtin
