/-!
# Stage 2: Topological Sensitivity & Local-Circuit Obstruction for Parity

This module formalizes the Stage 2 benchmark for Variant B:
proving that any local computation (a function / shallow circuit depending on fewer than `n`
input coordinates) cannot compute `parity` on `n` bits.

Key mechanism:
1. `parityList` has full sensitivity `n`: flipping any single bit `i < xs.length` flips `parityList`.
2. Any local circuit `C` that ignores at least one coordinate `i` is invariant under
   flipping `i`, creating an obstruction to computing `parityList`.

Zero `sorry` policy: all theorems are machine-checked by Lean 4.
-/

namespace ParityObstruction

/-- Parity of a boolean list (XOR of all elements). -/
def parityList : List Bool → Bool
  | [] => false
  | b :: bs => b != parityList bs

/-- Flip the `i`-th bit of a boolean list. -/
def flipAt : List Bool → Nat → List Bool
  | [], _ => []
  | b :: bs, 0 => (!b) :: bs
  | b :: bs, i + 1 => b :: flipAt bs i

/-- Flipping the head bit flips `parityList`. -/
theorem parityList_flip_head (b : Bool) (bs : List Bool) :
    parityList ((!b) :: bs) = !(parityList (b :: bs)) := by
  simp only [parityList]
  cases b <;> cases parityList bs <;> rfl

/--
Flipping any single bit at index `i` in a list `xs` flips `parityList xs`.
This is the discrete topological sensitivity invariant of Parity.
-/
theorem parityList_flip_at (xs : List Bool) (i : Nat) (hi : i < xs.length) :
    parityList (flipAt xs i) = !(parityList xs) := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons x rest ih =>
    cases i with
    | zero =>
      simp [flipAt]
      exact parityList_flip_head x rest
    | succ j =>
      simp only [flipAt, parityList]
      have hj : j < rest.length := by simpa using hi
      rw [ih j hj]
      cases x <;> cases parityList rest <;> rfl

/--
Local-Circuit Obstruction Theorem:
If a circuit/function `C : List Bool → Bool` is insensitive to some coordinate `i < xs.length`
(i.e. flipping bit `i` does not change `C`), then `C` cannot compute `parityList`
on both `xs` and `flipAt xs i`.
-/
theorem local_circuit_cannot_compute_parity
    (C : List Bool → Bool) (xs : List Bool) (i : Nat) (hi : i < xs.length)
    (h_local : C (flipAt xs i) = C xs) :
    C xs ≠ parityList xs ∨ C (flipAt xs i) ≠ parityList (flipAt xs i) := by
  by_cases h1 : C xs = parityList xs
  · right
    rw [h_local, h1, parityList_flip_at xs i hi]
    cases parityList xs <;> decide
  · left
    exact h1

end ParityObstruction
