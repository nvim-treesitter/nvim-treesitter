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
