[
  "require"
  "replace"
  "go"
  "toolchain"
  "exclude"
  "retract"
] @keyword

"module" @keyword.type

"=>" @punctuation.delimiter

(comment) @comment @spell

(module_path) @string.special.url

(tool_directive) @keyword.directive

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
