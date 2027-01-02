open Printf
(* <- @keyword.import *)
(*   ^^^^^^ @module *)

module Shape = struct
(* <- @keyword.type *)
(*     ^^^^^ @module *)
(*           ^ @operator *)
(*             ^^^^^^ @keyword.type *)
  type t = Circle of float | Empty
(*^^^^ @keyword.type *)
(*     ^ @type *)
(*         ^^^^^^ @constructor *)
(*                ^^ @keyword *)
(*                   ^^^^^ @type.builtin *)
end

exception Bad of string
(* <- @keyword.exception *)
(*        ^^^ @constructor *)
(*               ^^^^^^ @type.builtin *)

let rec add ?(n = 1) x = function
(* <- @keyword *)
(*  ^^^ @keyword.modifier *)
(*      ^^^ @function *)
(*            ^ @variable.parameter *)
(*                   ^ @variable.parameter *)
(*                       ^^^^^^^^ @keyword.function *)
(*                ^ @number *)
  | Shape.Empty when true -> x +. 1.5
(*        ^^^^^ @constructor *)
(*              ^^^^ @keyword.conditional *)
(*                   ^^^^ @boolean *)
(*                             ^^ @operator *)
(*                                ^^^ @number *)
  | _ -> if n > 1 then raise (Bad "a\n") else x
(*  ^ @character.special *)
(*       ^^ @keyword.conditional *)
(*                     ^^^^^ @function.builtin *)
(*                                ^^ @string *)
(*                                  ^^ @string.escape *)

let () =
  for i = 0 to 3 do
(*^^^ @keyword.repeat *)
(*          ^^ @keyword.repeat *)
(*               ^^ @keyword.repeat *)
    printf "%d %c" i 'c'
(*  ^^^^^^ @function.call *)
(*          ^^ @string.special *)
(*                   ^^^ @character *)
  done
(*^^^^ @keyword.repeat *)
