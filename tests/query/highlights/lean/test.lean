module
-- <- @keyword.type

public import Init.Data.List.Basic
-- <- @keyword.modifier
--     ^^^^^^ @keyword.import
--            ^^^^^^^^^^^^^^^^^^^^ @module

/-- A shape. -/
-- <- @comment.documentation
inductive Shape where
-- <- @keyword.type
--        ^^^^^ @type.definition
--              ^^^^^ @keyword
  | circle (radius : Nat)
--^ @punctuation.delimiter
--  ^^^^^^ @constructor
--         ^ @punctuation.bracket
--          ^^^^^^ @variable.parameter
--                 ^ @punctuation.delimiter
--                   ^^^ @type
  | empty
  deriving Repr
--^^^^^^^^ @keyword
--         ^^^^ @type

structure Point (A : Type u) where
-- <- @keyword.type
--        ^^^^^ @type.definition
--               ^ @variable.parameter
--                   ^^^^ @type.builtin
--                        ^ @type
  x : A
--^ @variable.member
--    ^ @type
  y : List A := []
--    ^^^^ @type
--           ^^ @operator

namespace Shape
-- <- @keyword.type
--        ^^^^^ @module

@[simp] def area : Shape → Nat
-- <- @punctuation.bracket
--^^^^ @attribute
--      ^^^ @keyword.function
--          ^^^^ @function
--                       ^ @punctuation.delimiter
  | .circle r => 3 * r ^ 2
--   ^^^^^^ @constructor
--            ^^ @punctuation.delimiter
--               ^ @number
--                 ^ @operator
  | .empty => 0

theorem area_empty (h : True) : area .empty = 0 := by
-- <- @keyword.function
--      ^^^^^^^^^^ @function
--                      ^^^^ @type.builtin
--                                              ^^ @operator
--                                                 ^^ @keyword
  cases h with
--^^^^^ @keyword.conditional
--        ^^^^ @keyword
  | intro => simp [area]
--           ^^^^ @function.call

end Shape
-- <- @keyword
--  ^^^^^ @module

private def sum (xs : Array Nat) : IO Nat := do
-- <- @keyword.modifier
--      ^^^ @keyword.function
--                    ^^^^^ @type
--                                           ^^ @keyword
  let mut total := 0
--^^^ @keyword
--    ^^^ @keyword.modifier
--        ^^^^^ @variable
  for x in xs do
--^^^ @keyword.repeat
--      ^^ @keyword.repeat
    if x == 1 then continue else total := total + x
--  ^^ @keyword.conditional
--            ^^^^ @keyword.conditional
--                 ^^^^^^^^ @keyword.repeat
--                          ^^^^ @keyword.conditional
  let line ← (<- IO.getStdin).getLine
--         ^ @operator
  let stdin <- IO.getStdin
--          ^^ @operator
--             ^^^^^^^^^^^ @variable
  let n := (some line).get!.length
--                     ^^^^ @variable.member
  IO.println s!"{line}\n"
--^^^^^^^^^^ @function.call
--              ^ @punctuation.special
--               ^^^^ @variable
--                    ^^ @string.escape
  return total
--^^^^^^ @keyword.return

def first (xs : List Nat) (h : 0 < xs.length) : Nat :=
  let ys := (xs.map fun x => x + 1).append [1]
--                  ^^^ @keyword.function
--                                  ^^^^^^ @function.method.call
  have _ := ys |>.map (· + 1)
--^^^^ @keyword
--     ^ @character.special
--                ^^^ @function.method.call
--                     ^ @variable.parameter.builtin
  xs[0]'h
--  ^ @punctuation.bracket
--     ^ @punctuation.bracket

#check first
-- <- @keyword.debug
