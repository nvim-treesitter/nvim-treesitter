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
    (identifier) @property
    (nested_identifier
      (identifier) @property)
  ])

(ui_binding
  name: [
    (identifier) @property
    (nested_identifier
      (identifier) @property)
  ])

; locals query appears not working unless id: <ref> isn't a parameter.
(ui_binding
  name: (identifier) @property
  (#eq? @property "id")
  value: (expression_statement
    (identifier) @variable))

(ui_property
  name: (identifier) @property)

(ui_required
  name: (identifier) @property)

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

; namespace
(ui_object_definition
  type_name: (nested_identifier
    .
    (identifier) @module))

(ui_import
  source: [
    (identifier) @module
    (nested_identifier
      (identifier) @module)
  ])

(ui_import
  alias: (identifier) @module)

(nested_identifier
  (nested_identifier
    (identifier) @module))

; Tokens
;-------
[
  "abstract"
  "private"
  "protected"
  "public"
  "default"
  "readonly"
  "required"
  "override"
  "virtual"
] @keyword.modifier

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
  "declare"
  "implements"
] @keyword

[
  "interface"
  "type"
  "enum"
  "namespace"
] @keyword.type

"keyof" @keyword.operator
