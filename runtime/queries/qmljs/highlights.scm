; inherits: ecma

"pragma" @keyword.directive

; Annotations
(ui_annotation
  "@" @attribute
  type_name: [
    (identifier) @attribute
    (nested_identifier
      (identifier) @attribute)
  ])

; type
(ui_property
  type: (type_identifier) @type)

; Properties
(ui_object_definition_binding
  name: [
    (identifier) @variable.member
    (nested_identifier
      (identifier) @variable.member)
  ])

(ui_binding
  name: [
    (identifier) @variable.member
    (nested_identifier
      (identifier) @variable.member)
  ])

; locals query appears not working unless id: <ref> isn't a parameter.
(ui_binding
  name: (identifier) @property
  (#eq? @property "id")
  value: (expression_statement
    (identifier) @variable))

(ui_property
  name: (identifier) @variable.member)

(ui_required
  name: (identifier) @variable.member)

(ui_object_initializer
  (function_declaration
    name: (identifier) @function.method))

(ui_list_property_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

; Signals
(ui_signal
  name: (identifier) @function)

(ui_signal_parameter
  (identifier) @variable.parameter)

; ui_object_definition
(ui_object_definition
  type_name: (identifier) @type)

(ui_object_definition
  type_name: (nested_identifier) @type)

; Enums
(enum_body
  name: (identifier) @constant)

(enum_assignment
  name: (identifier) @constant)

; grouped properties with several levels (`a.b.c: 1`)
(nested_identifier
  (nested_identifier
    (identifier) @variable.member))

; namespace
(ui_object_definition
  type_name: (nested_identifier
    .
    (identifier) @module))

[
  (ui_object_definition
    type_name: (nested_identifier
      (nested_identifier
        (identifier) @module)))
  (ui_object_definition_binding
    type_name: (nested_identifier
      (nested_identifier
        (identifier) @module)))
  (ui_annotation
    type_name: (nested_identifier
      (nested_identifier
        (identifier) @module)))
]

(ui_import
  source: [
    (identifier) @module
    (nested_identifier
      (identifier) @module)
  ])

(ui_import
  alias: (identifier) @module)

((nested_identifier
  (nested_identifier
    (identifier) @module))
  (#has-ancestor? @module ui_import nested_type_identifier))

; Tokens
;-------
[
  "abstract"
  "private"
  "protected"
  "public"
  "readonly"
  "required"
  "override"
  "virtual"
  "declare"
] @keyword.modifier

(ui_property_modifier
  "default" @keyword.modifier)

; from typescript
(type_identifier) @type

(predefined_type) @type.builtin

(type_arguments
  "<" @punctuation.bracket
  ">" @punctuation.bracket)

; Parameters
(required_parameter
  pattern: (identifier) @variable.parameter)

(optional_parameter
  pattern: (identifier) @variable.parameter)

; Keywords
[
  "on"
  "property"
  "signal"
  "implements"
] @keyword

[
  "interface"
  "type"
  "enum"
  "namespace"
  "component"
] @keyword.type

"keyof" @keyword.operator
