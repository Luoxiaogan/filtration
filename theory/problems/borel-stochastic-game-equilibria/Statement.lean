import Mathlib

noncomputable section

namespace BorelStochasticGame

open MeasureTheory Classical

abbrev Player (n : ℕ) := Fin (n + 1)

abbrev Action {n : ℕ} (k : Player n → ℕ) (i : Player n) :=
  Fin (k i + 1)

abbrev Joint {n : ℕ} (k : Player n → ℕ) :=
  (i : Player n) → Action k i

structure Game (S : Type) where
  n : ℕ
  k : Player n → ℕ
  p : S → Joint k → PMF S

variable {S : Type} (G : Game S)

abbrev Play := ℕ → S × Joint G.k

def Legal (x : Play G) : Prop :=
  ∀ t : ℕ, 0 < G.p (x t).1 (x t).2 (x (t + 1)).1

abbrev Run := {x : Play G // Legal G x}

abbrev Strategy (i : Player G.n) :=
  (t : ℕ) → (Fin t → S × Joint G.k) → S → PMF (Action G.k i)

abbrev Profile := (i : Player G.n) → Strategy G i

def cylinder (x : Run G) (t : ℕ) : Set (Run G) :=
  {y | (∀ j : ℕ, j < t → y.val j = x.val j) ∧
    (y.val t).1 = (x.val t).1}

def runSpace : MeasurableSpace (Run G) :=
  MeasurableSpace.generateFrom
    {C | ∃ (x : Run G) (t : ℕ), C = cylinder G x t}

def stepProbability (σ : Profile G) (x : Run G) (t : ℕ) :
    ENNReal :=
  (∏ i : Player G.n,
    σ i t (fun j : Fin t => x.val j.val) (x.val t).1
      ((x.val t).2 i)) *
    G.p (x.val t).1 (x.val t).2 (x.val (t + 1)).1

def IsLaw (s : S) (σ : Profile G)
    (μ : @Measure (Run G) (runSpace G)) : Prop :=
  letI : MeasurableSpace (Run G) := runSpace G
  IsProbabilityMeasure μ ∧
    ∀ (x : Run G) (t : ℕ),
      μ (cylinder G x t) =
        if (x.val 0).1 = s then
          ∏ j ∈ Finset.range t, stepProbability G σ x j
        else 0

def Admissible (f : Player G.n → Run G → ℝ) : Prop :=
  letI : MeasurableSpace (Run G) := runSpace G
  ∀ i, Measurable (f i) ∧ ∃ B : ℝ, ∀ x, |f i x| ≤ B

def HasEquilibrium (f : Player G.n → Run G → ℝ) (ε : ℝ) : Prop :=
  letI : MeasurableSpace (Run G) := runSpace G
  ∃ σ : Profile G, ∀ s : S,
    ∃ μ : Measure (Run G), IsLaw G s σ μ ∧
      ∀ (i : Player G.n) (τ : Strategy G i),
        ∃ ν : Measure (Run G),
          IsLaw G s (Function.update σ i τ) ν ∧
          (∫ x, f i x ∂μ) ≥ (∫ x, f i x ∂ν) - ε

end BorelStochasticGame

open BorelStochasticGame

def Conjecture : Prop :=
  ∀ (S : Type) [Nonempty S] [Countable S] [DecidableEq S]
    (G : Game S) (f : Player G.n → Run G → ℝ),
    Admissible G f → ∀ ε : ℝ, 0 < ε → HasEquilibrium G f ε
