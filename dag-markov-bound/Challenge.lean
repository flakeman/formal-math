/-!
# General DAG Circuits: Markov Torsion-Step Obstruction

Formalizes general boolean DAG circuits (with arbitrary gate reuse)
and proves the fundamental DAG Monotone-Step Lemma:
along any monotone input step `x ≤ y`, a DAG circuit can exhibit
a `true → false` down-step at its output *only if* at least one
`NOT` gate in the DAG exhibits a `true → false` down-step on that same step.

Zero `sorry` policy: all theorems are machine-checked by Lean 4.
-/

namespace DagMarkovBound

/-- A gate in a DAG circuit over `n` inputs, referencing earlier wires `Nat`. -/
inductive Gate (n : Nat) where
  | input : Fin n → Gate n
  | const : Bool → Gate n
  | not   : Nat → Gate n
  | and   : Nat → Nat → Gate n
  | or    : Nat → Nat → Gate n
  deriving DecidableEq, Repr

/-- Evaluate wire `idx` in a DAG `gates : List (Gate n)` using fuel `idx + 1`. -/
def evalWire {n : Nat} (gates : List (Gate n)) (env : Fin n → Bool) : Nat → Bool
  | 0 => false
  | idx + 1 =>
    match gates[idx]? with
    | none => false
    | some (.input i) => env i
    | some (.const b) => b
    | some (.not w)   => !(evalWire gates env (min w idx))
    | some (.and u v) => evalWire gates env (min u idx) && evalWire gates env (min v idx)
    | some (.or  u v) => evalWire gates env (min u idx) || evalWire gates env (min v idx)

/-- Pointwise order on boolean assignments. -/
def leEnv {n : Nat} (x y : Fin n → Bool) : Prop :=
  ∀ i : Fin n, x i = true → y i = true

/--
DAG Monotone-Step Lemma:
If `leEnv x y` holds on inputs, and *no* `NOT` gate in `gates` drops from `true` to `false`
between `x` and `y`, then *every* wire `w` in the DAG is monotone (`evalWire x w = true → evalWire y w = true`).
-/
theorem dag_monotone_step {n : Nat} (gates : List (Gate n)) (x y : Fin n → Bool)
    (hle : leEnv x y)
    (hnot : ∀ (idx : Nat) (w : Nat), gates[idx]? = some (.not w) →
      evalWire gates x (idx + 1) = true → evalWire gates y (idx + 1) = true) :
    ∀ w : Nat, evalWire gates x w = true → evalWire gates y w = true := by
  have hstrong : ∀ m w : Nat, w ≤ m → evalWire gates x w = true → evalWire gates y w = true := by
    intro m
    induction m with
    | zero =>
      intro w hw hx
      have hw0 : w = 0 := by omega
      subst hw0
      simp [evalWire] at hx
    | succ m ih =>
      intro w hw hx
      cases w with
      | zero => simp [evalWire] at hx
      | succ idx =>
        cases hg : gates[idx]? with
        | none => simp [evalWire, hg] at hx
        | some g =>
          cases g with
          | input i =>
            simp only [evalWire, hg] at hx ⊢
            exact hle i hx
          | const b =>
            simp only [evalWire, hg] at hx ⊢
            exact hx
          | not u =>
            exact hnot idx u hg hx
          | and u v =>
            simp only [evalWire, hg, Bool.and_eq_true] at hx ⊢
            have hu : min u idx ≤ m := by omega
            have hv : min v idx ≤ m := by omega
            exact ⟨ih (min u idx) hu hx.1, ih (min v idx) hv hx.2⟩
          | or u v =>
            simp only [evalWire, hg, Bool.or_eq_true] at hx ⊢
            have hu : min u idx ≤ m := by omega
            have hv : min v idx ≤ m := by omega
            cases hx with
            | inl h1 => exact Or.inl (ih (min u idx) hu h1)
            | inr h2 => exact Or.inr (ih (min v idx) hv h2)
  intro w
  exact hstrong w w (Nat.le_refl w)

/--
Contrapositive Witness Theorem (Markov Step Witness):
On any monotone input step `leEnv x y`, if any wire `w` drops from `true` to `false`,
there exists a `NOT` gate `idx` in the DAG that also drops from `true` to `false`
on that exact same step.
-/
theorem dag_downstep_witnesses_not_drop {n : Nat} (gates : List (Gate n))
    (x y : Fin n → Bool) (hle : leEnv x y) (w : Nat)
    (hx : evalWire gates x w = true) (hy : evalWire gates y w = false) :
    ∃ idx u : Nat, gates[idx]? = some (.not u) ∧
      evalWire gates x (idx + 1) = true ∧ evalWire gates y (idx + 1) = false := by
  apply Classical.byContradiction
  intro hnone
  have hnot : ∀ (idx u : Nat), gates[idx]? = some (.not u) →
      evalWire gates x (idx + 1) = true → evalWire gates y (idx + 1) = true := by
    intro idx u hg hgx
    cases hgy : evalWire gates y (idx + 1) with
    | true => rfl
    | false =>
      exfalso
      exact hnone ⟨idx, u, hg, hgx, hgy⟩
  have hwy := dag_monotone_step gates x y hle hnot w hx
  rw [hwy] at hy
  contradiction

/--
Torsion-Free DAG Corollary:
If a DAG has no `NOT` gates, no wire can ever drop from `true` to `false`
along any monotone step `leEnv x y`.
-/
theorem dag_no_not_is_monotone {n : Nat} (gates : List (Gate n))
    (h_no_not : ∀ idx u : Nat, gates[idx]? ≠ some (.not u))
    (x y : Fin n → Bool) (hle : leEnv x y) (w : Nat)
    (hx : evalWire gates x w = true) : evalWire gates y w = true := by
  cases hy : evalWire gates y w with
  | true => rfl
  | false =>
    exfalso
    rcases dag_downstep_witnesses_not_drop gates x y hle w hx hy with ⟨idx, u, hg, _⟩
    exact h_no_not idx u hg

/-- The boolean state vector of all wires in `gates` up to `gates.length`. -/
def wireVector {n : Nat} (gates : List (Gate n)) (env : Fin n → Bool) : List Bool :=
  (List.range gates.length).map (fun idx => evalWire gates env (idx + 1))

/--
NOT-Vector Separation Theorem:
If a DAG exhibits a `true → false` down-step on any wire `w` along a monotone
input step `leEnv x y`, then the internal wire state vector *must* change
(`wireVector gates x ≠ wireVector gates y`), witnessed by a dropping `NOT` gate.
-/
theorem dag_downstep_changes_wireVector {n : Nat} (gates : List (Gate n))
    (x y : Fin n → Bool) (hle : leEnv x y) (w : Nat)
    (hx : evalWire gates x w = true) (hy : evalWire gates y w = false) :
    ∃ idx u : Nat, idx < gates.length ∧ gates[idx]? = some (.not u) ∧
      evalWire gates x (idx + 1) ≠ evalWire gates y (idx + 1) := by
  rcases dag_downstep_witnesses_not_drop gates x y hle w hx hy with ⟨idx, u, hg, hgx, hgy⟩
  have hlen : idx < gates.length := by
    apply Classical.byContradiction
    intro hge
    have hnone : gates[idx]? = none := List.getElem?_eq_none (by omega)
    rw [hnone] at hg
    contradiction
  refine ⟨idx, u, hlen, hg, ?_⟩
  rw [hgx, hgy]
  decide

/--
Candidate 1 (Monotone Layer Preservation):
If a DAG slice `[0, bound)` contains no `NOT` gates (or no `NOT` gate in `[0, bound)` drops),
then on any monotone input step `leEnv x y`, *no* wire `w ≤ bound` can drop from `true` to `false`.
-/
theorem monotone_layer_preserves_order {n : Nat} (gates : List (Gate n))
    (bound : Nat) (x y : Fin n → Bool) (hle : leEnv x y)
    (h_layer : ∀ idx u : Nat, idx < bound → gates[idx]? = some (.not u) →
      evalWire gates x (idx + 1) = true → evalWire gates y (idx + 1) = true) :
    ∀ w : Nat, w ≤ bound → evalWire gates x w = true → evalWire gates y w = true := by
  have hstrong : ∀ m w : Nat, w ≤ m → m ≤ bound →
      evalWire gates x w = true → evalWire gates y w = true := by
    intro m
    induction m with
    | zero =>
      intro w hw _ hx
      have hw0 : w = 0 := by omega
      subst hw0
      simp [evalWire] at hx
    | succ m ih =>
      intro w hw hm hx
      cases w with
      | zero => simp [evalWire] at hx
      | succ idx =>
        cases hg : gates[idx]? with
        | none => simp [evalWire, hg] at hx
        | some g =>
          cases g with
          | input i =>
            simp only [evalWire, hg] at hx ⊢
            exact hle i hx
          | const b =>
            simp only [evalWire, hg] at hx ⊢
            exact hx
          | not u =>
            have hidx : idx < bound := by omega
            exact h_layer idx u hidx hg hx
          | and u v =>
            simp only [evalWire, hg, Bool.and_eq_true] at hx ⊢
            have hu : min u idx ≤ m := by omega
            have hv : min v idx ≤ m := by omega
            have hm' : m ≤ bound := by omega
            exact ⟨ih (min u idx) hu hm' hx.1, ih (min v idx) hv hm' hx.2⟩
          | or u v =>
            simp only [evalWire, hg, Bool.or_eq_true] at hx ⊢
            have hu : min u idx ≤ m := by omega
            have hv : min v idx ≤ m := by omega
            have hm' : m ≤ bound := by omega
            cases hx with
            | inl h1 => exact Or.inl (ih (min u idx) hu hm' h1)
            | inr h2 => exact Or.inr (ih (min v idx) hv hm' h2)
  intro w hw
  exact hstrong w w (Nat.le_refl w) hw

end DagMarkovBound
