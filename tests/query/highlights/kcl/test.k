import regex as re
# <- @keyword.import
#            ^^ @keyword.import

schema Person(Base):
# <- @keyword.type
#      ^^^^^^ @type
#             ^^^^ @type
    name: str = "x"
#         ^^^ @type.builtin
#               ^^^ @string
    age?: int
#         ^^^ @type.builtin
    check:
        age > 0 if age, "bad"

add = lambda a: int, b: int -> int {
#     ^^^^^^ @keyword.function
#            ^ @variable.parameter
#                           ^^ @punctuation.delimiter
    a + b
#     ^ @operator
}

items = [i for i in range(10) if i > 1.5 and True]
#          ^^^ @keyword.repeat
#                   ^^^^^ @function.call
#                                    ^^^ @number.float
#                                        ^^^ @keyword.operator
#                                            ^^^^ @boolean
person = Person {name = None}
#        ^^^^^^ @type
#                       ^^^^ @constant.builtin
