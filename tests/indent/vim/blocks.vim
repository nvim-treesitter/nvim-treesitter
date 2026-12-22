function! Foo(a, b) abort
  let x = 1
  if a:a
    echo 1
  elseif a:b
    echo 2
  else
    echo 3
  endif
  for i in range(3)
    echo i
  endfor
  while x < 3
    let x += 1
  endwhile
  try
    call Bar()
  catch /E/
    echo 'e'
  finally
    echo 'f'
  endtry
  return x
endfunction

if 1 | echo 1 | endif
echo 2

augroup foo
  autocmd!
  if x
    autocmd BufRead * echo 1
  endif
augroup END
echo 3
