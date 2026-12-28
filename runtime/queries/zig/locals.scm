; Definitions
(function_declaration
  name: (identifier) @local.definition.function)

(parameter
  name: (identifier) @local.definition.parameter)

(variable_declaration
  name: (identifier) @local.definition.var)

(variable_declaration
  name: (identifier) @local.definition.type
  value: (enum_declaration))

(enum_declaration
  (function_declaration
    name: (identifier) @local.definition.method))

(variable_declaration
  name: (identifier) @local.definition.type
  value: (struct_declaration))

(struct_declaration
  (function_declaration
    name: (identifier) @local.definition.method))

(container_field
  name: (identifier) @local.definition.field)

(variable_declaration
  name: (identifier) @local.definition.type
  value: (union_declaration))

(union_declaration
  (function_declaration
    name: (identifier) @local.definition.method))

(payload
  (identifier) @local.definition.var)

(block_label
  (identifier) @local.definition)

; References
(identifier) @local.reference

(variable_declaration
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(container_field
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(parameter
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(pointer_type
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(nullable_type
  (identifier) @local.reference
  (#set! reference.kind "type"))

(struct_initializer
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(array_type
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(slice_type
  type: (identifier) @local.reference
  (#set! reference.kind "type"))

(field_expression
  member: (identifier) @local.reference
  (#set! reference.kind "field"))

(call_expression
  function: (field_expression
    member: (identifier) @local.reference
    (#set! reference.kind "function")))

(break_label
  (identifier) @local.reference)

[
  (for_statement)
  (if_statement)
  (while_statement)
  (function_declaration)
  (block)
  (source_file)
  (enum_declaration)
  (struct_declaration)
] @local.scope
