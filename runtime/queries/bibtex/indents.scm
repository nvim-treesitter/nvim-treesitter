[
  (entry)
  (string)
  (preamble)
] @indent @indent.zero

(comment) @indent.zero

[
  (entry
    end: _ @outdent)
  (string
    end: _ @outdent)
  (preamble
    end: _ @outdent)
  (token
    end: _ @outdent)
]

; an opening delimiter on its own line
(entry
  [
    "{"
    "("
  ] @outdent)

; text between entries, and the content of a comment
(junk) @opaque

; Injected LaTeX is indented like any other text
(token) @indent.no-injection

; The text of a value is aligned with its beginning, or indented if it starts on the next line
(token
  .
  [
    "{"
    "\""
  ]
  .
  _ @anchor) @align

(token
  .
  [
    "{"
    "\""
  ]) @indent

; unfinished code: without its closing delimiter, a node also covers a new line
[
  (entry
    !end)
  (string
    !end)
  (preamble
    !end)
  (token
    .
    [
      "{"
      "\""
    ]
    !end)
] @extend
