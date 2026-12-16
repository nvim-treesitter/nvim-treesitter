function! Foo() abort
  let d = {
        \ 'a': 1,
        \ 'b': 2,
        \ }
  call Bar(1,
        \ 2)
  let l = [
      \ 1,
      \ ]
  return d
endfunction

let x = 1
      \ + 2
if x &&
      \ y
  echo 1
elseif x
      \ || foo(1,
      \   2)
  echo 2
endif
function! Bar(a,
      \ b) abort
  autocmd BufRead *
        \ if a:a |
        \   echo 1 |
        \ endif
  syntax match Foo /x/
        \ contained
        "\ comment
        \ skipwhite
  Plug 'foo', {
        \ 'do': 'make',
        \ }
  for i in [1,
        \ 2]
    echo i
  endfor
endfunction
