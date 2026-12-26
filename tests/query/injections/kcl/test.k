import regex

a = regex.match("abc", "^a+$")
#                       ^^^^ @regex
#                ^^^ !@regex
b = regex.compile("^b+$")
#                  ^^^^ @regex
