(module_path) @string.special.url

[
  (module_version)
  "alpha"
  "beta"
  "dev"
  "pre"
  "rc"
  "+incompatible"
  (hash_version)
  (hash)
] @string.special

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
