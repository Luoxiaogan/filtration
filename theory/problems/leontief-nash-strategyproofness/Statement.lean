import Mathlib

noncomputable section

namespace LeontiefBudget

abbrev Allocation (m : ℕ) :=
  { q : Fin m → ℝ // (∀ j, 0 ≤ q j) ∧ ∑ j, q j = 1 }

abbrev Profile (n m : ℕ) := Fin n → Allocation m

variable {n m : ℕ}

def utility (p : Allocation m) (q : Fin m → ℝ) : ℝ :=
  sInf { r : ℝ | ∃ j : Fin m, 0 < p.val j ∧ r = q j / p.val j }

def Strategyproof (f : Profile n m → Allocation m) : Prop :=
  ∀ (P : Profile n m) (i : Fin n) (r : Allocation m),
    utility (P i) (f (Function.update P i r)).val ≤
      utility (P i) (f P).val

def CoreFairShare (P : Profile n m) (q : Allocation m) : Prop :=
  ¬ ∃ (G : Finset (Fin n)) (y : Allocation m),
    G.Nonempty ∧
    ∀ (z : Allocation m) (i : Fin n), i ∈ G →
      utility (P i) q.val <
        utility (P i) (fun j =>
          (G.card : ℝ) / (n : ℝ) * y.val j +
          (1 - (G.card : ℝ) / (n : ℝ)) * z.val j)

def NashProduct (P : Profile n m) (q : Allocation m) : ℝ :=
  ∏ i : Fin n, utility (P i) q.val

end LeontiefBudget

open LeontiefBudget

def Conjecture : Prop :=
  ∀ (n m : ℕ), 0 < n → 0 < m →
    ∀ f : Profile n m → Allocation m,
      Continuous f →
      Strategyproof f →
      (∀ P : Profile n m, CoreFairShare P (f P)) →
      ∀ (P : Profile n m) (q : Allocation m),
        NashProduct P q ≤ NashProduct P (f P)
