<p class="a">Text</p>
<!-- <- @html -->
<!-- ^ @html -->
<?php
echo strlen("a");
//   ^^^^^^ !@html
preg_match('/^a+$/', $x);
//            ^^^ @regex
?>
