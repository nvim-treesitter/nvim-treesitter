silent! 1,5normal! gg
" <- @keyword.modifier
"     ^ @punctuation.special
"       ^^^ @constant
"          ^^^^^^ @keyword
"                ^ @punctuation.special

Plug 'a/b'
" <- @function.macro

g/pat/d | redraw " comment
" <- @keyword
" ^^^ @string.regexp
"     ^ @keyword
"       ^ @punctuation.delimiter
"         ^^^^^^ @keyword
"                ^^^^^^^^^ @comment

return x
" <- @keyword.return
throw "x"
" <- @keyword.exception
continue
" <- @keyword.repeat
brea
" <- @keyword.repeat
set ts=8
"      ^ @number

normal! ggVG
" <- @keyword
"       ^^^^ @constant

colorscheme default
"           ^^^^^^^ @string

:echo {'a': 1}
" <- @punctuation.delimiter
"^^^^ @keyword
"         ^ @punctuation.delimiter
:set path:a
"^^^ @keyword
"        ^ @operator
