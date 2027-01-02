; Modules
;--------
[
  (module_name)
  (module_type_name)
] @module

; Types
;------
[
  (class_name)
  (class_type_name)
  (type_constructor)
  (block_access_type)
  (mode)
  (modality)
  (kind_name)
] @type

((type_constructor) @type.builtin
  (#any-of? @type.builtin
    "int" "char" "bytes" "string" "float" "bool" "unit" "exn" "array" "list" "option" "int32"
    "int64" "nativeint" "format6" "lazy_t"))

[
  (constructor_name)
  (tag)
] @constructor

; Variables
;----------
[
  (value_name)
  (type_variable)
] @variable

(value_pattern) @variable

((value_pattern) @variable.parameter
  (#has-ancestor? @variable.parameter parameter))

((value_pattern) @character.special
  (#eq? @character.special "_"))

; Functions
;----------
(let_binding
  pattern: (value_name) @function
  (parameter))

(let_binding
  pattern: (value_name) @function
  body: [
    (fun_expression)
    (function_expression)
  ])

(value_specification
  (value_name) @function)

(external
  (value_name) @function)

(method_name) @function.method

(method_invocation
  method: (method_name) @function.method.call)

; Application
;------------
(infix_expression
  left: (value_path
    (value_name) @function.call)
  operator: (concat_operator) @_operator
  (#eq? @_operator "@@"))

(infix_expression
  operator: (rel_operator) @_operator
  right: (value_path
    (value_name) @function.call)
  (#eq? @_operator "|>"))

(application_expression
  function: (value_path
    (value_name) @function.call))

((value_name) @function.builtin
  (#any-of? @function.builtin "raise" "raise_notrace" "failwith" "invalid_arg"))

; Fields
;-------
[
  (field_name)
  (instance_variable_name)
] @variable.member

; Labels
; ------
(label_name) @label

; Constants
;----------
; Don't let normal parens take priority over this
((unit) @constant.builtin
  (#set! priority 105))

(boolean) @boolean

[
  (number)
  (signed_number)
] @number

(character) @character

(string) @string

(quoted_string
  "{" @string
  "}" @string) @string

(escape_sequence) @string.escape

[
  (conversion_specification)
  (pretty_printing_indication)
] @string.special

; Keywords
;---------
[
  "and"
  "as"
  "begin"
  "borrow_"
  "constraint"
  "end"
  "exclave_"
  "external"
  "global_"
  "in"
  "inherit"
  "initializer"
  "kind_"
  "kind_of_"
  "let"
  "local_"
  "of"
  "sig"
  "stack_"
  "val"
  "with"
] @keyword

"assert" @keyword.debug

"new" @keyword.operator

[
  "object"
  "class"
  "struct"
  "type"
  "module"
] @keyword.type

[
  "lazy"
  "mutable"
  "nonrec"
  "rec"
  "private"
  "virtual"
] @keyword.modifier

[
  "fun"
  "function"
  "functor"
  "method"
] @keyword.function

[
  "if"
  "then"
  "else"
  "match"
  "when"
] @keyword.conditional

[
  "exception"
  "try"
] @keyword.exception

[
  "include"
  "open"
] @keyword.import

[
  "for"
  "to"
  "downto"
  "while"
  "do"
  "done"
] @keyword.repeat

; Punctuation
;------------
(attribute
  [
    "[@"
    "]"
  ] @punctuation.special)

(item_attribute
  [
    "[@@"
    "]"
  ] @punctuation.special)

(floating_attribute
  [
    "[@@@"
    "]"
  ] @punctuation.special)

(extension
  [
    "[%"
    "]"
  ] @punctuation.special)

(item_extension
  [
    "[%%"
    "]"
  ] @punctuation.special)

(quoted_extension
  [
    "{%"
    "}"
  ] @punctuation.special)

(quoted_item_extension
  [
    "{%%"
    "}"
  ] @punctuation.special)

"%" @punctuation.special

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "[|"
  "|]"
  "[<"
  "[>"
  "[:"
  ":]"
  "#("
  "#{"
] @punctuation.bracket

(object_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  ","
  "."
  ";"
  ":"
  "|"
  "~"
  "?"
  "+"
  "-"
  "!"
  ">"
  "&"
  ";;"
  ":>"
  ".."
  ".#"
  "->"
] @punctuation.delimiter

(range_pattern
  ".." @character.special)

; Operators
;----------
[
  (prefix_operator)
  (sign_operator)
  (pow_operator)
  (mult_operator)
  (add_operator)
  (concat_operator)
  (rel_operator)
  (and_operator)
  (or_operator)
  (assign_operator)
  (hash_operator)
  (indexing_operator)
  (let_operator)
  (match_operator)
] @operator

([
  (pow_operator)
  (mult_operator)
  (or_operator)
] @keyword.operator
  (#any-of? @keyword.operator "mod" "land" "lor" "lxor" "lsl" "lsr" "asr" "or"))

(match_expression
  (match_operator) @keyword.conditional)

(match_expression
  "with" @keyword.conditional)

(try_expression
  "with" @keyword.exception)

(value_definition
  [
    (let_operator)
    (let_and_operator)
  ] @keyword)

[
  "="
  "+="
  ":="
  "*"
  "#"
  "::"
  "<-"
] @operator

; Attributes
;-----------
(attribute_id) @attribute

; Comments
;---------
(comment) @comment @spell

; Directives
;-----------
[
  (line_number_directive)
  (directive)
  (shebang)
] @keyword.directive
