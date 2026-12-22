set title "Plot\n"
# <- @keyword
#         ^^^^^ @string
#              ^^ @string.escape
add(x) = sin(x) + 1.5
# <- @function
#        ^^^ @function.builtin
#               ^ @operator
#                 ^^^ @number
num = 10
# <- @variable
#     ^^ @number
if (num > 1) {
# <- @keyword.conditional
#       ^ @operator
  print "a", num
# ^^^^^ @keyword
}
do for [i=1:3] {
# <- @keyword.repeat
#  ^^^ @keyword.repeat
  plot "data.txt" using 1:2 with lines
# ^^^^ @keyword
#      ^^^^^^^^^^ @string
#                 ^^^^^ @property
#                           ^^^^ @property
}
