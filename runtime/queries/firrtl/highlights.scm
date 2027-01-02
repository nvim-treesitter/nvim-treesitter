; Variables
(identifier) @variable

; Namespaces
(circuit
  (identifier) @module)

(module
  (identifier) @module)

(inst
  "of"
  .
  (identifier) @module)

(defname
  (identifier) @module)

; Keywords
[
  "circuit"
  "parameter"
  "reset"
  "wire"
  "cmem"
  "smem"
  "mem"
  "reg"
  "with"
  "mport"
  "inst"
  "of"
  "node"
  "is"
  "invalid"
  "skip"
  "infer"
  "read"
  "write"
  "rdwr"
  "defname"
] @keyword

[
  "module"
  "extmodule"
] @keyword.type

; Qualifiers
(qualifier) @keyword.modifier

; Storageclasses
[
  "input"
  "output"
  "flip"
] @keyword.modifier

; Conditionals
[
  "when"
  "else"
] @keyword.conditional

; Annotations
(info) @attribute

; Builtins
[
  "stop"
  "printf"
  "assert"
  "assume"
  "cover"
  "attach"
  "mux"
  "validif"
] @function.builtin

[
  "UInt"
  "SInt"
  "Analog"
  "Fixed"
  "Clock"
  "AsyncReset"
  "Reset"
] @type.builtin

; Memory options
[
  "data-type"
  "depth"
  "read-latency"
  "write-latency"
  "read-under-write"
  "reader"
  "writer"
  "readwriter"
] @property

; Fields
((field_id) @variable.member
  (#set! priority 105))

; Operators
(primop) @keyword.operator

[
  "+"
  "-"
  "="
  "<="
  "<-"
] @operator

; Literals
[
  (uint)
  (number)
] @number

(number_str) @string.special

(double) @number.float

(string) @string

(escape_sequence) @string.escape

[
  "old"
  "new"
  "undefined"
] @constant.builtin

; Punctuation
[
  "{"
  "}"
] @punctuation.bracket

[
  "["
  "]"
] @punctuation.bracket

[
  "<"
  ">"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  ","
  "."
  ":"
  "=>"
] @punctuation.delimiter

; Comments
(comment) @comment @spell

[
  "<="
  "="
] @operator
