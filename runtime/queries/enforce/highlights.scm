[
  (comment_line)
  (comment_block)
] @comment @spell

[
  (doc_line)
  (doc_block)
] @comment.documentation @spell

(literal_bool) @boolean

(literal_int) @number

(literal_float) @number.float

(literal_string) @string

(escape_sequence) @string.escape

(identifier) @variable

(formal_parameter
  name: (identifier) @variable.parameter)

(decl_field
  name: (identifier) @variable.member)

(member_access
  member: (identifier) @variable.member)

((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

; Preprocessor directives
[
  (preproc_ifdef)
  (preproc_ifndef)
  (preproc_else)
  (preproc_endif)
] @keyword.directive

(preproc_include) @keyword.import

(preproc_define) @keyword.directive.define

(preproc_const) @constant.macro

(preproc_include
  (preproc_const) @string)

; Constant fields
(decl_field
  ((field_modifier) @_modifier
    (#eq? @_modifier "const"))
  type: (_)
  name: (identifier) @constant)

(enum_member
  name: (identifier) @constant)

[
  "+"
  "-"
  "*"
  "/"
  "%"
  "^"
  "++"
  "--"
  "="
  "+="
  "-="
  "*="
  "/="
  "&="
  "^="
  "|="
  "<<="
  ">>="
  "<"
  "<="
  ">="
  ">"
  "=="
  "!="
  "!"
  "&&"
  "||"
  ">>"
  "<<"
  "&"
  "|"
  "~"
] @operator

(decl_method
  "~" @punctuation.special)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(types
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

"extends" @keyword

[
  "new"
  "delete"
] @keyword.operator

"return" @keyword.return

[
  "if"
  "else"
  "switch"
  "case"
  "default"
] @keyword.conditional

[
  "while"
  "for"
  "foreach"
  "continue"
  "break"
] @keyword.repeat

[
  "enum"
  "class"
  "typedef"
] @keyword.type

[
  (variable_modifier)
  (method_modifier)
  (class_modifier)
  (field_modifier)
  (formal_parameter_modifier)
] @keyword.modifier

"ref" @keyword.modifier

(decl_class
  typename: (identifier) @type)

(decl_class
  superclass: (superclass
    typename: (identifier) @type))

(decl_enum
  typename: (identifier) @type)

(decl_enum
  superenum: (identifier) @type)

(type_parameter
  name: (identifier) @type)

(typedef
  alias: (identifier) @type)

(type_identifier
  (identifier) @type)

[
  "auto"
  (type_primitive)
] @type.builtin

[
  (super)
  (this)
] @variable.builtin

(literal_null) @constant.builtin

(decl_method
  name: (identifier) @function.method)

(compilation_unit
  (decl_method
    name: (identifier) @function))

(invokation
  invoked: (identifier) @function.method.call)

; Constructor and deconstructor (function with same name of the class)
(decl_class
  typename: (identifier) @_classname
  body: (class_body
    (decl_method
      name: (identifier) @constructor
      (#eq? @constructor @_classname))))
