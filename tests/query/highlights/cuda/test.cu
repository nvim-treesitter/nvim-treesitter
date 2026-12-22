#include <stdio.h>
// <- @keyword.import
//       ^^^^^^^^^ @string

__global__ void add(__restrict__ int *a, int n) {
// <- @keyword.modifier
//         ^^^^ @type.builtin
//              ^^^ @function
//                                    ^ @variable.parameter
  int i = threadIdx.x;
//^^^ @type.builtin
//                  ^ @variable.member
  if (i < n) {
//^^ @keyword.conditional
//      ^ @operator
    a[i] += 1;
//       ^^ @operator
//          ^ @number
  }
}

int main() {
  add<<<1, 256>>>(nullptr, 3);
//^^^ @function.call
//   ^^^ @punctuation.bracket
//         ^^^ @number
//                ^^^^^^^ @constant.builtin
  return 0;
//^^^^^^ @keyword.return
}
