POST https://example.org/api/{{id}}
# <- @type.builtin
#    ^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.url
#                              ^^ @variable
Content-Type: application/json
# <- @property
[Options]
#^^^^^^^ @markup.heading
retry: 3
#      ^ @number
insecure: true
#         ^^^^ @boolean

HTTP 200
# <- @string.special
#    ^^^ @number
[Asserts]
jsonpath "$.name" == "x"
# <- @function.builtin
#        ^^^^^^^^ @string
#                 ^^ @operator
duration < 1.5
# <- @function.builtin
