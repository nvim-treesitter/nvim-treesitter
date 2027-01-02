(comment) @comment @spell

[
  (preproc_include)
  (dtsi_include)
  "/incbin/"
] @keyword.import

[
  "#define"
  "#undef"
] @keyword.directive.define

[
  "#if"
  "#ifdef"
  "#ifndef"
  "#elif"
  "#elifdef"
  "#elifndef"
  "#else"
  "#endif"
] @keyword.directive

[
  (memory_reservation)
  (file_version)
  "/plugin/"
  "/bits/"
  "/delete-node/"
  "/delete-property/"
  "/omit-if-no-ref/"
] @attribute

[
  (string_literal)
  (byte_string_literal)
  (system_lib_string)
] @string

(integer_literal) @number

(identifier) @variable

(preproc_def
  name: (identifier) @constant.macro)

(preproc_undef
  name: (identifier) @constant.macro)

(preproc_ifdef
  name: (identifier) @constant.macro)

(preproc_elifdef
  name: (identifier) @constant.macro)

(preproc_defined) @function.macro

(preproc_defined
  (identifier) @constant.macro)

(preproc_function_def
  name: (identifier) @function.macro)

(node
  (identifier) @module)

(property
  (identifier) @property)

(node
  label: (_) @label)

(call_expression
  (identifier) @function.macro)

(reference) @label ; referencing labeled_item.identifier

(reference
  (identifier) @label)

(unit_address) @constant

"=" @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
] @punctuation.bracket

[
  ";"
  ":"
  ","
  "@"
] @punctuation.delimiter
