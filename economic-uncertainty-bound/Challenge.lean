/-!
# Economic Uncertainty Bound (Cross-Domain Invariant)

Formalizes the discrete/integer version of the Economic Uncertainty Principle:
if market impact / slippage `ΔP` and execution speed / volume `ΔV` satisfy
the conjugate lower bound `ΔP * ΔV ≥ C` (with `C > 0`), then neither
`ΔP` nor `ΔV` can be zero, and bounding one below `B` forces the other
above `C / B`.

Zero `sorry` policy: all theorems are machine-checked by Lean 4.
-/

namespace EconomicUncertainty

/-- Conjugate market state with non-negative price impact `dP` and volume rate `dV`. -/
structure MarketState where
  dP : Nat
  dV : Nat
  deriving DecidableEq, Repr

/-- The conjugate uncertainty invariant: `dP * dV ≥ C`. -/
def satisfiesUncertainty (s : MarketState) (C : Nat) : Prop :=
  s.dP * s.dV ≥ C

/--
Theorem 1 (No Zero-Impact / Zero-Slippage Execution):
For any strictly positive uncertainty constant `C > 0`,
neither `dP` nor `dV` can be zero.
-/
theorem no_zero_impact (s : MarketState) (C : Nat)
    (hC : C > 0) (h : satisfiesUncertainty s C) :
    s.dP > 0 ∧ s.dV > 0 := by
  unfold satisfiesUncertainty at h
  constructor
  · cases hp : s.dP with
    | zero => rw [hp, Nat.zero_mul] at h; omega
    | succ _ => omega
  · cases hv : s.dV with
    | zero => rw [hv, Nat.mul_zero] at h; omega
    | succ _ => omega

/--
Theorem 2 (Trade-off Bound):
If `dP ≤ B` (capped price impact), then `dV * B ≥ C`.
-/
theorem impact_speed_tradeoff (s : MarketState) (C B : Nat)
    (h : satisfiesUncertainty s C) (hB : s.dP ≤ B) :
    s.dV * B ≥ C := by
  unfold satisfiesUncertainty at h
  have hmul : s.dP * s.dV ≤ B * s.dV := Nat.mul_le_mul_right s.dV hB
  rw [Nat.mul_comm B s.dV] at hmul
  omega

end EconomicUncertainty
