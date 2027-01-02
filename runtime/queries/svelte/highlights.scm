; inherits: html

[
  "key"
  "html"
  "render"
] @keyword

"const" @keyword

"snippet" @keyword.function

[
  "if"
  "else if"
  "else"
  "then"
] @keyword.conditional

[
  "each"
  "as"
] @keyword.repeat

[
  "await"
  "then"
] @keyword.coroutine

"catch" @keyword.exception

"debug" @keyword.debug

[
  "{"
  "}"
] @punctuation.special

[
  "#"
  ":"
  "/"
  "@"
] @tag.delimiter
