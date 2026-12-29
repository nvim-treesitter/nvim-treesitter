; Functions
(function) @function.call

; TeX primitives, as in \tex_hbox:D
((function) @function.builtin
  (#lua-match? @function.builtin ":D$"))

; Whatever takes a true or false branch, and the primitives for conditionals
((function) @keyword.conditional
  (#match? @keyword.conditional ":[A-Za-z]*[TF]$|^\\\\(if(_[a-z_]+)?|reverse_if|else|or|fi):"))

((function) @keyword.repeat
  (#match? @keyword.repeat
    "_(map|step)_([a-z]+_)?(function|inline|variable|tokens|break):|_(while|until)_do:|_do_(while|until):|^\\\\prg_break"))

((function) @keyword.return
  (#any-of? @keyword.return "\\prg_return_true:" "\\prg_return_false:"))

((function) @keyword.function
  (#match? @keyword.function "^\\\\(cs|prg)_(new|g?set)[_:]"))

((function) @_definition
  .
  (function) @function
  (#match? @_definition "^\\\\(cs|prg)_(new|g?set)[_:]"))

; Other commands
(command) @function.macro

; Variables
(variable) @variable

; Constants, quarks and scan marks
((variable) @constant
  (#lua-match? @constant "^\\[cqs]_"))

((variable) @boolean
  (#any-of? @boolean "\\c_true_bool" "\\c_false_bool"))

(parameter) @variable.parameter

; Keys, as in `name .tl_set:N = \l_module_name_tl`
(curly_group
  (word) @property
  .
  (property))

(property) @attribute

; Literals
(number) @number

[
  (space)
  (character)
] @character.special

; Not "/", which is mostly found in the names of keys and files
[
  "="
  "+"
  "-"
  "*"
  "<"
  ">"
  "|"
  "&"
  "!"
  "^"
] @operator

[
  ","
  ";"
] @punctuation.delimiter

[
  "{"
  "}"
  "["
  "]"
  "("
  ")"
] @punctuation.bracket

(line_comment) @comment @spell
