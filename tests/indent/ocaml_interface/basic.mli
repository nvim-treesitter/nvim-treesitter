module Shape : sig
  type t = {
    x : int;
    y : int;
  }

  val area : t -> int
end

val add : int -> int
