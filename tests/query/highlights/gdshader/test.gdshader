shader_type spatial;

render_mode unshaded, wireframe;
// <- @keyword
//          ^^^^^^^^ @constant.builtin
//                    ^^^^^^^^^ @constant.builtin

/** My Doc comment*/
//^^^^^^^^^^^^^^^^^^ @comment.documentation
uniform float MY_VALUE: interesting_hint = 1.0;
//<- @keyword.modifier
//      ^^^^^ type.builtin
//            ^^^^^^^^ constant
//                    ^ @punctuation.delimiter
//                      ^^^^^^^^^^^^^^^^ @attribute
//                                       ^ @operator
//                                         ^^^ @number.float
//                                            ^ punctuation.delimiter

void vertex() {
// <- type.builtin
//   ^^^^^^ @function
  do {} while (123< 2231);
//^^ keyword.repeat
//      ^^^^^ keyword.repeat
}
