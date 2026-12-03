import Mathlib.Data.Real.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Set and scalar steps of the network argument. The hypotheses name the
extremal minimum source shores and the quantities in the cut bounds. -/

namespace Repeater.Network

variable {V : Type*}

def crosses (U : Set V) (u v : V) : Prop :=
  (u ∈ U ∧ v ∉ U) ∨ (v ∈ U ∧ u ∉ U)

/-- An undirected edge crosses all minimum cuts precisely when it connects
the smallest source shore to the complement of the largest one. -/
theorem commonEdge (minimum : Set V → Prop) (small large : Set V)
    (hs : minimum small) (hl : minimum large)
    (bounds : ∀ U, minimum U → small ⊆ U ∧ U ⊆ large) (u v : V) :
    (∀ U, minimum U → crosses U u v) ↔
      (u ∈ small ∧ v ∉ large) ∨ (v ∈ small ∧ u ∉ large) := by
  constructor
  · intro h
    have inc := (bounds large hl).1
    rcases h small hs with ⟨hu, _⟩ | ⟨hv, _⟩
    · rcases h large hl with ⟨_, hv⟩ | ⟨_, hn⟩
      · exact Or.inl ⟨hu, hv⟩
      · exact (hn (inc hu)).elim
    · rcases h large hl with ⟨_, hn⟩ | ⟨_, hu⟩
      · exact (hn (inc hv)).elim
      · exact Or.inr ⟨hv, hu⟩
  · intro h U hm
    obtain ⟨lo, hi⟩ := bounds U hm
    rcases h with ⟨hu, hv⟩ | ⟨hv, hu⟩
    · exact Or.inl ⟨lo hu, fun hmem => hv (hi hmem)⟩
    · exact Or.inr ⟨lo hv, fun hmem => hu (hi hmem)⟩

/-- Intersecting with a minimum shore cannot increase a cut value. -/
theorem trimShore (c : Set V → ℝ) (U L : Set V)
    (submod : c (U ∩ L) + c (U ∪ L) ≤ c U + c L)
    (minimum : c L ≤ c (U ∪ L)) : c (U ∩ L) ≤ c U := by
  linarith

/-- Direct edges contribute once in the mean of the two cuts. -/
theorem directCharge (left right direct side : ℝ) :
    direct + (left + right) / 2 + side =
      ((left + direct) + (right + direct) + 2*side) / 2 := by
  ring

/-- Net residual capacity of a terminal cut carrying a flow of value base. -/
theorem residualCut (forward backward outflow inflow base : ℝ)
    (net : outflow - inflow = base) :
    (forward - outflow) + (backward + inflow) = forward + backward - base := by
  linarith

/-- Strict gain is equivalent to strictly positive auxiliary flow once the
two operational estimates are supplied. -/
theorem gainCriterion (base capacity extra efficiency : ℝ)
    (positive : 0 < efficiency)
    (lo : base + efficiency * extra / 2 ≤ capacity)
    (hi : capacity ≤ base + extra / 2) :
    base < capacity ↔ 0 < extra := by
  constructor
  · intro h
    linarith
  · intro h
    linarith [mul_pos positive h]

#print axioms commonEdge
#print axioms trimShore
#print axioms directCharge
#print axioms residualCut
#print axioms gainCriterion

end Repeater.Network
