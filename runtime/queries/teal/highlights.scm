; Primitives
(boolean) @boolean

(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^[-][-][-]"))

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^[-][-](%s?)@"))

(shebang_comment) @keyword.directive

(identifier) @variable

((identifier) @variable.builtin
  (#eq? @variable.builtin "self"))

(nil) @constant.builtin

; Fields
(field
  key: (identifier) @variable.member)

(index
  key: (identifier) @variable.member)

(table_entry
  key: (identifier) @property)

(number) @number

(string) @string

(varargs
  "..." @variable.parameter.builtin)

(variadic_type
  "..." @punctuation.special)

(optional_marker) @punctuation.special

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(escape_sequence) @string.escape

(format_specifier) @string.escape

; Basic statements/Keywords
[
  "if"
  "then"
  "elseif"
  "else"
] @keyword.conditional

[
  "for"
  "in"
  "while"
  "repeat"
  "until"
  (break)
] @keyword.repeat

"return" @keyword.return

[
  "local"
  (goto)
  "do"
  "end"
  "is"
  "where"
] @keyword

(label) @label

(goto
  (identifier) @label)

; Global isn't a real keyword, but it gets special treatment in these places
(var_declaration
  "global" @keyword)

(type_declaration
  "global" @keyword)

(function_statement
  "global" @keyword)

(record_declaration
  "global" @keyword)

(enum_declaration
  "global" @keyword)

; Ops
(bin_op
  (op) @operator)

(unary_op
  (op) @operator)

"=" @operator

((op) @keyword.operator
  (#any-of? @keyword.operator "and" "is" "not" "or"))

"as" @keyword.operator

; Functions
(function_statement
  "function" @keyword.function)

(function_statement
  name: (identifier) @function)

(table_function_name
  entry: (identifier) @function .)

(table_function_name
  method: (identifier) @function.method)

(anon_function
  "function" @keyword.function)

(macroexp_statement
  "macroexp" @keyword.function
  .
  (identifier) @function)

(macroexp_declaration
  "macroexp" @keyword.function)

(macroexp_body
  "end" @keyword.function)

(interface_declaration
  "interface" @keyword.type
  .
  (identifier) @type)

(function_body
  "end" @keyword.function)

(arg
  name: (identifier) @variable.parameter)

(function_signature
  (arguments
    .
    (arg
      name: (identifier) @variable.builtin))
  (#eq? @variable.builtin "self"))

(typeargs
  [
    "<"
    ">"
  ] @punctuation.bracket)

(typearg
  name: (identifier) @type)

(function_call
  (identifier) @function.call
  .
  (arguments))

(function_call
  (index
    (_)
    key: (identifier) @function.call)
  .
  (arguments))

(function_call
  (method_index
    (_)
    key: (identifier) @function.method.call)
  .
  (arguments))

; Types
(record_declaration
  .
  "record" @keyword.type
  name: (identifier) @type)

(anon_record
  .
  "record" @keyword.type)

(record_body
  (record_declaration
    .
    "record" @keyword.type
    .
    name: (identifier) @type))

(record_body
  (enum_declaration
    .
    "enum" @keyword.type
    .
    name: (identifier) @type))

(record_body
  (typedef
    .
    "type" @keyword.type
    .
    name: (identifier) @type.definition
    .
    "="))

(record_body
  (metamethod
    "metamethod" @keyword))

(record_body
  (userdata) @keyword)

(enum_declaration
  "enum" @keyword.type
  name: (identifier) @type)

(type_declaration
  "type" @keyword.type)

(type_declaration
  (identifier) @type.definition)

(simple_type
  name: (identifier) @type)

(type_index
  (identifier) @type)

(type_union
  "|" @operator)

(function_type
  "function" @keyword.function)

; The rest of it
(var_declaration
  declarators: (var_declarators
    (var
      name: (identifier) @variable)))

(var_declaration
  declarators: (var_declarators
    (var
      "<" @punctuation.bracket
      .
      attribute: (attribute) @attribute
      .
      ">" @punctuation.bracket)))

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
