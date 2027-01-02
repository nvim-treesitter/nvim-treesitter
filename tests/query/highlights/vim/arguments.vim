hi! def link Foo Bar
" <- @keyword
" ^ @punctuation.special
"   ^^^ @keyword.modifier
"       ^^^^ @keyword
"            ^^^ @type
"                ^^^ @type

hi Foo guifg=#ff0000 gui=NONE
"  ^^^ @type
"      ^^^^^ @property
"           ^ @operator
"            ^^^^^^^ @constant
"                    ^^^ @property

setlocal nowrap ts=8 path+=a
" <- @keyword
"        ^^^^^^ @variable.builtin
"               ^^ @variable.builtin
"                 ^ @operator
"                  ^ @number
"                        ^^ @operator

set ts& nu! ic? tw< sw&vim
"   ^^ @variable.builtin
"     ^ @operator
"         ^ @operator
"             ^ @operator
"                 ^ @operator
"                     ^^^^ @operator

echohl WarningMsg
" <- @keyword
"      ^^^^^^^^^^ @type

setlocal foldexpr=MyFold(v:lnum)
"        ^^^^^^^^ @variable.builtin
"                ^ @operator
"                 ^^^^^^ @function.call
"                       ^ @punctuation.bracket

set tagfunc=Foo opfunc=s:Bar
"           ^^^ @function
"                      ^^ @module
"                        ^^^ @function

set stl=%f%{Foo()}%m tal=%!Bar()
"       ^^ @string
"         ^^ @punctuation.special
"           ^^^ @function.call
"                ^ @punctuation.special
"                 ^^ @string
"                        ^^ @punctuation.special
"                          ^^^ @function.call

%s/foo\(\d\+\)/bar\1/ge
" <- @constant
"^ @keyword
"  ^^^^^^^^^^ @string.regexp
"              ^^^^^ @string
"                    ^^ @character.special

syn keyword cType int contained nextgroup=cFoo,@cBar
" <- @keyword
"   ^^^^^^^ @keyword
"           ^^^^^ @type
"                 ^^^ @string
"                     ^^^^^^^^^ @property
"                               ^^^^^^^^^ @property
"                                         ^^^^ @type
"                                             ^ @punctuation.delimiter
"                                              ^^^^^ @type

syn region cString start=+"+ end=+"+me=e-1 keepend
"   ^^^^^^ @keyword
"                  ^^^^^ @property
"                         ^ @string.regexp
"                                   ^^^^^^ @string.special
"                                          ^^^^^^^ @property

syn sync minlines=50
"   ^^^^ @keyword
"        ^^^^^^^^ @property
"                 ^^ @number

nnoremap <silent> <Leader>x :call Foo()<CR>
" <- @keyword
"        ^^^^^^^^ @keyword.modifier
"                 ^^^^^^^^ @character.special
"                                      ^^^^ @character.special

an 10.320 &File.&Open<Tab>:e :e<CR>
" <- @keyword
"  ^^^^^^ @number
"                    ^^^^^ @character.special

autocmd! MyGroup BufRead,BufNewFile *.txt ++once echo 1
" <- @keyword
"        ^^^^^^^ @module
"                ^^^^^^^ @constant
"                        ^^^^^^^^^^ @constant
"                                   ^^^^^ @string.special
"                                         ^^^^^^ @keyword.modifier
"                                                ^^^^ @keyword

command! -nargs=1 Foo echo <args>
" <- @keyword.function
"        ^^^^^^ @property
"              ^ @operator
"               ^ @constant
"                 ^^^ @function.macro

edit ~/foo.vim
" <- @keyword
"    ^^^^^^^^^ @string.special.path
so foo.vim | ru! plugin/*.vim
" <- @keyword.import
"  ^^^^^^^ @string.special.path
"                ^^^^^^^^^^^^ @string.special.path

filetype plugin indent on
" <- @keyword
"        ^^^^^^^^^^^^^^^^ @keyword.modifier

augroup END
" <- @keyword
"       ^^^ @keyword.modifier

command! -bar Foo echo <q-args>
"                 ^^^^^^^^^^^^^ @string
