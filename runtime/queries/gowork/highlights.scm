[
  "replace"
  "go"
] @keyword

"use" @keyword.import

"=>" @punctuation.delimiter

(comment) @comment @spell

[
  (version)
  (go_version)
] @string.special
