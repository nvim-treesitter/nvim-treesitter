module Shape = struct
  type t = {
    x : int;
    y : int;
  }
end

let area x = match x with
  | 1 -> 2
  | _ -> 3

let () =
  for i = 0 to 3 do
    print_int i
  done;
  if true then
    print_int 1
  else
    print_int 2
