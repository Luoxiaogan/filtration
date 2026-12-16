import Mathlib

noncomputable section

namespace MetricTSP

abbrev Vertex (n : ℕ) := Fin (n + 3)

abbrev Weights (n : ℕ) := Vertex n → Vertex n → ℝ

def IsMetric {n : ℕ} (c : Weights n) : Prop :=
  (∀ i, c i i = 0) ∧
  (∀ i j, 0 ≤ c i j) ∧
  (∀ i j, c i j = c j i) ∧
  (∀ i j k, c i k ≤ c i j + c j k)

def cutWeight {n : ℕ} (x : Weights n) (S : Finset (Vertex n)) : ℝ :=
  ∑ i ∈ S, ∑ j ∈ Sᶜ, x i j

def Feasible {n : ℕ} (x : Weights n) : Prop :=
  (∀ i, x i i = 0) ∧
  (∀ i j, x i j = x j i) ∧
  (∀ i j, 0 ≤ x i j ∧ x i j ≤ 1) ∧
  (∀ i, (∑ j, x i j) = 2) ∧
  (∀ S : Finset (Vertex n),
    S.Nonempty → S ≠ Finset.univ → 2 ≤ cutWeight x S)

def fractionalCost {n : ℕ} (c x : Weights n) : ℝ :=
  (∑ i, ∑ j, c i j * x i j) / 2

def tourCost {n : ℕ} (c : Weights n)
    (p : Equiv.Perm (Vertex n)) : ℝ :=
  ∑ i : Vertex n, c (p i) (p (i + 1))

end MetricTSP

def Conjecture : Prop :=
  ∀ (n : ℕ) (c : MetricTSP.Weights n),
    MetricTSP.IsMetric c →
    ∀ x : MetricTSP.Weights n,
      MetricTSP.Feasible x →
      ∃ p : Equiv.Perm (MetricTSP.Vertex n),
        3 * MetricTSP.tourCost c p ≤ 4 * MetricTSP.fractionalCost c x
