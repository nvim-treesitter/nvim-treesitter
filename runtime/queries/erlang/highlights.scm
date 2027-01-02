((atom) @string.special.symbol
  (#set! priority "90"))

(var) @variable

((var) @character.special
  (#eq? @character.special "_"))

(char) @character

(integer) @number

(float) @number.float

(comment) @comment @spell

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^[%%][%%]"))

; keyword
[
  "div"
  "rem"
  "not"
  "and"
  "or"
  "xor"
  "andalso"
  "orelse"
  "band"
  "bor"
  "bxor"
  "bnot"
  "bsl"
  "bsr"
] @keyword.operator

; bracket
[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
  "<<"
  ">>"
] @punctuation.bracket

"#" @punctuation.special

; Comparisons
[
  "=="
  "=:="
  "=/="
  "=<"
  ">="
  "<"
  ">"
] @operator ; .comparison

; operator
[
  "!"
  ; "-"
  "+"
  "="
  "|"
  "?="
] @operator

[
  ","
  "."
  ":"
  ";"
  "->"
  "=>"
  ":="
] @punctuation.delimiter

; conditional
[
  "receive"
  "if"
  "case"
  "of"
  "when"
  "after"
  "end"
  "maybe"
  "else"
] @keyword.conditional

[
  "catch"
  "try"
] @keyword.exception

(try_after
  "after" @keyword.exception)

"fun" @keyword.function

(anonymous_fun
  "end" @keyword.function)

"begin" @keyword

((atom) @boolean
  (#any-of? @boolean "true" "false"))

; Macros
(macro_call_expr
  "?" @constant.macro
  name: _ @constant.macro)

(macro_call_expr
  "?" @function.macro
  name: _ @function.macro
  args: (macro_call_args))

; Preprocessor
(pp_define
  lhs: (macro_lhs
    name: _ @constant.macro))

(pp_define
  lhs: (macro_lhs
    name: _ @function.macro
    args: (var_args)))

(pp_define
  lhs: (macro_lhs
    args: (var_args
      (var) @variable.parameter)))

((_preprocessor_directive) @keyword.directive
  (#set! priority 99))

([
  (pp_define)
  (pp_undef)
] @keyword.directive.define
  (#set! priority 99))

(feature_attribute
  [
    "-"
    "feature"
  ] @keyword.directive)

(file_attribute
  [
    "-"
    "file"
  ] @keyword.directive)

(pp_if
  "if" @keyword.directive)

(pp_else
  "else" @keyword.directive)

; Attributes
(pp_include) @keyword.import

(pp_include_lib) @keyword.import

[
  (export_attribute)
  (export_type_attribute)
  (export_record_attribute)
  (import_record_attribute)
  (import_attribute)
] @keyword.import

(export_type_attribute
  types: (fa
    fun: _ @type
    (#set! priority 101)))

(behaviour_attribute
  name: _ @module) @keyword

(module_attribute
  (atom) @module) @keyword.type

; Module names
(import_attribute
  module: (atom) @module)

(remote_module
  module: (atom) @module)

(wild_attribute
  name: (attr_name
    name: _ @attribute)) @attribute

; Records
(qualified_record_name
  module: _ @module
  name: _ @type) @type

(record_field_name
  _ @variable.member) @type

(record_name
  "#" @type
  name: _ @type) @type

(record_decl
  [
    "-"
    "record"
  ] @keyword.type)

(record_decl
  name: _ @type)

(record_field
  name: _ @variable.member)

(record_field
  name: _ @variable.member
  ty: _ @type)

; Type alias
(type_alias
  [
    "-"
    "type"
  ] @keyword.type)

(opaque
  [
    "-"
    "opaque"
  ] @keyword.type)

(nominal
  [
    "-"
    "nominal"
  ] @keyword.type)

(type_alias
  name: _ @type)

(opaque
  name: _ @type)

(nominal
  name: _ @type)

(spec
  [
    "-"
    "spec"
  ] @keyword)

(spec
  fun: (atom) @function)

(callback
  [
    "-"
    "callback"
  ] @keyword)

(callback
  fun: (atom) @function)

(optional_callbacks_attribute
  [
    "-"
    "optional_callbacks"
  ] @keyword)

(compile_options_attribute
  [
    "-"
    "compile"
  ] @keyword.directive)

(deprecated_attribute
  [
    "-"
    "deprecated"
  ] @keyword)

(type_alias
  "::" @punctuation.delimiter)

(opaque
  "::" @punctuation.delimiter)

(nominal
  "::" @punctuation.delimiter)

(ann_var
  "::" @punctuation.delimiter)

(string) @string

(bit_type_list
  (atom) @type.builtin)

(bit_type_unit
  "unit" @type.builtin)

; expr_function_call
(call
  expr: [
    (atom)
    (remote)
    (var)
  ] @function.call)

(call
  (atom) @function.builtin
  (#any-of? @function.builtin "error" "throw" "exit"))

; Types, e.g. `integer()` in `-spec`
((call
  expr: (atom) @type)
  (#has-ancestor? @type spec type_alias opaque callback field_type))

((call
  expr: (atom) @type.builtin)
  (#any-of? @type.builtin
    "any" "arity" "atom" "binary" "bitstring" "boolean" "byte" "char" "dynamic" "float" "function"
    "identifier" "integer" "iodata" "iolist" "list" "map" "maybe_improper_list" "mfa" "module"
    "neg_integer" "nil" "no_return" "node" "non_neg_integer" "none" "nonempty_binary"
    "nonempty_bitstring" "nonempty_improper_list" "nonempty_list" "nonempty_maybe_improper_list"
    "nonempty_string" "number" "pid" "port" "pos_integer" "reference" "string" "term" "timeout"
    "tuple")
  (#has-ancestor? @type.builtin spec type_alias opaque callback field_type))

; Parenthesized expression: (SomeFunc)(), only highlight the parens
(call
  expr: (paren_expr
    "(" @function.call
    ")" @function.call))

; function
(external_fun) @function.call

(module
  name: (atom) @module)

(internal_fun
  fun: (atom) @function.call)

(function_clause
  name: (atom) @function)

(fa
  fun: (atom) @function)

(macro_string
  "?" @operator)
