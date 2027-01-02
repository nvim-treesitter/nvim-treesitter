; Use directive
(use_clause
  [
    (type_name)
    (simple_type_name)
  ] @type)

; Builtin constants and Keywords
[
  "true"
  "false"
] @boolean

"nil" @constant.builtin

[
  "def"
  "attr_reader"
  "attr_writer"
  "attr_accessor"
  "end"
  "alias"
  "include"
  "extend"
  "prepend"
] @keyword

[
  "use"
  "as"
] @keyword.import

[
  "interface"
  "type"
  "class"
  "module"
] @keyword.type

(class_decl
  "end" @keyword.type)

(interface_decl
  "end" @keyword.type)

(module_decl
  "end" @keyword.type)

"def" @keyword.function

; Members of declaration
(visibility) @keyword.modifier

(singleton_type
  "singleton" @keyword.operator)

(comment) @comment @spell

(inline_prefix) @comment

(inline_doc_comment) @comment.documentation @spell

(method_member
  (method_name
    [
      (identifier)
      (identifier_suffix)
      (constant)
      (constant_suffix)
      (operator)
      (setter)
      (constant_setter)
    ] @function.method))

(attribute_member
  (method_name
    [
      (identifier)
      (identifier_suffix)
      (constant)
      (constant_suffix)
      (operator)
      (setter)
      (constant_setter)
    ] @function.method))

[
  (ivar_name)
  (cvar_name)
] @variable.member

(alias_member
  (method_name) @function.method)

(class_name
  (constant) @type)

(module_name
  (constant) @type)

(interface_name
  (interface) @type)

(alias_name
  (identifier) @type)

(type_alias_decl
  (alias_name
    (identifier) @type.definition))

(type_variable) @type

(namespace
  (constant) @module)

(builtin_type) @type.builtin

(builtin_type
  "class" @type.builtin)

(const_name
  (constant) @constant)

(global_name) @variable

; Generics Keywords
[
  (generics_unchecked)
  (generics_variance)
] @keyword.modifier

; Standard Arguments
(parameter
  (var_name) @variable.parameter)

(unnamed_parameter) @variable.parameter

; Keyword Arguments
(keyword) @variable.parameter

; Self
(self) @variable.builtin

; Literal
(type
  (symbol_literal) @string.special.symbol)

(type
  (string_literal
    (escape_sequence) @string.escape))

(type
  (string_literal) @string)

(type
  (integer_literal) @number)

(type
  (record_type
    key: (record_key) @string.special.symbol))

; Operators
[
  "="
  "<"
  "**"
  "*"
  "&"
  "|"
  "^"
  "?"
] @operator

[
  (rest_operator)
  (block_operator)
  (optional_block_operator)
] @punctuation.special

; variadic and optional parameters
(rest_positional
  "*" @punctuation.special)

(splat_keyword
  "**" @punctuation.special)

(optional_positionals
  "?" @punctuation.special)

(optional_keywords
  "?" @punctuation.special)

(block
  "?" @punctuation.special)

(use_clause
  "*" @character.special)

; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  "."
  ":"
  "->"
] @punctuation.delimiter

; RBS Inline syntax
(inline_class_annotation) @keyword

(inline_doc
  (var_name) @variable.parameter)

(inline_generic) @keyword

(inline_override) @keyword.modifier

(inline_skip) @keyword
