; Keywords
"@module" @keyword.import @nospell

[
  "@type"
  "@param"
  "@field"
  "@generic"
  "@vararg"
  "@diagnostic"
  "@cast"
  "@deprecated"
  "@meta"
  "@source"
  "@version"
  "@nodiscard"
  "@overload"
  "@language"
  "@see"
  "@link"
  "@since"
  "@as"
  "extends"
  (diagnostic_identifier)
] @keyword @nospell

[
  "@class"
  "@alias"
  "@enum"
] @keyword.type @nospell

"@async" @keyword.coroutine @nospell

"@operator" @keyword.function @nospell

(function_type
  [
    "fun"
    "function"
  ] @keyword.function @nospell)

(version_annotation
  version: _ @constant.builtin @nospell)

"@return" @keyword.return @nospell

; Qualifiers
[
  "public"
  "protected"
  "private"
  "package"
  "@public"
  "@protected"
  "@private"
  "@package"
  "(exact)"
  "(key)"
] @keyword.modifier @nospell

; Variables
(identifier) @variable @nospell

"self" @variable.builtin @nospell

"..." @variable.parameter.builtin @nospell

(language_injection
  "@language"
  (identifier) @keyword @nospell)

(source_annotation
  filename: (identifier) @string.special.path @nospell
  extension: (identifier) @string.special.path @nospell)

; Type definitions
(alias_annotation
  (identifier) @type.definition @nospell)

; Parameters
(param_annotation
  (identifier) @variable.parameter @nospell)

(parameter
  (identifier) @variable.parameter @nospell)

; Fields
(field_annotation
  (identifier) @variable.member @nospell)

(table_literal_type
  field: (identifier) @variable.member @nospell)

(member_type
  [
    "#"
    "."
  ]
  .
  (identifier) @variable.member @nospell)

(member_type
  (identifier) @module @nospell)

(member_type
  (identifier) @type @nospell .)

; Types
(table_type
  "table" @type.builtin @nospell)

(class_annotation
  (identifier) @type @nospell)

(enum_annotation
  (identifier) @type @nospell)

((array_type
  [
    "["
    "]"
  ] @type)
  (#set! priority 105))

(type) @type

(builtin_type) @type.builtin @nospell

; Operators
[
  "|"
  "+"
  "-"
] @operator

; Literals
[
  (string)
  (literal_type)
  "`"
] @string

(module_annotation
  (string) @module @nospell)

[
  (number)
  (numeric_literal_type)
] @number

; Punctuation
[
  "["
  "]"
  "[["
  "]]"
  "[=["
  "]=]"
] @punctuation.bracket

[
  "{"
  "}"
] @punctuation.bracket

[
  "("
  ")"
] @punctuation.bracket

[
  "<"
  ">"
] @punctuation.bracket

[
  ","
  "."
  "#"
  ":"
] @punctuation.delimiter

[
  "@"
  "?"
] @punctuation.special

; `string?`, but not `name? string`
(optional_type
  "?" @operator)

; Comments
(comment) @comment @spell

; The first word of a description
(at_comment
  (identifier) @comment @nospell)

(class_at_comment
  (identifier) @comment @nospell)
