; Pragma
[
  "pragma"
  "solidity"
] @keyword.directive

(solidity_pragma_token
  "||" @string.special.symbol)

(solidity_pragma_token
  "-" @string.special.symbol)

(solidity_version_comparison_operator) @operator

(solidity_version) @string.special

; Literals
[
  (string)
  (hex_string_literal)
  (unicode_string_literal)
  (yul_string_literal)
] @string

[
  (number_literal)
  (yul_decimal_number)
  (yul_hex_number)
] @number

[
  (yul_boolean)
  (true)
  (false)
] @boolean

; Variables
[
  (identifier)
  (yul_identifier)
] @variable

; Types
(type_name
  (user_defined_type
    (identifier) @type))

(type_name
  "mapping" @type.builtin)

[
  (primitive_type)
  (number_unit)
] @type.builtin

(contract_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(library_declaration
  name: (identifier) @type)

(inheritance_specifier
  (user_defined_type
    (identifier) @type))

(user_defined_type_definition
  name: (identifier) @type.definition)

(struct_declaration
  name: (identifier) @type)

(struct_member
  name: (identifier) @variable.member)

(enum_declaration
  name: (identifier) @type)

(emit_statement
  .
  (expression
    (identifier)) @type)

; Handles ContractA, ContractB in function foo() override(ContractA, contractB) {}
(override_specifier
  (user_defined_type
    (identifier) @type))

; Functions and parameters
(function_definition
  name: (identifier) @function)

(contract_body
  (function_definition
    name: (identifier) @function.method))

(modifier_definition
  name: (identifier) @function)

(yul_evm_builtin) @function.builtin

(modifier_invocation
  (identifier) @function)

(member_expression
  property: (_) @variable.member)

; Handles expressions like structVariable.g();
(call_expression
  .
  (expression
    (member_expression
      property: (identifier) @function.method.call)))

; Handles expressions like g();
(call_expression
  .
  (expression
    (identifier) @function.call))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "this" "super"))

; Function parameters
(event_parameter
  name: (_) @variable.parameter)

(parameter
  name: (_) @variable.parameter)

; Yul functions
(yul_function_call
  function: (yul_identifier) @function.call)

; Yul function parameters
(yul_function_definition
  .
  (yul_identifier) @function
  (yul_identifier) @variable.parameter)

(meta_type_expression
  "type" @keyword.operator)

; calls with options (`a.g{value: 1}()`)
(call_expression
  .
  (expression
    (struct_expression
      .
      (expression
        (member_expression
          property: (identifier) @function.method.call)))))

(call_expression
  .
  (expression
    (struct_expression
      .
      (expression
        (identifier) @function.call))))

(call_struct_argument
  name: (_) @variable.member)

(struct_field_assignment
  name: (identifier) @variable.member)

(enum_value) @constant

; Keywords
[
  "is"
  "assembly"
  "emit"
  "var"
  "let"
  "error"
  "event"
  (unchecked)
] @keyword

[
  "enum"
  "struct"
  "contract"
  "interface"
  "library"
] @keyword.type

(user_defined_type_definition
  "type" @keyword.type)

[
  "public"
  "internal"
  "private"
  "external"
  "pure"
  "view"
  "payable"
  (immutable)
  "abstract"
  "override"
  (virtual)
  "indexed"
] @keyword.modifier

[
  "memory"
  "storage"
  "calldata"
  "constant"
  "transient"
] @keyword.modifier

[
  "for"
  "while"
  "do"
  "break"
  "continue"
] @keyword.repeat

[
  "if"
  "else"
  "switch"
  "case"
  "default"
] @keyword.conditional

[
  "try"
  "catch"
  "revert"
] @keyword.exception

[
  "return"
  "returns"
  (yul_leave)
] @keyword.return

[
  "function"
  "modifier"
  "constructor"
  "fallback"
  "receive"
] @keyword.function

[
  "import"
  "using"
] @keyword.import

(using_directive
  "for" @keyword.import)

(using_directive
  "global" @keyword.modifier)

(using_alias
  "as" @keyword.import)

(import_directive
  "as" @keyword.import)

(import_directive
  "from" @keyword.import)

((import_directive
  source: (string) @string.special.path)
  (#offset! @string.special.path 0 1 0 -1))

; Punctuation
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
  ","
  ":"
  ";"
  "->"
  "=>"
] @punctuation.delimiter

(ternary_expression
  [
    "?"
    ":"
  ] @keyword.conditional.ternary)

; Operators
[
  "&&"
  "||"
  ">>"
  "<<"
  "&"
  "^"
  "|"
  "+"
  "-"
  "*"
  "/"
  "%"
  "**"
  "="
  "<"
  "<="
  "=="
  "!="
  ">="
  ">"
  "!"
  "~"
  "++"
  "--"
  ":="
] @operator

[
  "delete"
  "new"
] @keyword.operator

(import_directive
  "*" @character.special)

; Comments
(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///[^/]"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^///$"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^/[*][*][^*].*[*]/$"))
