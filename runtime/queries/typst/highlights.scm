; punctuation
"#" @punctuation.special

(elude
  ".." @punctuation.special)

[
  ":"
  ";"
  ","
] @punctuation.delimiter

; TODO: context blocks for "[" "]"?
[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket

; operators
[
  "-"
  "+"
  "*"
  "/"
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  "="
] @operator

[
  "in"
  "and"
  "or"
  "not"
] @keyword.operator

; keywords
[
  "import"
  "include"
  "as"
] @keyword.import

[
  "let"
  "set"
  "show"
  "context"
] @keyword

; control flow
[
  "for"
  "while"
  "break"
  "continue"
] @keyword.repeat

[
  "if"
  "else"
] @keyword.conditional

"return" @keyword.return

; special case: #for (ident) in (expr)
(for
  "in" @keyword.repeat)

; type literals
(number) @number

(string) @string

(bool) @boolean

(ident) @variable

(field
  field: (ident) @variable.member)

; name-value pairs
(tagged
  field: (ident) @property)

(call
  item: (ident) @function.call)

(call
  item: (field
    field: (ident) @function.method.call))

; definitions
(let
  pattern: (call
    item: (ident) @function))

(let
  pattern: (ident) @function
  value: (lambda))

(let
  pattern: (call
    (group
      [
        (ident) @variable.parameter
        (tagged
          field: (ident) @variable.parameter)
        (elude
          (ident) @variable.parameter)
      ])))

(lambda
  pattern: [
    (ident) @variable.parameter
    (group
      [
        (ident) @variable.parameter
        (tagged
          field: (ident) @variable.parameter)
        (elude
          (ident) @variable.parameter)
      ])
  ])

; text
(text) @spell

(heading
  "=" @markup.heading.1) @markup.heading.1

(heading
  "==" @markup.heading.2) @markup.heading.2

(heading
  "===" @markup.heading.3) @markup.heading.3

(heading
  "====" @markup.heading.4) @markup.heading.4

(heading
  "=====" @markup.heading.5) @markup.heading.5

(heading
  "======" @markup.heading.6) @markup.heading.6

(strong) @markup.strong

(strong
  "*" @markup.strong)

(emph) @markup.italic

((url) @markup.link.url
  (#set! @markup.link.url url @markup.link.url))

(call
  item: (ident) @_link
  (#eq? @_link "link")
  (group
    .
    (string) @markup.link.url
    (#offset! @markup.link.url 0 1 0 -1)
    (#set! @markup.link.url url @markup.link.url)))

; lists
(item
  "-" @markup.list)

(term
  "/" @markup.list)

; code blocks
(raw_span) @markup.raw

(raw_blck) @markup.raw

(raw_blck
  lang: (ident) @label)

(raw_blck
  (blob) @markup.raw.block)

; refs and labels
(label) @markup.link.label

(label
  [
    "<"
    ">"
  ] @markup.link.label)

(ref) @markup.link

; math
(math) @markup.math

; comments
(comment) @comment @spell
