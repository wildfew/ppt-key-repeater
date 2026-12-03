import Mathlib.Data.Complex.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# A single repeater branch in matrix entries

All spaces are finite. The middle Kraus matrix can be rectangular.
Transposition here exchanges the two *joint* middle indices. The
outer products of its rows give a positive decomposition without
diagonalizing the middle effect.
-/

open scoped BigOperators ComplexConjugate

namespace KeyRepeater.Choi

variable {C D R A B A' B' : Type*}
variable [Fintype C] [Fintype D] [Fintype R] [Fintype A] [Fintype B]

/-- The middle effect is the Gram matrix of the columns of the Kraus matrix. -/
def effect (K : R → C × D → ℂ) (p q : C × D) : ℂ :=
  ∑ r, conj (K r p) * K r q

omit [Fintype C] [Fintype D] in
/-- The transposed effect is a sum of the outer products of the rows of K. -/
theorem transpose_effect_is_row_sum (K : R → C × D → ℂ) (p q : C × D) :
    effect K q p = ∑ r, K r p * conj (K r q) := by
  simp only [effect, mul_comm]

/-- Its quadratic form on an arbitrary, possibly entangled middle vector
is a sum of squared complex norms. -/
theorem transpose_effect_quadratic (K : R → C × D → ℂ) (v : C × D → ℂ) :
    (∑ p, ∑ q, conj (v p) * effect K q p * v q) =
    ∑ r, (Complex.normSq (∑ p, conj (v p) * K r p) : ℂ) := by
  simp only [effect, ← Complex.mul_conj, map_sum, map_mul, RingHomCompTriple.comp_apply]
  simp only [Finset.sum_mul]
  simp only [Finset.mul_sum]
  conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro q _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro r _
  simp
  ac_rfl

theorem transpose_effect_nonnegative (K : R → C × D → ℂ) (v : C × D → ℂ) :
    0 ≤ (∑ p, ∑ q, conj (v p) * effect K q p * v q).re := by
  rw [transpose_effect_quadratic]
  simp only [Complex.re_sum, Complex.ofReal_re]
  exact Finset.sum_nonneg (fun _ _ => Complex.normSq_nonneg _)

/-- Kraus filtering, on both sides of one (possibly non-Hermitian) Choi block. -/
def filterBlock (U : A' → A → ℂ) (X : A → A → ℂ) (a a' : A') : ℂ :=
  ∑ i, ∑ j, U a i * X i j * conj (U a' j)

/-- On a tensor product of two blocks, two independent endpoint filters factor. -/
theorem product_filter_entry
    (U : A' → A → ℂ) (V : B' → B → ℂ) (X : A → A → ℂ) (Y : B → B → ℂ)
    (a a' : A') (b b' : B') :
    (∑ i, ∑ j, ∑ s, ∑ t,
      (U a i * V b s) * (X i j * Y s t) * (conj (U a' j) * conj (V b' t))) =
    filterBlock U X a a' * filterBlock V Y b b' := by
  unfold filterBlock
  simp only [Finset.sum_mul]
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro t _
  ac_rfl

/-- The matrix element of a general joint center Kraus branch after tracing
over its output rows. The product of the two supplied Choi blocks is the
matrix element of the independent input links after the endpoint filters. -/
theorem middle_trace_uses_global_transpose
    (K : R → C × D → ℂ) (L : C → C → ℂ) (N : D → D → ℂ) :
    (∑ r, ∑ p : C × D, ∑ q : C × D,
      K r p * (L p.1 q.1 * N p.2 q.2) * conj (K r q)) =
    ∑ p : C × D, ∑ q : C × D, effect K q p * (L p.1 q.1 * N p.2 q.2) := by
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro q _
  rw [transpose_effect_is_row_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro r _
  ac_rfl

/-- Full filtered, reduced branch, directly in product Kraus coordinates. -/
theorem filtered_repeater_branch
    (K : R → C × D → ℂ) (U : A' → A → ℂ) (V : B' → B → ℂ)
    (L : C → C → A → A → ℂ) (N : D → D → B → B → ℂ)
    (a a' : A') (b b' : B') :
    (∑ r, ∑ p : C × D, ∑ q : C × D,
      K r p * (∑ i, ∑ j, ∑ s, ∑ t,
        (U a i * V b s) * (L p.1 q.1 i j * N p.2 q.2 s t) *
        (conj (U a' j) * conj (V b' t))) * conj (K r q)) =
    ∑ p : C × D, ∑ q : C × D, effect K q p *
      (filterBlock U (L p.1 q.1) a a' * filterBlock V (N p.2 q.2) b b') := by
  simp_rw [product_filter_entry]
  exact middle_trace_uses_global_transpose K
    (fun c c' => filterBlock U (L c c') a a')
    (fun d d' => filterBlock V (N d d') b b')

#print axioms transpose_effect_is_row_sum
#print axioms transpose_effect_quadratic
#print axioms transpose_effect_nonnegative
#print axioms product_filter_entry
#print axioms middle_trace_uses_global_transpose
#print axioms filtered_repeater_branch

end KeyRepeater.Choi
