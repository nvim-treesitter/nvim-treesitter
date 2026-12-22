/-- A shape. -/
inductive Shape where
  | circle (radius : Nat)
  | square (side : Nat)
  deriving Repr

structure Point where
  x : Nat
  y : Nat := 0

def origin : Point := {
  x := 0
  y := 0
}

def names : List String := [
  "a",
  "b"
]

def pairs : Array (Nat × Nat) := #[
  (1, 2),
  (3, 4)
]

theorem add_comm_of_pos (a b : Nat)
    (_ : 0 < a) (_ : 0 < b) :
    a + b = b + a := by
  have h : a + b = b + a := by
    omega
  exact h

theorem or_swap' (p q : Prop) (h : p ∨ q) : q ∨ p := by
  cases h with
  | inl hp =>
    right
    exact hp
  | inr hq =>
    left
    exact hq

theorem both (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  constructor
  · exact hp
  · exact hq

def area (s : Shape) : Nat :=
  match s with
  | .circle r => 3 * r * r
  | .square a =>
    let b := a
    a * b

def count (xs : List Nat) : Nat := Id.run do
  let mut n := 0
  for x in xs do
    if x > 1 then
      n := n + 1
    else
      n := n + 2
  return n

def main : IO Unit := do
  let rec loop (n : Nat) : IO Unit := do
    match n with
    | 0 => return
    | n + 1 =>
      IO.println s!"{n}"
      loop n
  try
    loop 3
  catch e =>
    IO.eprintln e
  finally
    IO.println "done"

def total (xs : List Nat) : Nat :=
  go xs 0
where
  @[simp]
  go (ys : List Nat) (acc : Nat) : Nat :=
    match ys with
    | [] => acc
    | y :: ys => go ys (acc + y)

theorem not_not' (p : Prop) (h : ¬¬p) : p := by
  classical
  exact Decidable.of_not_not h
