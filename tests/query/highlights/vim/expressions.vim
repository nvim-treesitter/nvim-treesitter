let s:var = g:dict.key + len("str") - 1.5
" <- @keyword
"   ^^ @module
"     ^^^ @variable
"         ^ @operator
"           ^^ @module
"             ^^^^ @variable
"                  ^^^ @variable.member
"                      ^ @operator
"                        ^^^ @function.call
"                            ^^^^^ @string
"                                   ^ @operator
"                                     ^^^ @number.float

function! s:Foo(arg, ...) abort
"         ^^ @module
"           ^^^ @function
"               ^^^ @variable.parameter
"                    ^^^ @punctuation.special
"                         ^^^^^ @keyword.modifier

echo list->map({_, v -> v * 2}) &sw $HOME @a
"          ^^^ @function.method.call
"              ^ @punctuation.bracket
"               ^ @variable.parameter
"                  ^ @variable.parameter
"        ^^ @punctuation.delimiter
"                    ^^ @punctuation.delimiter
"                               ^^^ @variable.builtin
"                                   ^^^^^ @variable.builtin
"                                         ^^ @variable.builtin

echo x ? 1 : 0x1F
"      ^ @keyword.conditional.ternary
"        ^ @number
"            ^^^^ @number

let x = FOO is v:true ? d.key : v:null
"       ^^^ @constant
"           ^^ @keyword.operator
"                        ^ @punctuation.delimiter
"                         ^^^ @variable.member

echo _MAX_SIZE T
"    ^^^^^^^^^ @constant
"              ^ @variable

echo d.len() list->Foo()
"      ^^^ @function.method.call
"                  ^^^ @function.method.call

function d.foo()
"          ^^^ @function.method
endfunction

function Bar(a = 1)
"              ^ @operator
endfunction
