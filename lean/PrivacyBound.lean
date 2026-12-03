import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/- Scalar part of the m-outcome privacy-test bound.
   Each index of t represents an unordered pair of distinct key symbols.
   a,b are their respective total matched and mismatched populations.
   z is the sum of the two bounds on the off-diagonal blocks. -/

open Finset
open scoped BigOperators

namespace Repeater

theorem blockPair (d₁ d₂ e₁ e₂ k : ℝ)
    (h₁ : 0 ≤ d₁) (h₂ : 0 ≤ d₂) (h₃ : 0 ≤ e₁) (h₄ : 0 ≤ e₂)
    (h : k ^ 4 ≤ (d₁ * d₂) * (e₁ * e₂)) :
    (2*k)^2 ≤ (d₁+d₂)*(e₁+e₂) := by
  have hd : 4*(d₁*d₂) ≤ (d₁+d₂)^2 := by nlinarith [sq_nonneg (d₁-d₂)]
  have he : 4*(e₁*e₂) ≤ (e₁+e₂)^2 := by nlinarith [sq_nonneg (e₁-e₂)]
  have hm := mul_le_mul hd he (by positivity : 0 ≤ 4*(e₁*e₂)) (sq_nonneg (d₁+d₂))
  have hx : ((2*k)^2)^2 ≤ ((d₁+d₂)*(e₁+e₂))^2 := by nlinarith only [hm,h]
  exact (sq_le_sq₀ (sq_nonneg _) (by positivity)).mp hx

theorem pairSum {ι : Type*} (t : Finset ι) (a b z : ι → ℝ)
    (ha : ∀ i ∈ t, 0 ≤ a i) (hb : ∀ i ∈ t, 0 ≤ b i)
    (hz : ∀ i ∈ t, (z i)^2 ≤ a i * b i) :
    ∑ i ∈ t, z i ≤ Real.sqrt ((∑ i ∈ t, a i) * ∑ i ∈ t, b i) := by
  let r := fun i => Real.sqrt (a i*b i)
  have hsq : ∀ i ∈ t, (r i)^2 = a i*b i :=
    fun i hi => Real.sq_sqrt (mul_nonneg (ha i hi) (hb i hi))
  have hcs := Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul t ha hb hsq
  have hrs := Real.sq_sqrt (mul_nonneg (Finset.sum_nonneg ha) (Finset.sum_nonneg hb))
  refine (Finset.sum_le_sum (g := r) (fun i hi => ?_)).trans ?_
  · show z i ≤ r i
    have hpos : 0 ≤ r i := Real.sqrt_nonneg _
    exact (le_abs_self _).trans ((sq_le_sq₀ (abs_nonneg _) hpos).mp
      (by simpa [sq_abs, hsq i hi] using hz i hi))
  · have hpos := Real.sqrt_nonneg ((∑ i ∈ t, a i) * ∑ i ∈ t, b i)
    exact (le_abs_self _).trans ((sq_le_sq₀ (abs_nonneg _) hpos).mp
      (by simpa [sq_abs, hrs] using hcs))

/-- The two crossed weights at one ordered pair and its reversal. -/
theorem crossedPair (l r l' r' z : ℝ) (hl : 0 ≤ l) (hr : 0 ≤ r)
    (hl' : 0 ≤ l') (hr' : 0 ≤ r') (h : z^4 ≤ (l*r')*(l'*r)) :
    z^2 ≤ ((l+l')/2)*((r+r')/2) := by
  have a : l*l' ≤ ((l+l')/2)^2 := by nlinarith [sq_nonneg (l-l')]
  have b : r*r' ≤ ((r+r')/2)^2 := by nlinarith [sq_nonneg (r-r')]
  have prod := mul_le_mul a b (mul_nonneg hr hr') (sq_nonneg _)
  apply (sq_le_sq₀ (sq_nonneg _) (by positivity)).mp
  nlinarith only [prod, h]

/-- Index all branches and ordered key pairs together. The permutation swaps
the key labels and leaves the branch fixed. -/
theorem weightedAcceptance {ι : Type*} [Fintype ι] (swap : Equiv.Perm ι)
    (l r z : ι → ℝ) (hl : ∀ i, 0 ≤ l i) (hr : ∀ i, 0 ≤ r i)
    (h : ∀ i, z i ^ 4 ≤ (l i * r (swap i)) * (l (swap i) * r i))
    (m p : ℝ) (test : m * p ≤ ∑ i, z i) :
    m * p ≤ Real.sqrt ((∑ i, l i) * ∑ i, r i) := by
  have avg (w : ι → ℝ) : ∑ i, (w i + w (swap i))/2 = ∑ i, w i := by
    simp only [div_eq_mul_inv, ← Finset.sum_mul]
    rw [Finset.sum_add_distrib, Equiv.sum_comp swap w]
    ring
  have bound := pairSum Finset.univ (fun i => (l i + l (swap i))/2)
    (fun i => (r i + r (swap i))/2) z
    (fun i _ => div_nonneg (add_nonneg (hl i) (hl _)) (by norm_num))
    (fun i _ => div_nonneg (add_nonneg (hr i) (hr _)) (by norm_num))
    (fun i _ => crossedPair _ _ _ _ _ (hl i) (hr i) (hl _) (hr _) (h i))
  rw [avg l, avg r] at bound
  exact test.trans bound

#print axioms crossedPair
#print axioms weightedAcceptance

theorem populationMaximum (m s : ℝ) (hm : 1 ≤ m) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    s + Real.sqrt ((m-1)*s*(1-s)) ≤ (1+Real.sqrt m)/2 := by
  have ht := Real.sq_sqrt (by linarith : 0 ≤ m)
  have hr := Real.sq_sqrt (mul_nonneg (mul_nonneg (sub_nonneg.mpr hm) hs) (sub_nonneg.mpr hs'))
  have hnon := Real.sqrt_nonneg m
  have hroot : 1 ≤ Real.sqrt m := by nlinarith
  have hside : 0 ≤ (1+Real.sqrt m)/2-s := by linarith
  have hsq : (Real.sqrt ((m-1)*s*(1-s)))^2 ≤ ((1+Real.sqrt m)/2-s)^2 := by
    nlinarith only [hr, ht, sq_nonneg (Real.sqrt m * (2*s-1)-1),
      show (Real.sqrt m)^2 * (2*s-1)^2 = m*(2*s-1)^2 by rw [ht]]
  linarith [(sq_le_sq₀ (Real.sqrt_nonneg _) hside).mp hsq]

theorem privacyTestBound {ι : Type*} (t : Finset ι) (a b z : ι → ℝ) (m s pass : ℝ)
    (hm : 1 ≤ m) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (ha : ∀ i ∈ t, 0 ≤ a i) (hb : ∀ i ∈ t, 0 ≤ b i)
    (hz : ∀ i ∈ t, (z i)^2 ≤ a i*b i)
    (matched : ∑ i ∈ t, a i = (m-1)*s) (mismatch : ∑ i ∈ t, b i = 1-s)
    (test : m*pass ≤ s + ∑ i ∈ t, z i) :
    pass ≤ (1+Real.sqrt m)/(2*m) := by
  have h := pairSum t a b z ha hb hz
  rw [matched, mismatch] at h
  have hmax := populationMaximum m s hm hs hs'
  apply (le_div_iff₀ (by linarith : 0 < 2*m)).2
  linarith

#print axioms blockPair
#print axioms pairSum
#print axioms populationMaximum
#print axioms privacyTestBound

end Repeater
