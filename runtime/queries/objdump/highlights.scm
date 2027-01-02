[
  (byte)
  (hexadecimal)
  (integer)
  (address)
  (section_address)
] @number

"Disassembly of section " @markup.heading

(identifier) @variable

(code_location
  (identifier) @function.call)

(header
  (identifier) @keyword)

(disassembly_section_label
  (identifier) @module)

(disassembly_section
  (identifier) @module)

[
  (file_offset)
  (discriminator)
] @variable.member

(file_path) @string.special.path

(instruction) @function.builtin

(bad_instruction) @comment.warning

(label) @label

[
  "<"
  ">"
  "("
  ")"
] @punctuation.bracket

"+" @operator

":" @punctuation.delimiter

(comment) @comment
