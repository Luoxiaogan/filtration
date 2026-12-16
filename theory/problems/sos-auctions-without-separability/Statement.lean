import Mathlib

noncomputable section

open MeasureTheory
open scoped NNReal

namespace SOSAuction

abbrev Bundle (m : ℕ) := Finset (Fin m)
abbrev Report (m : ℕ) := Bundle m → ℝ≥0
abbrev Profile (n m : ℕ) := Fin n → Report m
abbrev Values (n m : ℕ) :=
  Fin n → Bundle m → (Fin n → ℝ≥0) → ℝ≥0

variable {n m : ℕ}

def SOS (f : (Fin n → ℝ≥0) → ℝ≥0) : Prop :=
  ∀ (j : Fin n) (x y : Fin n → ℝ≥0) (a b : ℝ≥0),
    x ≤ y → a ≤ b →
    f (Function.update x j b) + f (Function.update y j a) ≥
      f (Function.update x j a) + f (Function.update y j b)

def Admissible (v : Values n m) : Prop :=
  ∀ (i : Fin n) (T : Bundle m),
    Monotone (v i T) ∧
    (∀ x : Fin n → ℝ≥0,
      StrictMono (fun a : ℝ≥0 => v i T (Function.update x i a))) ∧
    SOS (v i T)

abbrev Allocation (n m : ℕ) := Fin n → Option (Bundle m)

def Feasible (A : Allocation n m) : Prop :=
  ∀ (i j : Fin n) (T U : Bundle m),
    i ≠ j → A i = some T → A j = some U → Disjoint T U

def value (v : Values n m) (s : Profile n m) (i : Fin n)
    (B : Option (Bundle m)) : ℝ :=
  match B with
  | none => 0
  | some T => (v i T (fun j => s j T) : ℝ)

def welfare (v : Values n m) (s : Profile n m)
    (A : Allocation n m) : ℝ :=
  ∑ i : Fin n, value v s i (A i)

structure Mechanism (n m : ℕ) where
  alloc : Profile n m → Allocation n m
  payment : Profile n m → Fin n → ℝ

def utility (v : Values n m) (M : Mechanism n m)
    (s r : Profile n m) (i : Fin n) : ℝ :=
  match M.alloc r i with
  | none => 0
  | some T => value v s i (some T) - M.payment r i

def Valid (v : Values n m) (M : Mechanism n m) : Prop :=
  (∀ s, Feasible (M.alloc s)) ∧
  (∀ (s : Profile n m) (i : Fin n),
    0 ≤ utility v M s s i) ∧
  (∀ (s : Profile n m) (i : Fin n) (r : Report m),
    utility v M s s i ≥ utility v M s (Function.update s i r) i)

def Achievable (v : Values n m) (c : ℝ) : Prop :=
  ∃ (Ω : Type) (_ : MeasurableSpace Ω) (μ : Measure Ω)
    (M : Ω → Mechanism n m),
    IsProbabilityMeasure μ ∧
    (∀ ω, Valid v (M ω)) ∧
    (∀ (s : Profile n m) (A : Allocation n m),
      MeasurableSet {ω | (M ω).alloc s = A}) ∧
    (∀ s : Profile n m,
      Integrable (fun ω => welfare v s ((M ω).alloc s)) μ ∧
      ∀ A : Allocation n m, Feasible A →
        welfare v s A ≤
          c * (∫ ω, welfare v s ((M ω).alloc s) ∂μ))

end SOSAuction

def Conjecture : Prop :=
  ∃ c : ℝ, 1 ≤ c ∧
    ∀ (n m : ℕ) (v : SOSAuction.Values n m),
      SOSAuction.Admissible v → SOSAuction.Achievable v c
