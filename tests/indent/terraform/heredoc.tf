resource "a" "b" {
  c = <<-EOF
      text ${d}
        more
  EOF
  e = <<EOF
text
  more
EOF
  f = 1
}
