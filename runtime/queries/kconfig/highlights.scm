[
  "source"
  "osource"
  "rsource"
  "orsource"
] @keyword.import

[
  "mainmenu"
  "config"
  "menuconfig"
  "choice"
  "endchoice"
  "comment"
  "menu"
  "endmenu"
  "prompt"
  "default"
  "range"
  "help"
  "select"
  "imply"
] @keyword

[
  (optional)
  (modules)
] @keyword.modifier

[
  "if"
  "endif"
  "depends on"
  "visible if"
] @keyword.conditional

[
  "||"
  "&&"
  "="
  "!="
  "<"
  ">"
  "<="
  ">="
  "!"
  ":="
  "+="
  "?="
] @operator

[
  "bool"
  "tristate"
  "int"
  "hex"
  "string"
  "def_bool"
  "def_tristate"
] @type.builtin

[
  "("
  ")"
] @punctuation.bracket

"," @punctuation.delimiter

(macro_variable
  [
    "$("
    ")"
  ] @punctuation.special)

(symbol) @variable

[
  (string)
  (macro_content)
  (text)
] @string

(help_text
  (text) @string.documentation)

(config
  name: (name
    (symbol) @constant))

(menuconfig
  name: (name
    (symbol) @constant))

(choice
  name: (name
    (symbol) @constant))

; Names can start with a digit (`64BIT`)
((symbol) @constant
  (#lua-match? @constant "^[A-Z%d_]+$"))

((symbol) @number
  (#lua-match? @number "^%-?%d+$"))

((symbol) @number
  (#lua-match? @number "^0[xX]%x+$"))

(mainmenu
  name: (string) @markup.heading)

(comment_entry
  name: (string) @markup.heading)

(menu
  name: (string) @markup.heading)

(comment) @comment @spell
