import Mathlib

noncomputable section

namespace ChoreAllocation

def bundleCost {m : ℕ} (c : Fin m → ℝ) (S : Finset (Fin m)) : ℝ :=
  ∑ e ∈ S, c e

def anypriceShare {m : ℕ} (c : Fin m → ℝ) (b : ℝ) : ℝ :=
  if m = 0 then 0
  else
    sSup {a : ℝ | ∃ p : Fin m → ℝ,
      (∀ e, 0 ≤ p e) ∧ (∑ e, p e) = 1 ∧
      a = sInf {v : ℝ | ∃ S : Finset (Fin m),
        b ≤ ∑ e ∈ S, p e ∧ v = bundleCost c S}}

def assignedCost {n m : ℕ} (c : Fin n → Fin m → ℝ)
    (A : Fin m → Fin n) (i : Fin n) : ℝ :=
  bundleCost (c i) (Finset.univ.filter fun e => A e = i)

def feasible {n m : ℕ} (ρ : ℝ) (b : Fin n → ℝ)
    (c : Fin n → Fin m → ℝ) : Prop :=
  ∃ w : (Fin m → Fin n) → ℝ,
    (∀ A, 0 ≤ w A) ∧
    (∑ A, w A) = 1 ∧
    (∀ i, (∑ A, w A * assignedCost c A i) ≤
      b i * bundleCost (c i) Finset.univ) ∧
    (∀ A, 0 < w A → ∀ i,
      assignedCost c A i ≤ ρ * anypriceShare (c i) (b i))

end ChoreAllocation

def Conjecture : Prop :=
  ∃ ρ : ℝ, 1 ≤ ρ ∧ ρ < 2 ∧
    ∀ (n m : ℕ) (b : Fin n → ℝ) (c : Fin n → Fin m → ℝ),
      (∀ i, 0 ≤ b i) →
      (∑ i, b i) = 1 →
      (∀ i e, 0 ≤ c i e) →
      ChoreAllocation.feasible ρ b c
