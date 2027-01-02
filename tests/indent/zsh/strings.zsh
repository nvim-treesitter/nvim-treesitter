foo() {
  cat <<EOF
text $x
    more
EOF
  echo 'a
b
    c'
  x="$(
    bar
  )"
}
