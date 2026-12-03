import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

open scoped BigOperators

namespace PPTRepeater

/-- One matrix entry after tensoring an input (with arbitrary reference
indices fixed) with a normalized channel Choi matrix and contracting the
two sender systems against a normalized maximally entangled projector.
The reference and output matrix indices are arbitrary free parameters
in the two complex arrays. -/
theorem choiBellEntry {S : Type*} [Fintype S] [DecidableEq S]
    (x channel : S → S → ℂ) :
    (∑ a : S, ∑ b : S, ∑ i : S, ∑ j : S,
      x a b * (channel i j / (Fintype.card S : ℂ)) *
        (if i = a ∧ j = b then (Fintype.card S : ℂ)⁻¹ else 0)) =
      (∑ a : S, ∑ b : S, x a b * channel a b) /
        (Fintype.card S : ℂ) ^ 2 := by
  classical
  simp_rw [ite_and, mul_ite, mul_zero]
  simp [div_eq_mul_inv, Finset.sum_mul, mul_assoc, pow_two]

/-- Additional thinning makes the accepted scalar uniform over
adaptive choices between channels of different input dimensions. -/
theorem uniformThinning {d D : ℝ} (hd : 0 < d) (hD : 0 < D)
    (hdD : d ≤ D) :
    0 ≤ d ^ 2 / D ^ 2 ∧ d ^ 2 / D ^ 2 ≤ 1 ∧
      d ^ 2 / D ^ 2 * (d ^ 2)⁻¹ = (D ^ 2)⁻¹ := by
  constructor
  · positivity
  constructor
  · apply (div_le_iff₀ (sq_pos_of_pos hD)).mpr
    nlinarith
  · field_simp

#print axioms choiBellEntry
#print axioms uniformThinning

end PPTRepeater
