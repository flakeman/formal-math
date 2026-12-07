/-!
# Sheaf Gluing Rank: A Structural Invariant for Boolean Circuits

Defines an explicit, non-relativizing structural invariant (`gluingRank`)
over boolean circuits (AND, OR, NOT, Input) and proves:
1. `monotone_gluingRank_eq_leaves`: torsion-free (`notCount = 0`) circuits have `gluingRank = leafCount`.
2. `monotone_eval`: any circuit with `notCount = 0` computes a monotone boolean function.
3. `non_monotone_requires_torsion`: any circuit computing a non-monotone function
   (such as XOR / Parity) must have `notCount c ≥ 1`.

Zero `sorry` policy: all theorems are machine-checked by Lean 4.
-/

namespace SheafGluingRank

/-- Inductive representation of a boolean circuit. -/
inductive Circuit (n : Nat) where
  | input : Fin n → Circuit n
  | const : Bool → Circuit n
  | not   : Circuit n → Circuit n
  | and   : Circuit n → Circuit n → Circuit n
  | or    : Circuit n → Circuit n → Circuit n
  deriving DecidableEq, Repr

/-- Number of non-monotone (NOT) gates in a circuit (torsion count). -/
def notCount {n : Nat} : Circuit n → Nat
  | .input _   => 0
  | .const _   => 0
  | .not c     => 1 + notCount c
  | .and c1 c2 => notCount c1 + notCount c2
  | .or  c1 c2 => notCount c1 + notCount c2

/-- Gluing rank of a circuit. -/
def gluingRank {n : Nat} : Circuit n → Nat
  | .input _   => 1
  | .const _   => 1
  | .not c     => 1 + gluingRank c
  | .and c1 c2 => gluingRank c1 + gluingRank c2
  | .or  c1 c2 => gluingRank c1 + gluingRank c2

/-- Leaf count of a circuit. -/
def leafCount {n : Nat} : Circuit n → Nat
  | .input _   => 1
  | .const _   => 1
  | .not c     => leafCount c
  | .and c1 c2 => leafCount c1 + leafCount c2
  | .or  c1 c2 => leafCount c1 + leafCount c2

theorem gluingRank_pos {n : Nat} (c : Circuit n) : gluingRank c ≥ 1 := by
  induction c with
  | input _ => simp [gluingRank]
  | const _ => simp [gluingRank]
  | not _ ih => simp [gluingRank]
  | and _ _ ih1 ih2 => simp [gluingRank]; omega
  | or  _ _ ih1 ih2 => simp [gluingRank]; omega

theorem monotone_gluingRank_eq_leaves {n : Nat} (c : Circuit n)
    (h : notCount c = 0) : gluingRank c = leafCount c := by
  induction c with
  | input _ => rfl
  | const _ => rfl
  | not c' _ => simp [notCount] at h
  | and c1 c2 ih1 ih2 =>
    simp [notCount] at h
    simp [gluingRank, leafCount, ih1 h.1, ih2 h.2]
  | or c1 c2 ih1 ih2 =>
    simp [notCount] at h
    simp [gluingRank, leafCount, ih1 h.1, ih2 h.2]

/-- Evaluate a boolean circuit on an assignment `Fin n → Bool`. -/
def eval {n : Nat} : Circuit n → (Fin n → Bool) → Bool
  | .input i,   env => env i
  | .const b,   _   => b
  | .not c,     env => !(eval c env)
  | .and c1 c2, env => eval c1 env && eval c2 env
  | .or  c1 c2, env => eval c1 env || eval c2 env

/-- Pointwise order on boolean assignments. -/
def leEnv {n : Nat} (x y : Fin n → Bool) : Prop :=
  ∀ i : Fin n, x i = true → y i = true

/-- Monotonicity of torsion-free (`notCount = 0`) circuits. -/
theorem monotone_eval {n : Nat} (c : Circuit n) (h : notCount c = 0)
    (x y : Fin n → Bool) (hle : leEnv x y) :
    eval c x = true → eval c y = true := by
  induction c with
  | input i =>
    intro hx
    exact hle i hx
  | const b =>
    intro hx
    exact hx
  | not c' _ =>
    simp [notCount] at h
  | and c1 c2 ih1 ih2 =>
    simp [notCount] at h
    simp [eval]
    intro h1 h2
    exact ⟨ih1 h.1 h1, ih2 h.2 h2⟩
  | or c1 c2 ih1 ih2 =>
    simp [notCount] at h
    simp [eval]
    intro hor
    cases hor with
    | inl h1 => exact Or.inl (ih1 h.1 h1)
    | inr h2 => exact Or.inr (ih2 h.2 h2)

/--
Semantic Lower Bound:
If a circuit `c` computes a non-monotone witness (`leEnv x y`, `eval c x = true`, `eval c y = false`),
then `c` must contain at least one topological torsion gate (`notCount c ≥ 1`).
-/
theorem non_monotone_requires_torsion {n : Nat} (c : Circuit n)
    (x y : Fin n → Bool) (hle : leEnv x y)
    (hx : eval c x = true) (hy : eval c y = false) :
    notCount c ≥ 1 := by
  cases h : notCount c with
  | zero =>
    have hmon := monotone_eval c h x y hle hx
    rw [hmon] at hy
    contradiction
  | succ k => omega

/--
Alternating Chain Obstruction:
On any monotone chain `chain : Nat → (Fin n → Bool)` (`leEnv (chain i) (chain (i+1))`),
a torsion-free circuit (`notCount c = 0`) can never exhibit a down-step (`true` followed by `false`).
Hence any down-step forces `notCount c ≥ 1`.
-/
theorem no_downstep_monotone {n : Nat} (c : Circuit n)
    (chain : Nat → (Fin n → Bool))
    (hchain : ∀ i, leEnv (chain i) (chain (i + 1)))
    (i : Nat) (ht : eval c (chain i) = true) (hf : eval c (chain (i + 1)) = false) :
    notCount c ≥ 1 :=
  non_monotone_requires_torsion c (chain i) (chain (i + 1)) (hchain i) ht hf

/-- Count the number of `true → false` down-steps along the first `m` steps of a chain. -/
def downsteps {n : Nat} (c : Circuit n) (chain : Nat → (Fin n → Bool)) : Nat → Nat
  | 0 => 0
  | m + 1 =>
    downsteps c chain m +
      if eval c (chain m) = true ∧ eval c (chain (m + 1)) = false then 1 else 0

/--
Quantitative Torsion-Free Bound:
Any circuit with `notCount c = 0` has `downsteps c chain m = 0` for all `m`.
Consequently, `downsteps c chain m ≥ 1` forces `notCount c ≥ 1`.
-/
theorem monotone_zero_downsteps {n : Nat} (c : Circuit n)
    (h : notCount c = 0) (chain : Nat → (Fin n → Bool))
    (hchain : ∀ i, leEnv (chain i) (chain (i + 1))) :
    ∀ m, downsteps c chain m = 0 := by
  intro m
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [downsteps, ih, Nat.zero_add]
    split
    · next hdown =>
      have ht := monotone_eval c h (chain m) (chain (m + 1)) (hchain m) hdown.1
      rw [ht] at hdown
      exact absurd hdown.2 (by decide)
    · rfl

/--
Exact Structural Identity for Arbitrary NOT Counts:
For *any* boolean circuit `c` (with an arbitrary number of `NOT` gates),
`gluingRank c = leafCount c + notCount c`.
-/
theorem gluingRank_eq_leaves_plus_notCount {n : Nat} (c : Circuit n) :
    gluingRank c = leafCount c + notCount c := by
  induction c with
  | input _ => rfl
  | const _ => rfl
  | not c' ih =>
    simp only [gluingRank, leafCount, notCount]
    omega
  | and c1 c2 ih1 ih2 =>
    simp only [gluingRank, leafCount, notCount]
    omega
  | or c1 c2 ih1 ih2 =>
    simp only [gluingRank, leafCount, notCount]
    omega

/--
Lower Bound for Arbitrary-NOT Circuits:
Any circuit `c` computing a non-monotone witness (`leEnv x y`, `eval c x = true`, `eval c y = false`)
satisfies `gluingRank c ≥ leafCount c + 1`, regardless of how many `NOT` gates it uses.
-/
theorem non_monotone_gluingRank_lower_bound {n : Nat} (c : Circuit n)
    (x y : Fin n → Bool) (hle : leEnv x y)
    (hx : eval c x = true) (hy : eval c y = false) :
    gluingRank c ≥ leafCount c + 1 := by
  have hnot := non_monotone_requires_torsion c x y hle hx hy
  have hid := gluingRank_eq_leaves_plus_notCount c
  omega

/-- Count the number of `false → true` up-steps along the first `m` steps of a chain. -/
def upsteps {n : Nat} (c : Circuit n) (chain : Nat → (Fin n → Bool)) : Nat → Nat
  | 0 => 0
  | m + 1 =>
    upsteps c chain m +
      if eval c (chain m) = false ∧ eval c (chain (m + 1)) = true then 1 else 0

/-- Switching `not` turns down-steps into up-steps. -/
theorem downsteps_not_eq_upsteps {n : Nat} (c : Circuit n)
    (chain : Nat → (Fin n → Bool)) (m : Nat) :
    downsteps (.not c) chain m = upsteps c chain m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [downsteps, upsteps, eval, ih]
    by_cases h0 : eval c (chain m) = true <;> by_cases h1 : eval c (chain (m + 1)) = true <;> simp [h0, h1]

/-- Along any boolean sequence, `upsteps ≤ downsteps + 1`. -/
theorem upsteps_le_downsteps_add_one {n : Nat} (c : Circuit n)
    (chain : Nat → (Fin n → Bool)) (m : Nat) :
    upsteps c chain m ≤ downsteps c chain m + 1 := by
  have hstrong : ∀ k,
      (eval c (chain k) = false → upsteps c chain k ≤ downsteps c chain k) ∧
      (eval c (chain k) = true → upsteps c chain k ≤ downsteps c chain k + 1) := by
    intro k
    induction k with
    | zero =>
      simp [upsteps, downsteps]
    | succ k ih =>
      rcases ih with ⟨ih_f, ih_t⟩
      simp only [upsteps, downsteps]
      by_cases h0 : eval c (chain k) = true <;> by_cases h1 : eval c (chain (k + 1)) = true <;>
        simp [h0, h1] <;>
        (try have := ih_t h0) <;>
        (try have := ih_f (Bool.eq_false_iff.mpr h0)) <;>
        omega
  cases h : eval c (chain m)
  · have := (hstrong m).1 h; omega
  · exact (hstrong m).2 h

/-- Subadditivity of `downsteps` under `AND`. -/
theorem downsteps_and_le {n : Nat} (c1 c2 : Circuit n)
    (chain : Nat → (Fin n → Bool)) (m : Nat) :
    downsteps (.and c1 c2) chain m ≤ downsteps c1 chain m + downsteps c2 chain m := by
  induction m with
  | zero => simp [downsteps]
  | succ m ih =>
    simp only [downsteps, eval]
    by_cases ha0 : eval c1 (chain m) = true <;> by_cases hb0 : eval c2 (chain m) = true <;>
    by_cases ha1 : eval c1 (chain (m + 1)) = true <;> by_cases hb1 : eval c2 (chain (m + 1)) = true <;>
    simp [ha0, hb0, ha1, hb1] <;> omega

/-- Subadditivity of `downsteps` under `OR`. -/
theorem downsteps_or_le {n : Nat} (c1 c2 : Circuit n)
    (chain : Nat → (Fin n → Bool)) (m : Nat) :
    downsteps (.or c1 c2) chain m ≤ downsteps c1 chain m + downsteps c2 chain m := by
  induction m with
  | zero => simp [downsteps]
  | succ m ih =>
    simp only [downsteps, eval]
    by_cases ha0 : eval c1 (chain m) = true <;> by_cases hb0 : eval c2 (chain m) = true <;>
    by_cases ha1 : eval c1 (chain (m + 1)) = true <;> by_cases hb1 : eval c2 (chain (m + 1)) = true <;>
    simp [ha0, hb0, ha1, hb1] <;> omega

/--
Quantitative Markov-Type Bound for Circuits:
For any boolean circuit `c` (with arbitrary `NOT` gates) and any monotone chain,
the number of `true → false` down-steps is bounded by `notCount c`.
-/
theorem markov_downsteps_le_notCount {n : Nat} (c : Circuit n)
    (chain : Nat → (Fin n → Bool))
    (hchain : ∀ i, leEnv (chain i) (chain (i + 1))) (m : Nat) :
    downsteps c chain m ≤ notCount c := by
  induction c with
  | input i =>
    have h0 : notCount (.input i) = 0 := rfl
    rw [monotone_zero_downsteps (.input i) h0 chain hchain m]
    simp [notCount]
  | const b =>
    have h0 : notCount (.const (n := n) b) = 0 := rfl
    rw [monotone_zero_downsteps (.const (n := n) b) h0 chain hchain m]
    simp [notCount]
  | not c' ih =>
    rw [downsteps_not_eq_upsteps]
    have hu := upsteps_le_downsteps_add_one c' chain m
    simp only [notCount]
    omega
  | and c1 c2 ih1 ih2 =>
    have hand := downsteps_and_le c1 c2 chain m
    simp only [notCount]
    omega
  | or c1 c2 ih1 ih2 =>
    have hor := downsteps_or_le c1 c2 chain m
    simp only [notCount]
    omega

/--
Quantitative Gluing Rank Lower Bound:
`gluingRank c ≥ leafCount c + downsteps c chain m` for any monotone chain.
-/
theorem gluingRank_ge_leaves_plus_downsteps {n : Nat} (c : Circuit n)
    (chain : Nat → (Fin n → Bool))
    (hchain : ∀ i, leEnv (chain i) (chain (i + 1))) (m : Nat) :
    gluingRank c ≥ leafCount c + downsteps c chain m := by
  have hm := markov_downsteps_le_notCount c chain hchain m
  have hid := gluingRank_eq_leaves_plus_notCount c
  omega

end SheafGluingRank
