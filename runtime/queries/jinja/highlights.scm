; inherits: jinja_inline

[
  "{{"
  "{{-"
  "{{+"
  "+}}"
  "-}}"
  "}}"
  "{%"
  "{%-"
  "{%+"
  "+%}"
  "-%}"
  "%}"
] @punctuation.special

; TODO: only match raw
(raw_start) @keyword
