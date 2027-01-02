sub foo {
    my $x = <<"EOF";
text $y
    more
EOF
    my $z = <<~EOF;
      text
        more
      EOF
    bar();
}
