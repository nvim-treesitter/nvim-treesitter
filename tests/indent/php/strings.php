<?php
function foo()
{
    $a = <<<EOF
      text $x
        more
      EOF;
    $b = <<<'EOF'
text
  more
EOF;
    $c = "a
  $x b
c";
    $d = 'a
      b';
    bar();
}
