(identifier) @variable

; Assume all-caps names are constants
((identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

; Function definitions/declarations
(function_definition
  name: (identifier) @function)

(function_declaration
  name: (identifier) @function)

(parameter_declaration
  name: (identifier) @variable.parameter)

; Methods / Properties
(field_access
  field: (identifier) @variable.member)

(struct_field_value
  field: (identifier) @variable.member)

; Function calls
(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (field_access
    field: (identifier) @function.method.call))

; Types
[
  (builtin_type)
  (any_type)
  "void"
] @type.builtin

(type
  (identifier) @type)

(old_type
  (identifier) @type)

(struct_declaration
  type: (identifier) @type)

; Variables
(variable_declaration
  name: (identifier) @variable)

(old_variable_declaration
  name: (identifier) @variable)

[
  (system_lib_string)
  (string_literal)
] @string

; Preprocessor
[
  "#include"
  "#tryinclude"
  ; the whole statement: `using __intrinsics__.Handle;`
  ; https://github.com/alliedmodders/sourcemod/blob/5c0ae11a4619e9cba93478683c7737253ea93ba6/plugins/include/handles.inc#L78
  (hardcoded_symbol)
] @keyword.import

[
  "#assert"
  "#pragma"
  "#if"
  (preproc_else)
  "#elseif"
  (preproc_endinput)
  (preproc_endif)
  "#error"
  "#warning"
] @keyword.directive

[
  "#define"
  "#undef"
] @keyword.directive.define

(macro_param) @variable.parameter

(preproc_define
  name: (identifier) @constant)

(preproc_macro
  name: (identifier) @function.macro)

(preproc_undefine
  name: (identifier) @constant)

; Expressions
(this) @variable.builtin

; Comments
(comment) @comment @spell

; General
(parameter_declaration
  defaultValue: (identifier) @constant)

[
  (fixed_dimension)
  (dimension)
] @punctuation.bracket

(escape_sequence) @string.escape

; Constructors
(new_expression
  class: (identifier) @type
  arguments: (call_arguments
    [
      "("
      ")"
    ] @punctuation.bracket))

; Methodmaps
(methodmap
  name: (identifier) @type)

(methodmap
  inherits: (identifier) @type)

(methodmap_method_constructor
  name: (identifier) @constructor)

(methodmap_method
  name: (identifier) @function.method)

(methodmap_native
  name: (identifier) @function.method)

(methodmap_property
  name: (identifier) @variable.member)

; Enum structs
(enum_struct
  name: (identifier) @type)

(enum_struct_field
  name: (identifier) @variable.member)

(enum_struct_method
  name: (identifier) @function.method)

; Non-type Keywords
(variable_storage_class) @keyword.modifier

(visibility) @keyword.modifier

[
  "assert"
  "static_assert"
] @keyword.debug

[
  (function_declaration_kind)
  "operator"
] @keyword.function

[
  "defined"
  "delete"
  "sizeof"
  "view_as"
] @keyword.operator

[
  "."
  ","
  "::"
] @punctuation.delimiter

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "%"
  "++"
  "--"
  "="
  "+="
  "-="
  "*="
  "/="
  "=="
  "!="
  "<"
  ">"
  ">="
  "<="
  "!"
  "&&"
  "||"
  "&"
  "|"
  "~"
  "^"
  "<<"
  ">>"
  ">>>"
  "|="
  "&="
  "^="
  "~="
  "<<="
  ">>="
  "..."
] @operator

(ignore_argument) @character.special

[
  (rest_operator
    "..." @punctuation.special)
  (rest_parameter
    "..." @punctuation.special)
  (methodmap_method_destructor
    "~" @punctuation.special)
  (methodmap_native_destructor
    "~" @punctuation.special)
]

(view_as
  [
    "<"
    ">"
    "("
    ")"
  ] @punctuation.bracket)

; public Plugin myinfo
(struct_declaration
  name: (identifier) @variable.builtin)

; Typedef/Typedef
(typedef
  name: (identifier) @type)

(functag
  name: (identifier) @type)

(funcenum
  name: (identifier) @type)

(typeset
  name: (identifier) @type)

(typedef_expression
  "function" @keyword.function) ; function void(int x)

; Enums
(enum
  name: (identifier) @type)

(enum_entry
  name: (identifier) @constant)

; Literals
(int_literal) @number

(char_literal) @character

(float_literal) @number.float

(string_literal) @string

(array_literal) @punctuation.bracket

(bool_literal) @boolean

(null) @constant.builtin

((identifier) @constant.builtin
  (#eq? @constant.builtin "INVALID_HANDLE"))

; Keywords
"return" @keyword.return

[
  "if"
  "else"
  "case"
  "default"
  "switch"
] @keyword.conditional

[
  "do"
  "while"
  "for"
  "continue"
  "break"
] @keyword.repeat

[
  "get"
  "new"
  "property"
  "set"
  "decl"
] @keyword

(new_expression
  "new" @keyword.operator)

(dynamic_array
  "new" @keyword.operator)

[
  "enum"
  "funcenum"
  "functag"
  "methodmap"
  "struct"
  "typedef"
  "typeset"
] @keyword.type

[
  "__nullable__"
  "const"
  "native"
  "static"
  "stock"
  "forward"
  "public"
] @keyword.modifier
