import Mathlib

namespace LinearDynamicsMembership

def encodeRat (q : ℚ) : List ℕ :=
  [if q.num < 0 then 1 else 0, q.num.natAbs, q.den]

def encodeVector {n : ℕ} (v : Fin n → ℚ) : List ℕ :=
  (List.ofFn fun i => encodeRat (v i)).flatten

def encodeMatrix {m n : ℕ} (M : Matrix (Fin m) (Fin n) ℚ) : List ℕ :=
  (List.ofFn fun i => encodeVector (M i)).flatten

def encodeInput {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) ℚ) (b : Fin m → ℚ)
    (G : Matrix (Fin n) (Fin n) ℚ) (z : Fin n → ℚ) : List ℕ :=
  [m, n] ++ encodeMatrix A ++ encodeVector b ++
    encodeMatrix G ++ encodeVector z

def feasible {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) ℚ) (b : Fin m → ℚ)
    (G : Matrix (Fin n) (Fin n) ℚ) (z : Fin n → ℚ) : Prop :=
  ∀ k : ℕ, ∀ i : Fin m,
    (A.mulVec ((G ^ k).mulVec z)) i ≤ b i

end LinearDynamicsMembership

def Conjecture : Prop :=
  ∃ f : List ℕ → Bool, Computable f ∧
    ∀ (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℚ)
      (b : Fin m → ℚ) (G : Matrix (Fin n) (Fin n) ℚ)
      (z : Fin n → ℚ),
      (f (LinearDynamicsMembership.encodeInput A b G z) = true ↔
        LinearDynamicsMembership.feasible A b G z)
