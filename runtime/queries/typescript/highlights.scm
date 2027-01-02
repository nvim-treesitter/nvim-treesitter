; inherits: ecma

"require" @keyword.import

(import_require_clause
  source: (string) @string.special.url)

[
  "implements"
  "asserts"
  "infer"
  "using"
] @keyword

[
  "namespace"
  "interface"
  "enum"
  "type"
  "module"
] @keyword.type

(import_statement
  [
    "type"
    "typeof"
  ] @keyword.import)

(import_specifier
  [
    "type"
    "typeof"
  ] @keyword.import)

(import_attribute
  "assert" @keyword.import)

(export_statement
  [
    "type"
    "namespace"
  ] @keyword.import)

(export_specifier
  "type" @keyword.import)

[
  "keyof"
  "satisfies"
  "is"
] @keyword.operator

(as_expression
  "as" @keyword.operator)

(mapped_type_clause
  "as" @keyword.operator)

(construct_signature
  "new" @keyword.function)

(constructor_type
  "new" @keyword.function)

[
  "abstract"
  "accessor"
  "declare"
  "private"
  "protected"
  "public"
  "readonly"
  "override"
] @keyword.modifier

(enum_declaration
  "const" @keyword.modifier)

(type_parameter
  "const" @keyword.modifier)

; enum members
(enum_body
  name: (property_identifier) @constant)

(enum_assignment
  name: (property_identifier) @constant)

; types
(type_identifier) @type

(predefined_type) @type.builtin

(import_statement
  "type"
  (import_clause
    (named_imports
      (import_specifier
        name: (identifier) @type))))

(template_literal_type) @string

(non_null_expression
  "!" @operator)

; punctuation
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

(object_type
  [
    "{|"
    "|}"
  ] @punctuation.bracket)

(type_annotation
  ":" @punctuation.delimiter)

(type_predicate_annotation
  ":" @punctuation.delimiter)

(index_signature
  ":" @punctuation.delimiter)

(omitting_type_annotation
  "-?:" @punctuation.delimiter)

(adding_type_annotation
  "+?:" @punctuation.delimiter)

(opting_type_annotation
  "?:" @punctuation.delimiter)

"?." @punctuation.delimiter

(abstract_method_signature
  "?" @punctuation.special)

(method_signature
  "?" @punctuation.special)

(method_definition
  "?" @punctuation.special)

(property_signature
  "?" @punctuation.special)

(optional_parameter
  "?" @punctuation.special)

(optional_type
  "?" @operator)

(public_field_definition
  [
    "?"
    "!"
  ] @punctuation.special)

(flow_maybe_type
  "?" @operator)

(template_type
  [
    "${"
    "}"
  ] @punctuation.special)

(conditional_type
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

; Parameters
(required_parameter
  pattern: (identifier) @variable.parameter)

(optional_parameter
  pattern: (identifier) @variable.parameter)

(required_parameter
  (rest_pattern
    (identifier) @variable.parameter))

; ({ a }) => null
(required_parameter
  (object_pattern
    (shorthand_property_identifier_pattern) @variable.parameter))

; ({ a = b }) => null
(required_parameter
  (object_pattern
    (object_assignment_pattern
      (shorthand_property_identifier_pattern) @variable.parameter)))

; ({ a: b }) => null
(required_parameter
  (object_pattern
    (pair_pattern
      value: (identifier) @variable.parameter)))

; ([ a ]) => null
(required_parameter
  (array_pattern
    (identifier) @variable.parameter))

; a => null
(arrow_function
  parameter: (identifier) @variable.parameter)

; namespaces
(internal_module
  name: [
    (identifier) @module
    (nested_identifier
      [
        (identifier)
        (property_identifier)
      ] @module)
    (nested_identifier
      (member_expression
        [
          (identifier)
          (property_identifier)
        ] @module))
  ])

(module
  name: [
    (identifier) @module
    (nested_identifier
      [
        (identifier)
        (property_identifier)
      ] @module)
    (nested_identifier
      (member_expression
        [
          (identifier)
          (property_identifier)
        ] @module))
  ])

; global declaration
(ambient_declaration
  "global" @module)

; function signatures
(function_signature
  name: (identifier) @function)

; method signatures
(method_signature
  name: (_) @function.method)

(abstract_method_signature
  name: (property_identifier) @function.method)

; property signatures
(property_signature
  name: (property_identifier) @function.method
  type: (type_annotation
    [
      (union_type
        (parenthesized_type
          (function_type)))
      (function_type)
    ]))
