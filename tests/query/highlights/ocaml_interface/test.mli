open Printf
(* <- @keyword.import *)
(*   ^^^^^^ @module *)

module Shape : sig
(* <- @keyword.type *)
(*     ^^^^^ @module *)
(*             ^^^ @keyword *)
  type t = Circle of float
(*^^^^ @keyword.type *)
(*     ^ @type *)
(*         ^^^^^^ @constructor *)
(*                   ^^^^^ @type.builtin *)
end

exception Bad of string
(* <- @keyword.exception *)
(*        ^^^ @constructor *)

val add : ?n:int -> 'a list -> Shape.t
(* <- @keyword *)
(*  ^^^ @function *)
(*         ^ @label *)
(*           ^^^ @type.builtin *)
