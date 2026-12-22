foo() {
    cat <<EOF
text $x
    more
$x
EOF
    awk '
      { print }
  ' file
    echo "a
b $x
  c"
    x="$(
        bar
    )"
    echo "$(bar) a
  b
c"
}
