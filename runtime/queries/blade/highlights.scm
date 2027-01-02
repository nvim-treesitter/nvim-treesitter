; inherits: html

[
  (directive)
  (directive_start)
  (directive_end)
] @tag

[
  "("
  ")"
] @punctuation.bracket

[
  (php_tag)
  (php_end_tag)
  "{{"
  "}}"
  "{!!"
  "!!}"
] @punctuation.special
