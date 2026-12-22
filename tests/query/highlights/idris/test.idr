module Main
-- <- @keyword.type
--     ^^^^ @module

import Data.List
-- <- @keyword.import

data Shape = Circle Double | Empty
-- <- @keyword.type
--   ^^^^^ @type
--                         ^ @operator

add : Int -> Int -> Int
-- <- @function
--  ^ @punctuation.delimiter
--        ^^ @punctuation.delimiter
add x y = if x > 1 then x else y
-- <- @function
--        ^^ @keyword.conditional
--             ^ @operator
--               ^ @number
--                 ^^^^ @keyword.conditional

main : IO ()
main = do
--     ^^ @keyword.operator
  putStrLn "a\n"
--         ^^^^^ @string

sign : Int -> Char
sign x = case x of
--       ^^^^ @keyword.conditional
--              ^^ @keyword.conditional
  0 => 'z'
--  ^^ @punctuation.delimiter
--     ^^^ @character
  _ => let c = 'c' in c
--^ @operator
--     ^^^ @keyword
--                 ^^ @keyword
