(identifier) @variable

; Methods
; --------------------
; TODO: add method/call_expression to grammar and
; distinguish method call from variable access
; ((identifier)(selector (argument_part)) @function)
; NOTE: This query is a bit of a work around for the fact that the dart grammar doesn't
; specifically identify a node as a function call
(((identifier) @function.call
  (#lua-match? @function.call "^_?[%l]"))
  .
  (selector
    .
    (argument_part))) @function.call

; Operators and Tokens
; --------------------
(template_substitution
  "$" @punctuation.special
  (identifier_dollar_escaped) @variable)

(escape_sequence) @string.escape

[
  "??"
  "=="
  "!"
  "?"
  "&&"
  "%"
  "<"
  ">"
  "="
  ">="
  "<="
  "||"
  ">>>="
  ">>="
  "<<="
  "&="
  "|="
  "??="
  "%="
  "+="
  "-="
  "*="
  "/="
  "^="
  "~/="
  (shift_operator)
  (multiplicative_operator)
  (increment_operator)
  (is_operator)
  (prefix_operator)
  (equality_operator)
  (additive_operator)
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(template_substitution
  [
    "$"
    "{"
    "}"
  ] @punctuation.special)

; Delimiters
; --------------------
[
  ";"
  "."
  ","
  ":"
  "?."
  ".."
  "?.."
  "=>"
] @punctuation.delimiter

; `a?[0]`
(conditional_assignable_selector
  "?" @punctuation.delimiter)

"..." @punctuation.special

(spread_element
  "?" @punctuation.special)

; Types
; --------------------
(class_definition
  name: (identifier) @type)

(scoped_identifier
  scope: (identifier) @type)

(function_signature
  name: (identifier) @function)

(method_signature
  (function_signature
    name: (identifier) @function.method))

(declaration
  (function_signature
    name: (identifier) @function.method))

(getter_signature
  (identifier) @function.method)

(setter_signature
  name: (identifier) @function.method)

(enum_declaration
  name: (identifier) @type)

(void_type) @type.builtin

((scoped_identifier
  scope: (identifier) @type
  name: (identifier) @type)
  (#lua-match? @type "^[%u%l]"))

(type_identifier) @type

; the name, not the return type or the target
(type_alias
  (type_identifier) @type.definition
  .
  [
    "="
    (type_parameters)
    (formal_parameter_list)
  ])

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

; Variables
; --------------------
; var keyword
(inferred_type) @keyword

((identifier) @type
  (#lua-match? @type "^_?[%u].*[%l]")) ; catch Classes or IClasses not CLASSES

"Function" @type

; constructors
(constructor_signature
  name: (identifier) @constructor)

(constant_constructor_signature
  name: (identifier) @constructor)

(factory_constructor_signature
  (identifier) @constructor)

(redirecting_factory_constructor_signature
  (identifier) @constructor)

; members
(unconditional_assignable_selector
  (identifier) @variable.member)

(conditional_assignable_selector
  (identifier) @variable.member)

(record_field
  (label
    (identifier) @variable.member))

; `x: y` and `:x` in record and object patterns
([
  "("
  ","
]
  .
  [
    ((identifier) @variable.member
      .
      ":")
    (":"
      .
      (_
        (identifier) @variable.member .))
  ])

; method calls
((selector
  [
    (unconditional_assignable_selector
      (identifier) @function.method.call)
    (conditional_assignable_selector
      (identifier) @function.method.call)
  ])
  .
  (selector
    .
    (argument_part)))

; after `super`
((unconditional_assignable_selector
  (identifier) @function.method.call)
  .
  (selector
    .
    (argument_part)))

; in cascades
(cascade_section
  [
    (unconditional_assignable_selector
      (identifier) @function.method.call)
    (conditional_assignable_selector
      (identifier) @function.method.call)
  ]
  .
  (argument_part))

[
  (this)
  (super)
] @variable.builtin

; Labels
; --------------------
(labeled_statement
  .
  (identifier) @label)

(break_statement
  (identifier) @label)

(continue_statement
  (identifier) @label)

; Parameters
; --------------------
(formal_parameter
  (identifier) @variable.parameter)

(named_argument
  (label
    (identifier) @variable.parameter))

; Literals
; --------------------
[
  (hex_integer_literal)
  (decimal_integer_literal)
  ; TODO: inaccessible nodes
  ; (octal_integer_literal)
  ; (hex_floating_point_literal)
] @number

(decimal_floating_point_literal) @number.float

(symbol_literal) @string.special.symbol

(string_literal) @string

(true) @boolean

(false) @boolean

(null_literal) @constant.builtin

(comment) @comment @spell

(documentation_comment) @comment.documentation @spell

; Keywords
; --------------------
[
  "import"
  "deferred"
  "export"
  "part"
  "show"
  "hide"
  (part_of_builtin)
] @keyword.import

; Reserved words (cannot be used as identifiers)
[
  "on"
  "extends"
  "with"
] @keyword

[
  "as"
  "is"
  "new"
] @keyword.operator

(import_specification
  "as" @keyword.import)

[
  "class"
  "enum"
  "extension"
  "library"
  "mixin"
  "typedef"
] @keyword.type

(extension_type_declaration
  "type" @keyword.type)

(assert_builtin) @keyword.debug

[
  "return"
  "yield"
] @keyword.return

; Built in identifiers:
; alone these are marked as keywords
[
  "get"
  "implements"
  "set"
] @keyword

"operator" @keyword.function

[
  "async"
  "async*"
  "sync*"
  "await"
] @keyword.coroutine

[
  "abstract"
  "covariant"
  "external"
  "factory"
  "static"
  "final"
  "base"
  "interface"
  "late"
  "sealed"
  "required"
] @keyword.modifier

; in the place of `var`
(const_builtin) @keyword

(final_builtin
  "final" @keyword)

[
  (constant_constructor_signature
    (const_builtin) @keyword.modifier)
  (redirecting_factory_constructor_signature
    (const_builtin) @keyword.modifier)
  (extension_type_declaration
    (const_builtin) @keyword.modifier)
  (const_object_expression
    (const_builtin) @keyword.modifier)
  (formal_parameter
    (final_builtin
      "final" @keyword.modifier))
]

; `const [1]`, `const <int>{}`, etc.
(_
  .
  (const_builtin) @keyword.modifier
  .
  [
    "["
    "{"
    "("
    (type_arguments)
  ])

; when used as an identifier:
((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "abstract" "as" "covariant" "deferred" "dynamic" "export" "external" "factory" "Function" "get"
    "implements" "import" "interface" "library" "operator" "mixin" "part" "set" "static" "typedef"))

(enum_constant
  name: (identifier) @constant)

(symbol_literal
  (identifier) @string.special.symbol)

; Annotations (after the pattern for capitalized identifiers)
; --------------------
(annotation
  "@" @attribute
  name: [
    (identifier) @attribute
    (scoped_identifier
      name: (identifier) @attribute)
  ])

(annotation
  (arguments
    (named_argument
      (label
        (identifier) @property))))

(dotted_identifier_list
  (identifier) @module)

[
  (case_builtin)
  "if"
  "else"
  "switch"
  "default"
  "when"
] @keyword.conditional

(conditional_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

[
  "try"
  "throw"
  "catch"
  "finally"
  (rethrow_builtin)
] @keyword.exception

(try_statement
  "on" @keyword.exception)

[
  "do"
  "while"
  "continue"
  "for"
  "in"
  (break_statement)
] @keyword.repeat
