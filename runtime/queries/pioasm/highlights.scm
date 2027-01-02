[
  (line_comment)
  (block_comment)
] @comment @spell

(label_decl) @label

(string) @string

(instruction
  opcode: _ @function.builtin)

"null" @constant.builtin

[
  "x"
  "y"
  "isr"
  "osr"
  "osre"
  "pc"
  "pins"
  "exec"
  "status"
] @variable.builtin

(wait_source
  [
    "irq"
    "gpio"
    "pin"
  ] @constant.builtin)

(out_target
  "pindirs" @variable.builtin)

(set_target
  "pindirs" @variable.builtin)

(directive
  "pindirs" @keyword.modifier)

(condition
  [
    "--"
    "!="
  ] @operator)

(expression
  [
    "+"
    "-"
    "*"
    "/"
    "|"
    "&"
    "^"
    "::"
  ] @operator)

(not) @operator

[
  (optional)
  (irq_modifiers)
  "block"
  "noblock"
  "rel"
] @keyword.modifier

[
  "iffull"
  "ifempty"
] @keyword.conditional

"public" @keyword.modifier

(integer) @number

(directive
  (identifier) @variable)

(directive
  (symbol_def
    (identifier) @variable))

(value
  (identifier) @variable)

(directive
  directive: _ @keyword.directive)

(directive
  directive: ".define" @keyword.directive.define)
