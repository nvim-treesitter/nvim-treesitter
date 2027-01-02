(comment) @comment @spell

(comment_tag) @comment

[
  "layout"
  "/layout"
  "set"
  "/set"
  "fragment"
  "/fragment"
] @keyword

[
  "import"
  "export"
  "/export"
  "include"
  "from"
] @keyword.import

"async" @keyword.coroutine

[
  "function"
  "/function"
] @keyword.function

[
  "for"
  "/for"
  "of"
] @keyword.repeat

[
  "if"
  "/if"
  "else"
] @keyword.conditional

[
  "{{"
  "{{-"
  "}}"
  "-}}"
] @punctuation.special

(javascript_tag
  "{{>" @punctuation.special)

"|>" @operator
