; Types
(class_identifier
  (identifier) @module)

(class_identifier
  (identifier) @type
  .
  ";")

(primitive_type) @type.builtin

((class_identifier
  .
  (identifier) @_first @module.builtin
  (identifier) @module.builtin)
  (#any-of? @_first "android" "dalvik" "java" "kotlinx"))

((class_identifier
  .
  (identifier) @_first
  (identifier) @type.builtin
  .
  ";")
  (#any-of? @_first "android" "dalvik" "java" "kotlinx"))

((class_identifier
  .
  (identifier) @_first @module.builtin
  .
  (identifier) @_second @module.builtin
  (identifier) @module.builtin)
  (#eq? @_first "com")
  (#any-of? @_second "android" "google"))

((class_identifier
  .
  (identifier) @_first
  .
  (identifier) @_second
  (identifier) @type.builtin
  .
  ";")
  (#eq? @_first "com")
  (#any-of? @_second "android" "google"))

; Methods
(method_definition
  (method_signature
    (method_identifier) @function.method))

(expression
  (opcode) @_invoke
  (body
    (full_method_signature
      (method_signature
        (method_identifier) @function.method.call)))
  (#lua-match? @_invoke "^invoke"))

(method_handle
  (full_method_signature
    (method_signature
      (method_identifier) @function.method.call)))

(custom_invoke
  .
  (identifier) @function.method.call
  (method_signature
    (method_identifier) @function.method.call))

(annotation_value
  (body
    (method_signature
      (method_identifier) @function.method.call)))

(annotation_value
  (body
    (full_method_signature
      (method_signature
        (method_identifier) @function.method.call))))

(field_definition
  (body
    (method_signature
      (method_identifier) @function.method.call)))

(field_definition
  (body
    (full_method_signature
      (method_signature
        (method_identifier) @function.method.call))))

((method_identifier) @constructor
  (#any-of? @constructor "<init>" "<clinit>"))

; Fields
(field_identifier) @variable.member

(annotation_key) @property

((field_identifier) @constant
  (#lua-match? @constant "^_*[A-Z][A-Z%d_]+$"))

; Variables
(variable) @variable.builtin

(local_directive
  (identifier) @variable)

; Parameters
(parameter) @variable.parameter.builtin

(param_identifier) @variable.parameter

; Labels
[
  (label)
  (jmp_label)
] @label

; Operators
(opcode) @keyword.operator

((opcode) @keyword.return
  (#lua-match? @keyword.return "^return"))

((opcode) @keyword.conditional
  (#lua-match? @keyword.conditional "^if"))

((opcode) @keyword.conditional
  (#lua-match? @keyword.conditional "^cmp"))

((opcode) @keyword.exception
  (#lua-match? @keyword.exception "^throw"))

[
  "="
  ".."
] @operator

; Keywords
".class" @keyword.type

[
  ".super"
  ".implements"
  ".field"
  ".end field"
  ".annotation"
  ".end annotation"
  ".subannotation"
  ".end subannotation"
  ".param"
  ".end param"
  ".parameter"
  ".end parameter"
  ".packed-switch"
  ".end packed-switch"
  ".sparse-switch"
  ".end sparse-switch"
  ".array-data"
  ".end array-data"
  ".enum"
] @keyword

; information for the assembler and the debugger
[
  ".source"
  ".line"
  ".locals"
  ".local"
  ".end local"
  ".restart local"
  ".registers"
  (prologue_directive)
  (epilogue_directive)
] @keyword.directive

[
  ".method"
  ".end method"
] @keyword.function

[
  ".catch"
  ".catchall"
] @keyword.exception

; Literals
(string) @string

(source_directive
  (string
    "\""
    _ @string.special.path
    "\""))

(escape_sequence) @string.escape

(character) @character

"L" @punctuation.special

(number) @number

[
  (float)
  (NaN)
  (Infinity)
] @number.float

(boolean) @boolean

(null) @constant.builtin

; Misc
(annotation_visibility) @keyword.modifier

[
  (access_modifier)
  "constructor"
] @keyword.modifier

(array_type
  "[" @punctuation.special)

[
  "{"
  "}"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  ","
  ":"
  ";"
  "@"
  "/"
  "->"
] @punctuation.delimiter

; Comments
(comment) @comment @spell

(class_definition
  (comment) @comment.documentation)
