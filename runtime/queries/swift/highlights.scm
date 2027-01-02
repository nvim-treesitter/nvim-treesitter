[
  "."
  ";"
  ":"
  ","
  "->"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Identifiers
(type_identifier) @type

[
  (self_expression)
  (super_expression)
] @variable.builtin

; Declarations
[
  "func"
  "init"
  "deinit"
  "subscript"
  "macro"
] @keyword.function

[
  (visibility_modifier)
  (member_modifier)
  (function_modifier)
  (property_modifier)
  (parameter_modifier)
  (inheritance_modifier)
  (mutation_modifier)
  "convenience"
  "indirect"
  "nonisolated"
  "override"
  "required"
  "unowned"
  "weak"
  "some"
  "any"
  (property_behavior_modifier)
] @keyword.modifier

(simple_identifier) @variable

(function_declaration
  (simple_identifier) @function)

(class_body
  (function_declaration
    (simple_identifier) @function.method))

(enum_class_body
  (function_declaration
    (simple_identifier) @function.method))

(protocol_function_declaration
  name: (simple_identifier) @function.method)

(parameter
  external_name: (simple_identifier) @variable.parameter)

(parameter
  name: (simple_identifier) @variable.parameter)

((parameter
  (simple_identifier) @variable.parameter.builtin)
  (#eq? @variable.parameter.builtin "_"))

(inheritance_constraint
  (identifier
    (simple_identifier) @type))

(equality_constraint
  (identifier
    (simple_identifier) @type))

[
  "didSet"
  "willSet"
  "let"
  "var"
  (where_keyword)
  (getter_specifier)
  (setter_specifier)
  (modify_specifier)
] @keyword

[
  (as_operator)
  "is"
] @keyword.operator

(operator_declaration
  [
    "operator"
    "infix"
    "prefix"
    "postfix"
  ] @keyword)

(precedence_group_declaration
  "precedencegroup" @keyword)

(class_declaration
  "actor" @keyword.type)

[
  "enum"
  "struct"
  "class"
  "protocol"
  "typealias"
  "associatedtype"
  "extension"
] @keyword.type

[
  "async"
  "await"
] @keyword.coroutine

(shebang_line) @keyword.directive

(class_body
  (property_declaration
    (pattern
      (simple_identifier) @variable.member)))

(protocol_property_declaration
  (pattern
    (simple_identifier) @variable.member))

(navigation_expression
  (navigation_suffix
    (simple_identifier) @variable.member))

(value_argument
  name: (value_argument_label
    (simple_identifier) @variable.parameter))

(tuple_expression
  name: (simple_identifier) @variable.member)

(tuple_type_item
  name: (simple_identifier) @variable.member)

(import_declaration
  [
    "import"
    "typealias"
    "struct"
    "class"
    "enum"
    "protocol"
    "let"
    "var"
    "func"
  ] @keyword.import)

(import_declaration
  (identifier
    (simple_identifier) @module))

; the last identifier is not a module in `import struct Foo.Bar`
(import_declaration
  [
    "typealias"
    "struct"
    "class"
    "enum"
    "protocol"
    "let"
    "var"
    "func"
  ]
  (identifier
    (simple_identifier) @variable .))

"case" @keyword.conditional

(enum_entry
  "case" @keyword)

(enum_entry
  name: (simple_identifier) @constant)

(modifiers
  (attribute
    "@" @attribute
    (user_type
      (type_identifier) @attribute)))

(attribute
  (simple_identifier) @property
  .
  ":")

; Function calls, but not subscripts (`foo[0]`), which are the same node
(call_expression
  [
    (simple_identifier) @function.call ; foo()
    (navigation_expression
      (navigation_suffix
        (simple_identifier) @function.method.call)) ; foo.bar.baz(): highlight the baz()
    (prefix_expression
      (simple_identifier) @function.call) ; .foo()
  ]
  (call_suffix
    .
    [
      (value_arguments
        .
        "(")
      (lambda_literal)
    ]))

((navigation_expression
  (simple_identifier) @type) ; SomeType.method(): highlight SomeType as a type
  (#lua-match? @type "^[A-Z]"))

(directive) @keyword.directive

; See https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/#Keywords-and-Punctuation
[
  (diagnostic)
  (availability_condition)
  (playground_literal)
  (key_path_string_expression)
  (selector_expression)
  (external_macro_definition)
] @function.macro

(special_literal) @constant.macro

; Statements
(for_statement
  "for" @keyword.repeat)

(for_statement
  "in" @keyword.repeat)

[
  "while"
  "repeat"
  "continue"
  "break"
] @keyword.repeat

(guard_statement
  "guard" @keyword.conditional)

(if_statement
  "if" @keyword.conditional)

(else) @keyword.conditional

(switch_statement
  "switch" @keyword.conditional)

(switch_entry
  "fallthrough" @keyword.conditional)

(switch_entry
  (default_keyword) @keyword.conditional)

"return" @keyword.return

[
  (try_operator)
  "do"
  (throw_keyword)
  (throws)
  (catch_keyword)
  (throws_clause)
] @keyword.exception

(statement_label) @label

(control_transfer_statement
  [
    "break"
    "continue"
  ]
  (simple_identifier) @label)

; Comments
[
  (comment)
  (multiline_comment)
] @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///[^/]"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///$"))

((multiline_comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))

; String literals
(line_str_text) @string

(str_escaped_char) @string.escape

(multi_line_str_text) @string

(raw_str_part) @string

(raw_str_end_part) @string

(line_string_literal
  [
    "\\("
    ")"
  ] @punctuation.special)

(multi_line_string_literal
  [
    "\\("
    ")"
  ] @punctuation.special)

(raw_str_interpolation
  [
    (raw_str_interpolation_start)
    ")"
  ] @punctuation.special)

[
  "\""
  "\"\"\""
] @string

; Lambda literals
(lambda_literal
  "in" @keyword)

; Basic literals
[
  (integer_literal)
  (hex_literal)
  (oct_literal)
  (bin_literal)
] @number

(real_literal) @number.float

(boolean_literal) @boolean

(nil_literal) @constant.builtin

(wildcard_pattern) @character.special

; Regex literals
(regex_literal) @string.regexp

; Operators
(custom_operator) @operator

[
  "+"
  "-"
  "*"
  "/"
  "%"
  "="
  "+="
  "-="
  "*="
  "/="
  "<"
  ">"
  "<<"
  ">>"
  "<="
  ">="
  "++"
  "--"
  "^"
  "&"
  "&&"
  "|"
  "||"
  "~"
  "%="
  "!="
  "!=="
  "=="
  "==="
  "?"
  "??"
  "..<"
  "..."
  (bang)
] @operator

(type_annotation
  "!" @operator)

(parameter
  "..." @punctuation.special)

; optional chaining; `?` is nested in another node `?`, which would win otherwise
("?" @punctuation.delimiter
  .
  [
    (navigation_suffix)
    (call_suffix)
  ]
  (#set! priority 101))

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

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
