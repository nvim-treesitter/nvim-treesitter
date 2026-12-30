; Functions
(function) @function.call

; TeX primitives, as in \tex_hbox:D
((function) @function.builtin
  (#lua-match? @function.builtin ":D$"))

; Whatever takes a true or false branch
((function) @keyword.conditional
  (#lua-match? @keyword.conditional ":%a*[TF]$"))

; Primitives for conditionals, as in \if_int_compare:w
((function) @keyword.conditional
  (#lua-match? @keyword.conditional "^\\if[%l_]*:"))

; Case functions without branches, as in \str_case:nn, but not \str_lower_case:n
((function) @keyword.conditional
  (#lua-match? @keyword.conditional "^\\%l+_case:"))

((function) @keyword.conditional
  (#any-of? @keyword.conditional
    "\\reverse_if:N" "\\else:" "\\or:" "\\fi:" "\\str_case_e:nn" "\\token_case_catcode:Nn"
    "\\token_case_charcode:Nn" "\\token_case_meaning:Nn" "\\regex_match_case:nn"
    "\\regex_replace_case_once:nN" "\\regex_replace_case_all:nN"))

; NOTE: This uses #match? because Lua patterns need one pattern per alternative
; and still match functions that are not loops.
((function) @keyword.repeat
  (#match? @keyword.repeat
    "_(map|step)_([a-z]+_)?(function|inline|variable|tokens|break):|_(while|until)_do:|_do_(while|until):|^\\\\prg_break"))

((function) @keyword.return
  (#any-of? @keyword.return "\\prg_return_true:" "\\prg_return_false:"))

; \cs_new, \cs_set, \cs_gset, and the same for \prg
((function) @keyword.function
  (#lua-match? @keyword.function "^\\[cp][sr]g?_g?[ns]e[wt][_:]"))

((function) @_definition
  .
  (function) @function
  (#lua-match? @_definition "^\\[cp][sr]g?_g?[ns]e[wt][_:]"))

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

((number) @number.float
  (#lua-match? @number.float "%."))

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
