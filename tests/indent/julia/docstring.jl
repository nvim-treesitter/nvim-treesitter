"""
    foo(x)

Text

- a
  b

```julia
if a
  b
end
```
"""
function foo(x)
    a = """
      text $x
        more
    """
    b = r"""
      a
    """
    bar()
end
