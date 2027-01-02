%include "lib.liq"
# <- @keyword.import
#        ^^^^^^^^^ @string

let limit = 10
# <- @keyword
#   ^^^^^ @variable
#         ^ @operator
#           ^^ @number

def add(~gain=1.5, x) =
# <- @keyword.function
#   ^^^ @function
#       ^ @punctuation.special
#                  ^ @variable.parameter
#             ^^^ @number.float
  if x > 1 and true then
# ^^ @keyword.conditional
#      ^ @operator
#          ^^^ @keyword.operator
#              ^^^^ @boolean
#                   ^^^^ @keyword.conditional
    print("a\n")
#   ^^^^^ @function.call
#         ^^ @string
#           ^^ @string.escape
  else
# ^^^^ @keyword.conditional
    ignore(x)
  end
# ^^^ @keyword.conditional
end

s = sine(440.)
# <- @variable
#   ^^^^ @function.call
output.pulseaudio(s)
#      ^^^^^^^^^^ @function.method.call
