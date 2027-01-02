(identifier) @variable

(int_literal) @number

(float_literal) @number.float

(bool_literal) @boolean

(type_declaration) @type

(type_declaration
  (identifier) @type)

(function_declaration
  (identifier) @function)

(parameter
  (variable_identifier_declaration
    (identifier) @variable.parameter))

(struct_declaration
  (identifier) @type)

(struct_declaration
  (struct_member
    (variable_identifier_declaration
      (identifier) @variable.member)))

(type_constructor_or_function_call_expression
  (type_declaration) @function.call)

(type_constructor_or_function_call_expression
  (type_declaration
    (identifier) @function.call))

[
  "discard"
  "fallthrough"
  "let"
  "var"
  "override"
  (texel_format)
] @keyword

[
  "struct"
  "type"
] @keyword.type

[
  "private"
  "storage"
  "uniform"
  "workgroup"
] @keyword.modifier

[
  "read"
  "read_write"
  "write"
] @keyword.modifier

"bitcast" @keyword.operator

"enable" @keyword.directive

"fn" @keyword.function

"return" @keyword.return

[
  ","
  "."
  ":"
  ";"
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

[
  "loop"
  "for"
  "while"
  "break"
  "continue"
  "continuing"
] @keyword.repeat

[
  "if"
  "else"
  "switch"
  "case"
  "default"
] @keyword.conditional

[
  "&"
  "&&"
  "/"
  "!"
  "="
  "=="
  "!="
  ">"
  ">="
  ">>"
  "<"
  "<="
  "<<"
  "%"
  "-"
  "+"
  "|"
  "||"
  "*"
  "~"
  "^"
  "++"
  "--"
] @operator

(type_declaration
  [
    "<"
    ">"
  ] @punctuation.bracket)

(variable_qualifier
  [
    "<"
    ">"
  ] @punctuation.bracket)

(bitcast_expression
  [
    "<"
    ">"
  ] @punctuation.bracket)

(attribute
  [
    "@"
    (identifier)
  ] @attribute)

[
  (line_comment)
  (block_comment)
] @comment @spell
