(symbol) @variable

(label
  name: (symbol) @label)

(instruction_mnemonic) @function.builtin

[
  (directive_mnemonic)
  (control_mnemonic)
] @keyword.directive

(include
  (directive_mnemonic) @keyword.import)

(include_bin
  (directive_mnemonic) @keyword.import)

(include_dir
  (directive_mnemonic) @keyword.import)

(size) @attribute

(macro_definition
  name: (symbol) @function.macro)

(macro_call
  name: (symbol) @function.macro)

(string_literal) @string

(path) @string.special.path

[
  (decimal_literal)
  (hexadecimal_literal)
  (octal_literal)
  (binary_literal)
] @number

[
  (reptn)
  (carg)
  (narg)
  (macro_arg)
  (address_register)
  (data_register)
  (float_register)
  (named_register)
] @variable.builtin

(macro_definition
  (control_mnemonic) @keyword.directive.define)

(comment) @comment @spell

[
  (operator)
  "="
] @operator

"#" @punctuation.special

[
  "."
  ","
  "/"
  "-"
] @punctuation.delimiter

[
  "("
  ")"
  ")+"
] @punctuation.bracket

(section
  name: (symbol) @module)
