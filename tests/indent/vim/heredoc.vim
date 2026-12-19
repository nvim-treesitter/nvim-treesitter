function! Foo() abort
  lua << EOF
  local t = {
    1,
  }
EOF
  return 1
endfunction
