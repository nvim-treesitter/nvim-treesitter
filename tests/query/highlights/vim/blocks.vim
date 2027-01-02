if a
" <- @keyword.conditional
elseif b
" <- @keyword.conditional
el
" <- @keyword.conditional
endif
" <- @keyword.conditional

for x in y
" <- @keyword.repeat
"     ^^ @keyword.repeat
endfor
" <- @keyword.repeat

while a
" <- @keyword.repeat
endwhile
" <- @keyword.repeat

try
" <- @keyword.exception
catch /E\d\+/
" <- @keyword.exception
"      ^^^^^ @string.regexp
finally
" <- @keyword.exception
endtry
" <- @keyword.exception

function! s:Foo(a) abort
" <- @keyword.function
"           ^^^ @function
"                  ^^^^^ @keyword.modifier
endfunction
" <- @keyword.function

augroup Foo
" <- @keyword
"       ^^^ @module
augroup END
" <- @keyword
"       ^^^ @keyword

endif
" <- @keyword
