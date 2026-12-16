import Mathlib

noncomputable section

namespace DeterminantFlatness

def polytope {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℤ)
    (b : Fin m → ℤ) : Set (Fin n → ℝ) :=
  {x | ∀ i, (∑ j, (A i j : ℝ) * x j) ≤ (b i : ℝ)}

def maximalMinor {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℤ) : ℕ :=
  Finset.univ.sup fun r : Fin n → Fin m =>
    (A.submatrix r id).det.natAbs

def latticeFree {n : ℕ} (P : Set (Fin n → ℝ)) : Prop :=
  ∀ z : Fin n → ℤ, (fun j => (z j : ℝ)) ∉ P

def widthAtMost {n : ℕ} (P : Set (Fin n → ℝ)) (C : ℝ) : Prop :=
  ∃ a : Fin n → ℤ, a ≠ 0 ∧
    ∀ x ∈ P, ∀ y ∈ P, (∑ j, (a j : ℝ) * (x j - y j)) ≤ C

end DeterminantFlatness

def Conjecture : Prop :=
  ∃ f : ℕ → ℝ, (∀ d, 0 ≤ f d) ∧
    ∀ (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℤ) (b : Fin m → ℤ),
      2 ≤ n →
      0 < DeterminantFlatness.maximalMinor A →
      Bornology.IsBounded (DeterminantFlatness.polytope A b) →
      (interior (DeterminantFlatness.polytope A b)).Nonempty →
      DeterminantFlatness.latticeFree (DeterminantFlatness.polytope A b) →
      DeterminantFlatness.widthAtMost (DeterminantFlatness.polytope A b)
        (f (DeterminantFlatness.maximalMinor A))
