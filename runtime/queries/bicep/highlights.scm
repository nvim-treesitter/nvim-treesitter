; Includes
[
  "import"
  "provider"
  "with"
  "as"
  "from"
  "module"
  "using"
] @keyword.import

; Namespaces
(module_declaration
  (identifier) @module)

; Builtins
(primitive_type) @type.builtin

((member_expression
  object: (identifier) @module.builtin)
  (#eq? @module.builtin "sys"))

; Members
(property_identifier) @variable.member

; Functions
(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (member_expression
    property: (property_identifier) @function.method.call))

(call_expression
  function: (member_expression
    object: (identifier) @_namespace
    property: (property_identifier) @function.call)
  (#any-of? @_namespace "az" "sys"))

(user_defined_function
  name: (identifier) @function)

; Properties
(object_property
  (identifier) @property
  ":" @punctuation.delimiter
  (_))

(object_property
  (compatible_identifier) @property
  ":" @punctuation.delimiter
  (_))

; Attributes
(decorator
  "@" @attribute)

(decorator
  (call_expression
    (identifier) @attribute))

(decorator
  (call_expression
    (member_expression
      object: (identifier) @attribute
      property: (property_identifier) @attribute)))

; Types
(type_declaration
  (identifier) @type)

(type_declaration
  (identifier)
  "="
  (identifier) @type)

(type
  (identifier) @type)

; Parameters
(parameter_declaration
  (identifier) @variable.parameter
  (_))

(parameter
  .
  (identifier) @variable.parameter)

; Variables
(resource_declaration
  (identifier) @variable)

(resource_expression
  (identifier) @variable)

(call_expression
  function: (_)
  (arguments
    (identifier) @variable))

(call_expression
  function: (_)
  (arguments
    (member_expression
      object: (identifier) @variable)))

(variable_declaration
  (identifier) @variable
  (_))

(metadata_declaration
  (identifier) @variable
  (_))

(output_declaration
  (identifier) @variable
  (_))

(object_property
  (_)
  ":"
  (identifier) @variable)

(for_statement
  "for"
  (for_loop_parameters
    (loop_variable) @variable
    (loop_enumerator) @variable))

; Conditionals
"if" @keyword.conditional

(ternary_expression
  "?" @keyword.conditional.ternary
  ":" @keyword.conditional.ternary)

; Loops
(for_statement
  [
    "for"
    "in"
  ] @keyword.repeat
  ":" @punctuation.delimiter)

; Keywords
[
  "metadata"
  "output"
  "param"
  "resource"
  "targetScope"
  "var"
  "test"
] @keyword

"type" @keyword.type

"func" @keyword.function

"existing" @keyword.modifier

"assert" @keyword.debug

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "%"
  "||"
  "&&"
  "|"
  "=="
  "!="
  "=~"
  "!~"
  ">"
  ">="
  "<="
  "<"
  "??"
  "="
  "!"
] @operator

(subscript_expression
  "?" @operator)

(nullable_type
  "?" @operator)

(nullable_return_type) @operator

; Literals
(string) @string

(escape_sequence) @string.escape

(number) @number

(boolean) @boolean

(null) @constant.builtin

; Misc
(compatible_identifier
  "?" @punctuation.special)

[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  "."
  ".?"
  ":"
  "::"
  "=>"
] @punctuation.delimiter

; Interpolation
(interpolation
  "${" @punctuation.special
  "}" @punctuation.special)

(interpolation
  (identifier) @variable)

; Comments
(comment) @comment @spell

(diagnostic_comment) @keyword.directive
