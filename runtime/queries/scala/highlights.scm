; CREDITS @stumash (stuart.mashaal@gmail.com)
(class_definition
  name: (identifier) @type)

(enum_definition
  name: (identifier) @type)

(object_definition
  name: (identifier) @type)

(trait_definition
  name: (identifier) @type)

; variables
(class_parameter
  name: (identifier) @variable.parameter)

(self_type
  (identifier) @variable.parameter)

; types
(type_definition
  name: (type_identifier) @type.definition)

(type_identifier) @type

; val/var definitions/declarations
(val_definition
  pattern: (identifier) @variable)

(var_definition
  pattern: (identifier) @variable)

(val_declaration
  name: (identifier) @variable)

(var_declaration
  name: (identifier) @variable)

(template_body
  [
    (val_definition
      pattern: (identifier) @variable.member)
    (var_definition
      pattern: (identifier) @variable.member)
    (val_declaration
      name: (identifier) @variable.member)
    (var_declaration
      name: (identifier) @variable.member)
  ])

; function definitions
(function_declaration
  name: (identifier) @function)

(function_definition
  name: (identifier) @function)

; method definitions
[
  (template_body
    [
      (function_declaration
        name: (identifier) @function.method)
      (function_definition
        name: (identifier) @function.method)
    ])
  (enum_body
    [
      (function_declaration
        name: (identifier) @function.method)
      (function_definition
        name: (identifier) @function.method)
    ])
  (with_template_body
    [
      (function_declaration
        name: (identifier) @function.method)
      (function_definition
        name: (identifier) @function.method)
    ])
  (extension_definition
    (function_definition
      name: (identifier) @function.method))
]

; imports/exports
(import_declaration
  path: (identifier) @module)

(stable_identifier
  (identifier) @module)

((import_declaration
  path: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((stable_identifier
  (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

(export_declaration
  path: (identifier) @module)

(stable_identifier
  (identifier) @module)

((export_declaration
  path: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((stable_identifier
  (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((namespace_selectors
  (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

; method invocation
(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (operator_identifier) @function.call)

(generic_function
  function: (identifier) @function.call)

(interpolated_string_expression
  interpolator: (identifier) @function.call)

(parameter
  name: (identifier) @variable.parameter)

(binding
  name: (identifier) @variable.parameter)

(lambda_expression
  parameters: (identifier) @variable.parameter)

; expressions
(field_expression
  field: (identifier) @variable.member)

(call_expression
  function: (field_expression
    field: (identifier) @function.method.call))

(generic_function
  function: (field_expression
    field: (identifier) @function.method.call))

(field_expression
  value: (identifier) @type
  (#lua-match? @type "^[A-Z]"))

(infix_expression
  operator: (identifier) @operator)

(infix_expression
  operator: (operator_identifier) @operator)

(infix_type
  operator: (operator_identifier) @operator)

(infix_type
  operator: (operator_identifier) @operator)

; literals
(boolean_literal) @boolean

(integer_literal) @number

(floating_point_literal) @number.float

[
  (string)
  (interpolated_string_expression)
] @string

(character_literal) @character

(interpolation
  "$" @punctuation.special)

; keywords
(opaque_modifier) @keyword.modifier

(infix_modifier) @keyword.modifier

(transparent_modifier) @keyword.modifier

(open_modifier) @keyword.modifier

[
  "case"
  "extends"
  "derives"
  "uses"
  "forSome"
  "macro"
  "val"
  "var"
  "with"
  "given"
] @keyword

(end_marker) @keyword

[
  "enum"
  "class"
  "trait"
  "type"
  "object"
] @keyword.type

(extension_definition
  "extension" @keyword.type)

[
  "abstract"
  "final"
  "implicit"
  "lazy"
  "sealed"
  "private"
  "protected"
  "override"
  "using"
] @keyword.modifier

(class_definition
  "case" @keyword.modifier)

(object_definition
  "case" @keyword.modifier)

[
  (inline_modifier)
  (erased_modifier)
  (consume_modifier)
  (update_modifier)
  (into_modifier)
  (tracked_modifier)
] @keyword.modifier

[
  "${"
  "$["
] @punctuation.special

(null_literal) @constant.builtin

(wildcard
  "_") @character.special

(namespace_wildcard
  [
    "*"
    "_"
  ] @character.special)

; special keywords
"new" @keyword.operator

[
  "else"
  "if"
  "match"
  "then"
] @keyword.conditional

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

(interpolation
  (block
    [
      "{"
      "}"
    ] @punctuation.special))

; variadic parameters and arguments
[
  (repeated_parameter_type
    "*" @punctuation.special)
  (vararg
    "*" @punctuation.special)
  (repeat_pattern
    "*" @punctuation.special)
]

[
  "."
  ","
  ":"
  "->"
  "?->"
  "=>"
  "?=>"
] @punctuation.delimiter

[
  "do"
  "for"
  "while"
] @keyword.repeat

"def" @keyword.function

[
  "="
  "!"
  "<-"
  "←"
  "@"
] @operator

(annotation) @attribute

(annotation
  arguments: (arguments
    (assignment_expression
      left: (identifier) @property)))

(annotation
  "@" @attribute
  name: [
    (type_identifier) @attribute
    (generic_type
      type: (type_identifier) @attribute)
    (stable_type_identifier
      (type_identifier) @attribute)
  ])

; Capture checking
(capturing_type
  "^" @operator)

(capture_ref
  "cap" @variable.builtin)

(capture_ref
  [
    "only"
    "except"
    "rd"
  ] @keyword.modifier)

[
  "import"
  "export"
  "package"
] @keyword.import

(as_renamed_identifier
  "as" @keyword.import)

(namespace_wildcard
  "given" @keyword.import)

(namespace_selectors
  "given" @keyword.import)

[
  "try"
  "catch"
  "throw"
  "finally"
] @keyword.exception

[
  "return"
  "yield"
] @keyword.return

[
  (comment)
  (block_comment)
] @comment @spell

((block_comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

; `case` is a conditional keyword in `match` and `catch`, but not in `case class` and `enum`
(case_clause
  "case" @keyword.conditional)

(operator_identifier) @operator

((identifier) @type
  (#lua-match? @type "^[A-Z]"))

(simple_enum_case
  name: (identifier) @constant)

(full_enum_case
  name: (identifier) @constant)

((call_expression
  function: [
    (identifier) @constructor
    (field_expression
      field: (identifier) @constructor)
    (generic_function
      function: [
        (identifier) @constructor
        (field_expression
          field: (identifier) @constructor)
      ])
  ])
  (#lua-match? @constructor "^[A-Z]"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "this" "super"))

; Scala CLI using directives
(using_directive
  "using" @keyword.directive)

(using_directive_key) @property

(using_directive_value) @string

; XML literals
(xml_name) @tag

(xml_attribute
  key: (xml_name) @tag.attribute)

(xml_string) @string

(xml_text) @spell

(xml_comment) @comment @spell

(xml_cdata) @string

(xml_processing_instruction) @keyword.directive

(xml_element
  [
    "<"
    ">"
    "</"
    "/>"
  ] @tag.delimiter)
