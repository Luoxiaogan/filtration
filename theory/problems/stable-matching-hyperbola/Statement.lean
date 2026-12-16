import Mathlib

noncomputable section

namespace MatchingHyperbola

structure Market (n : ℕ) where
  a : Fin n → Fin n → ℝ
  b : Fin n → Fin n → ℝ
  a_pos : ∀ i j, 0 < a i j
  b_pos : ∀ j i, 0 < b j i

def Balanced {n : ℕ} (m : Market n) : Prop :=
  (∀ i, (∑ j, m.a i j * m.b j i) = (n : ℝ)) ∧
  (∀ j, (∑ i, m.a i j * m.b j i) = (n : ℝ))

def BoundedRates {n : ℕ} (m : Market n) (C : ℝ) : Prop :=
  ∀ i j,
    m.a i j ∈ Set.Icc (1 / C) C ∧
    m.b j i ∈ Set.Icc (1 / C) C ∧
    m.a i j * m.b j i ∈ Set.Icc (1 / C) C

abbrev Coordinate (n : ℕ) := Bool × Fin n × Fin n

abbrev Outcome (n : ℕ) := Coordinate n → ℝ

def rate {n : ℕ} (m : Market n) (k : Coordinate n) : ℝ :=
  if k.1 then m.a k.2.1 k.2.2 else m.b k.2.2 k.2.1

def exponentialLaw (r : ℝ) : MeasureTheory.Measure ℝ :=
  MeasureTheory.volume.withDensity
    (fun x : ℝ =>
      if 0 ≤ x then ENNReal.ofReal (r * Real.exp (-(r * x))) else 0)

def marketLaw {n : ℕ} (m : Market n) :
    MeasureTheory.Measure (Outcome n) :=
  MeasureTheory.Measure.pi
    (fun k : Coordinate n => exponentialLaw (rate m k))

def X {n : ℕ} (ω : Outcome n) (i j : Fin n) : ℝ :=
  ω (true, i, j)

def Y {n : ℕ} (ω : Outcome n) (j i : Fin n) : ℝ :=
  ω (false, i, j)

def Stable {n : ℕ} (ω : Outcome n) (μ : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j, ¬ (X ω i j < X ω i (μ i) ∧
    Y ω j i < Y ω j (μ.symm j))

def totalX {n : ℕ} (ω : Outcome n) (μ : Equiv.Perm (Fin n)) : ℝ :=
  ∑ i, X ω i (μ i)

def totalY {n : ℕ} (ω : Outcome n) (μ : Equiv.Perm (Fin n)) : ℝ :=
  ∑ j, Y ω j (μ.symm j)

def badEvent (n : ℕ) (ε : ℝ) : Set (Outcome n) :=
  {ω | ∃ μ : Equiv.Perm (Fin n), Stable ω μ ∧
    ε < |totalX ω μ * totalY ω μ / (n : ℝ) - 1|}

end MatchingHyperbola

open MatchingHyperbola

def Conjecture : Prop :=
  ∀ m : (n : ℕ) → Market n,
    (∀ n, Balanced (m n)) →
    (∃ C : ℝ, 1 ≤ C ∧
      ∀ᶠ n in Filter.atTop, BoundedRates (m n) C) →
    ∀ ε : ℝ, 0 < ε →
      Filter.Tendsto
        (fun n => marketLaw (m n) (badEvent n ε))
        Filter.atTop (nhds 0)
