def maximum (n : Nat) (k : Nat) : Nat :=
  if (n > k) then
    n
  else k

def maximumAlt : Nat -> Nat -> Nat :=
  λ k => λ n =>
  if (k < n) then
    n
  else k

-- #check (muximum)

example : Nat -> Nat -> Nat := maximum

example : Nat -> Nat -> Nat := maximumAlt

def joinStringsWith : String -> String -> String -> String :=
  λ sec => λ fst => λ third => String.append fst (String.append sec third)
  -- fst |>.push

-- #eval joinStringsWith ", " "one" "and another"

-- #check joinStringsWith ", "

-- def joinStringsWith2 : String -> String -> String -> String := ((·, ·).swap.flatten ++ ·)
-- set_option trace.Meta.synthInstance true in
-- def joinStringsWith2 : String -> String -> String -> String :=
  -- (·, ·)
  -- (·, ·)の結果をswap→(·, ·)の中身をswap
  -- String.prepend ((·, ·)の結果をswap) ·
  -- sorry
-- ([·, ·, ·].sum)
-- #check (·)
-- #check ((·, ·))
example : String -> String -> (String × String) := (·, ·)
-- example : String -> String -> (String × String) := (·, ·).swap
def forAboveExample1 : String -> String -> (String × String) := (·, ·)

def the (α : Sort u) (x : α) : α := x
-- #check Setoid Nat
  -- Setoid Nat : Type
  -- Type := Type 0 : Type 1
-- #eval ("fst", "snd", "third").swap
-- #eval ("fst", "snd", "third")
-- #eval ["fst", "snd", "third"].tail

-- #eval Prod.swap ("fst", "snd")
-- #eval Prod.swap ("fst", "snd", "third")
-- #eval ("fst", "snd", "third").swap.swap
-- #eval ("fst", "snd", "third") |>.swap |>.swap

-- def joinStringsWith3 : String -> String -> String -> String := ((·×·×·).swap\·)
-- def joinStringsWith3 : String -> String -> String -> String := ((· ⊕ ·).swap (·))
-- #eval joinStringsWith2 ", " "one" "and another"
-- #eval ("a", "b")

-- Define a function volume with type Nat → Nat → Nat → Nat that computes the volume of a rectangular prism with the given height, width, and depth.
def volume (height : Nat) (width : Nat) (depth : Nat) : Nat := height * width * depth

def spaceBetween (before : String) (after : String) : String :=
  String.append before (String.append " " after)

-- #check muximum (11 * 2) (4 * 5)
-- def m : 33 := muximum (11 * 3) (4 * 5)
