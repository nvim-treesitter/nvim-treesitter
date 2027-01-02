(type_identifier) @type

(constant_var_def
  (type_identifier) @constant)

(enum_field
  (type_identifier) @constant)

(enum_field_selector
  "."
  .
  (type_identifier) @constant)

(identifier) @variable

[
  (primitive_type)
  "mapping"
] @type.builtin

(alph_token_id) @constant.builtin

(var_declaration) @variable

(struct_field
  (identifier) @variable.member)

(ident_selector
  (identifier) @variable.member)

(assignment_target
  "."
  .
  (identifier) @variable.member)

(arg_def
  (identifier) @variable.parameter)

(event_field
  (identifier) @variable.parameter)

(struct_constructor_field
  .
  (identifier) @variable.member)

[
  (hex_num)
  (integer)
  (typed_num)
] @number

(bool) @boolean

[
  (bytes)
  (address)
] @constant.builtin

(func
  (func_id
    [
      (identifier)
      "!"
    ] @function.method))

(call_expression
  (func_id
    [
      (identifier)
      "!"
    ] @function.call))

(call_expression
  "."
  .
  (func_id
    [
      (identifier)
      "!"
    ] @function.method.call))

(annotation
  [
    "@"
    (identifier)
  ] @attribute)

(annotation_field
  .
  (identifier) @property)

(map_def
  (identifier) @variable.member)

"fn" @keyword.function

[
  "Contract"
  "TxScript"
  "Interface"
  "AssetScript"
  "struct"
  "enum"
] @keyword.type

[
  "pub"
  "Abstract"
  (mutable)
] @keyword.modifier

[
  "while"
  "for"
] @keyword.repeat

"return" @keyword.return

[
  "if"
  "else"
] @keyword.conditional

[
  "const"
  "let"
  "event"
  "emit"
  "extends"
  "embeds"
  "implements"
] @keyword

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "."
  ","
  ":"
  ";"
  "->"
] @punctuation.delimiter

[
  "="
  (op_byte_vec_add)
  (op_add)
  (op_sub)
  (op_mul)
  (op_exp)
  (op_mod_exp)
  (op_div)
  (op_mod)
  (op_mod_add)
  (op_mod_sub)
  (op_mod_mul)
  (op_shl)
  (op_shr)
  (op_bit_and)
  (op_xor)
  (op_bit_or)
  (op_eq)
  (op_ne)
  (op_lt)
  (op_le)
  (op_gt)
  (op_ge)
  (op_and)
  (op_or)
  (op_not)
] @operator

(line_comment) @comment @spell
