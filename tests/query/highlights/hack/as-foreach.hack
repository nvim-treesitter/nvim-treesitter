foreach (($array as vec[]) as $item) {}
// ^ @keyword.repeat
//                   ^ @type
//               ^ @keyword.operator
//                         ^ @keyword.repeat

# Our expectation test for the code below intentionally includes an ERROR.
foreach ($array as vec[] as $item) {}
