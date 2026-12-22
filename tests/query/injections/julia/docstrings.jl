"doc" foo
# ^ @markdown
"doc" foo(x)
# ^ @markdown

@doc "doc" foo
#     ^ @markdown
@doc "doc" foo(x)
#     ^ @markdown
@doc("doc", foo)
#     ^ @markdown

f("text", x)
#   ^ @!markdown
f("text", g(x))
#   ^ @!markdown
f("text", -1)
#   ^ @!markdown
["text", x]
#   ^ @!markdown
@test_throws "text" f(x)
#              ^ @!markdown
