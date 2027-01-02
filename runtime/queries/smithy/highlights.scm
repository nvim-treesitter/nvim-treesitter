; Preproc
(control_key) @keyword.directive

; Namespace
(namespace) @module

; Includes
"use" @keyword.import

; Builtins
(primitive) @type.builtin

[
  "enum"
  "intEnum"
  "list"
  "map"
  "set"
  "structure"
  "union"
  "namespace"
  "service"
  "operation"
  "resource"
] @keyword.type

; Fields (Members)
; (field) @variable.member
(shape_member
  (field) @variable.member)

; Keys
[
  (key_identifier)
  (operation_field)
  (operation_error_field)
] @property

; Constants
(enum_member
  (enum_field) @constant)

; Types
(identifier) @type

(shape_member_elided
  (identifier) @variable.member)

(shape_id_member
  (identifier) @variable.member)

(operation_member
  (identifier) @property)

(metadata_statement
  (identifier) @property)

(structure_resource
  (shape_id) @type)

; Attributes
"@" @attribute

(mixins
  (shape_id) @attribute)

(trait_statement
  (shape_id
    (#set! priority 105)) @attribute)

; Operators
[
  "-"
  "="
  ":="
] @operator

; Keywords
[
  "metadata"
  "apply"
  "for"
  "with"
] @keyword

; Literals
(string) @string

(escape_sequence) @string.escape

(number) @number

(float) @number.float

(boolean) @boolean

(null) @constant.builtin

; Misc
"$" @punctuation.special

[
  "{"
  "}"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  ":"
  "."
  "#"
] @punctuation.delimiter

(shape_id_member
  "$" @punctuation.delimiter)

; Comments
(comment) @comment @spell

(documentation_comment) @comment.documentation @spell
