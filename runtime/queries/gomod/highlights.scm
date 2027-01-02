[
  "replace"
  "go"
  "toolchain"
  "exclude"
  "retract"
  "tool"
] @keyword

"require" @keyword.import

"module" @keyword.type

"=>" @punctuation.delimiter

(comment) @comment @spell

(module_path) @string.special.url

(tool) @string.special.url

[
  (version)
  (go_version)
  (toolchain_name)
] @string.special

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

"," @punctuation.delimiter
