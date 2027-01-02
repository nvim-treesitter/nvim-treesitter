(hash_bang) @keyword.directive

(comment) @comment @spell

(number) @number

(float_number) @number.float

(identifier) @variable

(parameter
  parameter: (identifier) @variable.parameter)

(property_identifier) @property

(refinement
  property: (property_identifier) @variable.member)

[
  (string_literal)
  (string_literal_begin)
  (string_literal_continuation)
  (string_literal_end)
] @string

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.conditional

"import" @keyword.import

[
  (break_statement)
  (continue_statement)
  "for"
  "loop"
  "repeat"
  "while"
] @keyword.repeat

(for_statement
  "in" @keyword.repeat)

"class" @keyword.type

[
  "return"
  "yield"
] @keyword.return

[
  "catch"
  "throw"
  "try"
] @keyword.exception

[
  "constructor"
  "fun"
] @keyword.function

"_" @character.special

[
  (line)
  ;"async"
  "const"
  "defer"
  "do"
  "extends"
  (fallthrough_statement)
  ;"get"
  ;"match"
  ;"set"
  ;"static"
  "var"
  "with"
] @keyword

"assert" @keyword.debug

"public" @keyword.modifier

[
  (this)
  (super)
] @variable.builtin

[
  (false)
  (true)
] @boolean

(void) @constant.builtin

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(string_literal_begin
  "\\(" @punctuation.special)

(string_literal_continuation
  "\\(" @punctuation.special)

(formatted_string
  ")" @punctuation.special)

[
  ";"
  ":"
  "."
  ","
  "=>"
] @punctuation.delimiter

[
  (arithmetic_assignment_operator)
  (comparison_operator)
  (bitwise_operator)
  (additive_operator)
  (multiplicative_operator)
  (logical_operator)
  (unary_operator)
  "->"
  "..."
  "="
  "?"
] @operator

((comparison_operator) @keyword.operator
  (#any-of? @keyword.operator "in" "instanceof" "propertyof"))

((unary_operator) @keyword.operator
  (#any-of? @keyword.operator "typeof" "delete"))

(conditional_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

(class_member
  (function_decl
    name: (identifier) @function.method))

(function_decl
  name: (identifier) @function)

(class_decl
  name: (identifier) @type)

(invocation
  (identifier) @function.call)

(invocation
  (refinement
    property: (property_identifier) @function.method.call))
