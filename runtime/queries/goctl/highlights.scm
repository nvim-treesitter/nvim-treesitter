; Key Symbol
"=" @operator

[
  "."
  ","
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

; Keywords
[
  "syntax"
  "info"
] @keyword

"import" @keyword.import

"returns" @keyword.return

[
  "type"
  "struct"
  "service"
] @keyword.type

[
  "@doc"
  "@handler"
  "@server"
] @attribute

; Service
(serviceName) @type

; Httpmethod
(HTTPMETHOD) @keyword.operator

; Field
(fieldType) @type.builtin

(fieldType
  (normalFieldType
    (referenceId) @type))

(starFieldType
  (normalFieldType
    (referenceId) @type))

(fieldName) @variable.member

(anonymousField) @variable.member

; Functions
(handlerValue) @function.method

; Strings
[
  (VALUE)
  (tag)
] @string

(PATH) @string.special.path

; Comments
(comment) @comment @spell

(key) @property

(identValue) @string

(DURATION) @number

(NUMBER) @number

; Struct
(structNameId) @type

(body) @type
