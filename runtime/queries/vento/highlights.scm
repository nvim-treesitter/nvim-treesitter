(comment) @comment @spell

(comment_tag) @comment

[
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
  "layout"
  "/layout"
  "from"
] @keyword.import

[
  "async"
  "await"
] @keyword.coroutine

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
