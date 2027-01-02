program foobar;
// ^ @keyword.type

var
// <- @keyword
  foo: bar;
// ^ @variable
//     ^ @type
  foo: foo.bar<t>;
// ^ @variable
//     ^ @type
//         ^ @type
//             ^ @type
begin
// ^ @keyword
  foo := bar;
// ^ @variable
//       ^ @variable
  foo;
// ^ @function.call
  foo();
// ^ @function.call
  foo(bar(xyz));
// ^ @function.call
//    ^ @function.call
//        ^ @variable
  xx + yy;
// ^ @variable
//     ^ @variable
  xx := y + z + func(a, b, c);
// ^ @variable
//      ^ @variable
//          ^ @variable
//              ^ @function.call
//                   ^ @variable
//                      ^ @variable
//                         ^ @variable
end.
// <- @keyword
