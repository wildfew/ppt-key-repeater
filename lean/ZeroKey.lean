import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Scalar statements used to pass from binary advantage distillation to the
privacy-test bound for states with zero two-way distillable key. -/

namespace KeyRepeater.ZeroKey

private theorem positive_square (p : ℝ) (hp : 0 < p) :
    ∃ x : ℝ, 0 < x ∧ p = x ^ 2 :=
  ⟨Real.sqrt p, Real.sqrt_pos.2 hp, (Real.sq_sqrt hp.le).symm⟩

/-- The four variables a,b,c,d are the squared local filter amplitudes.
The final identity is precisely the induced multiplier on the matched
off-diagonal block. A common filter rescaling preserves these ratios. -/
theorem diagonalBalance (p q r s : ℝ) (hp : 0 < p) (hq : 0 < q)
    (hr : 0 < r) (hs : 0 < s) :
    ∃ a b c d u : ℝ, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < u ∧
      a*c*p = u*Real.sqrt (p*s) ∧ b*d*s = u*Real.sqrt (p*s) ∧
      a*d*q = u*Real.sqrt (q*r) ∧ b*c*r = u*Real.sqrt (q*r) ∧
      Real.sqrt (a*b*c*d) = u := by
  obtain ⟨x, hx, rfl⟩ := positive_square p hp
  obtain ⟨y, hy, rfl⟩ := positive_square q hq
  obtain ⟨z, hz, rfl⟩ := positive_square r hr
  obtain ⟨w, hw, rfl⟩ := positive_square s hs
  refine ⟨w*z, x*y, w*y, x*z, x*y*z*w, by positivity, by positivity,
    by positivity, by positivity, by positivity, ?_⟩
  rw [Real.sqrt_mul (sq_nonneg x), Real.sqrt_mul (sq_nonneg y),
    Real.sqrt_sq hx.le, Real.sqrt_sq hy.le, Real.sqrt_sq hz.le, Real.sqrt_sq hw.le,
    show w*z*(x*y)*(w*y)*(x*z) = (x*y*z*w)^2 by ring, Real.sqrt_sq (by positivity)]
  exact ⟨by ring, by ring, by ring, by ring, rfl⟩

/-- The ratio of the balanced binary error population to the correct one. -/
theorem errorOdds (d h : ℝ) (hd : 0 < d) (hh : 0 ≤ h) :
    (h/(d+h))/(1-h/(d+h)) = h/d := by
  have hsum : d+h ≠ 0 := (add_pos_of_pos_of_nonneg hd hh).ne'
  have hcorrect : 1 - h/(d+h) = d/(d+h) := by
    field_simp [hsum]
    ring
  rw [hcorrect]
  field_simp [hd.ne', hsum]

/-- The negation of the sufficient advantage-distillation threshold implies
the four-population bound. Here f is root fidelity and e is error probability. -/
theorem fidelityThreshold (p q r s k f e : ℝ) (hp : 0 < p) (hq : 0 ≤ q)
    (hr : 0 ≤ r) (hs : 0 < s) (hf : f = k/Real.sqrt (p*s))
    (he : e = Real.sqrt (q*r)/(Real.sqrt (p*s)+Real.sqrt (q*r)))
    (threshold : f^2 ≤ e/(1-e)) : k^4 ≤ (p*s)*(q*r) := by
  let d := Real.sqrt (p*s)
  let h := Real.sqrt (q*r)
  have hd : 0 < d := Real.sqrt_pos.2 (mul_pos hp hs)
  have hh : 0 ≤ h := Real.sqrt_nonneg _
  have dd : d^2 = p*s := Real.sq_sqrt (mul_pos hp hs).le
  have hh' : h^2 = q*r := Real.sq_sqrt (mul_nonneg hq hr)
  rw [hf, he] at threshold
  change (k/d)^2 ≤ (h/(d+h))/(1-h/(d+h)) at threshold
  rw [errorOdds d h hd hh, div_pow] at threshold
  have h1 := (div_le_div_iff₀ (sq_pos_of_pos hd) hd).mp threshold
  have h2 : k^2 ≤ h*d := by
    exact (mul_le_mul_iff_left₀ hd).mp (by nlinarith only [h1])
  have h3 := (sq_le_sq₀ (sq_nonneg k) (mul_nonneg hh hd.le)).mpr h2
  calc
    k^4 = (k^2)^2 := by ring
    _ ≤ (h*d)^2 := h3
    _ = (p*s)*(q*r) := by rw [mul_pow, dd, hh', mul_comm]

/-- The new full trace-distance bound exceeds one sixth for every alphabet
size at least two. -/
theorem distance_exceeds_one_sixth (m : ℝ) (hm : 2 ≤ m) :
    1/6 < 2 - (1+Real.sqrt m)/m := by
  have hm0 : 0 < m := by linarith
  have root := Real.sq_sqrt hm0.le
  have hm1 : 1 ≤ Real.sqrt m := Real.le_sqrt_of_sq_le (by linarith)
  have hroot : Real.sqrt m ≤ m := by nlinarith [sq_nonneg (Real.sqrt m-1)]
  have upper : (1+Real.sqrt m)/m ≤ 3/2 := (div_le_iff₀ hm0).mpr (by linarith)
  linarith

/-- The full trace-norm lower bound also exceeds the dimension-dependent
benchmark in equation (60) of the 2016 preprint (first version). -/
theorem distance_exceeds_2016_target (m : ℝ) (hm : 1 < m) :
    1-1/m < 2 - (1+Real.sqrt m)/m := by
  have hm0 := zero_lt_one.trans hm
  have h1 : 1 < Real.sqrt m := by
    by_contra! hn
    have hs := (sq_le_sq₀ (Real.sqrt_nonneg m) zero_le_one).mpr hn
    nlinarith only [hs, Real.sq_sqrt hm0.le, hm]
  have h2 : Real.sqrt m < m :=
    calc Real.sqrt m = Real.sqrt m * 1 := by ring
         _ < Real.sqrt m * Real.sqrt m := mul_lt_mul_of_pos_left h1 (zero_lt_one.trans h1)
         _ = m := Real.mul_self_sqrt hm0.le
  have upper : (1+Real.sqrt m)/m < 1+1/m := by
    apply (div_lt_iff₀ hm0).mpr
    rw [add_mul, one_mul, one_div, inv_mul_cancel₀ hm0.ne']
    linarith
  linarith

/-- Explicit epsilon threshold for convergence of the full trace-distance
lower bound to two. -/
theorem distance_epsilon (m ε : ℝ) (hε : 0 < ε) (hm : 1 ≤ m)
    (hcut : (2/ε)^2 ≤ m) : 2 - ε ≤ 2 - (1+Real.sqrt m)/m := by
  have hm0 : 0 < m := by linarith
  have root := Real.sq_sqrt hm0.le
  have hm1 : 1 ≤ Real.sqrt m := Real.le_sqrt_of_sq_le (by linarith)
  have hlarge : 2 ≤ Real.sqrt m * ε := (div_le_iff₀ hε).mp (Real.le_sqrt_of_sq_le hcut)
  have htimes := mul_le_mul_of_nonneg_right hlarge (Real.sqrt_nonneg m)
  have hprod : Real.sqrt m * ε * Real.sqrt m = ε*m :=
    calc Real.sqrt m * ε * Real.sqrt m = ε*(Real.sqrt m)^2 := by ring
         _ = ε*m := by rw [root]
  rw [hprod] at htimes
  have bound : (1+Real.sqrt m)/m ≤ ε := (div_le_iff₀ hm0).mpr (by linarith)
  linarith

#print axioms diagonalBalance
#print axioms errorOdds
#print axioms fidelityThreshold
#print axioms distance_exceeds_one_sixth
#print axioms distance_exceeds_2016_target
#print axioms distance_epsilon

end KeyRepeater.ZeroKey
