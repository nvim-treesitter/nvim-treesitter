(module_path) @string.special.url

[
  (module_version)
  "alpha"
  "beta"
  "dev"
  "pre"
  "rc"
  "+incompatible"
] @string.special

(hash_version) @attribute

(hash) @string.special.symbol

[
  (number)
  (number_with_decimal)
  (hex_number)
] @number

(checksum
  "go.mod" @string)

[
  ":"
  "."
  "-"
  "/"
] @punctuation.delimiter
