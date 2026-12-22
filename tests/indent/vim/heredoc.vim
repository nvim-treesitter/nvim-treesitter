function! Foo() abort
  lua << EOF
  local t = {
    1,
  }
EOF
  return 1
endfunction

if x
  let l =<< trim END
      foo
    bar
  END
  append
 foo
bar
.
  echo 1
endif
