import Mathlib

open MeasureTheory Filter Topology
open scoped ContDiff

namespace SmoothLloyd

abbrev Point := EuclideanSpace ℝ (Fin 2)

abbrev Configuration (N : ℕ) := Fin N → Point

def square : Set Point :=
  {x | ∀ k : Fin 2, 0 ≤ x k ∧ x k ≤ 1}

def IsDensity (f : Point → ℝ) : Prop :=
  (∃ U : Set Point, IsOpen U ∧ square ⊆ U ∧
    ContDiffOn ℝ ∞ f U) ∧
  (∀ x ∈ square, 0 < f x) ∧
  (∫ x in square, f x ∂volume) = 1

def Admissible {N : ℕ} (Y : Configuration N) : Prop :=
  Function.Injective Y ∧ ∀ i, Y i ∈ square

def cell {N : ℕ} (Y : Configuration N) (w : Fin N → ℝ)
    (i : Fin N) : Set Point :=
  {x | x ∈ square ∧ ∀ j : Fin N, j ≠ i →
    ‖x - Y i‖ ^ 2 - w i < ‖x - Y j‖ ^ 2 - w j}

noncomputable def mass (f : Point → ℝ) (A : Set Point) : ℝ :=
  ∫ x in A, f x ∂volume

noncomputable def moment (f : Point → ℝ) (A : Set Point) : Point :=
  ∫ x in A, f x • x ∂volume

inductive Rule where
  | optimal
  | uniform

def ValidWeights {N : ℕ} (r : Rule) (f : Point → ℝ)
    (Y : Configuration N) (w : Fin N → ℝ) : Prop :=
  match r with
  | .optimal => ∀ i, w i = 0
  | .uniform => ∀ i, mass f (cell Y w i) = 1 / (N : ℝ)

def Step {N : ℕ} (r : Rule) (f : Point → ℝ)
    (Y Z : Configuration N) : Prop :=
  Admissible Y ∧ Admissible Z ∧
  ∃ w : Fin N → ℝ, ValidWeights r f Y w ∧
    ∀ i : Fin N,
      0 < mass f (cell Y w i) ∧
      Z i = (mass f (cell Y w i))⁻¹ • moment f (cell Y w i)

def Orbit {N : ℕ} (r : Rule) (f : Point → ℝ)
    (Y₀ : Configuration N) (Y : ℕ → Configuration N) : Prop :=
  Y 0 = Y₀ ∧ ∀ n : ℕ, Step r f (Y n) (Y (n + 1))

end SmoothLloyd

open SmoothLloyd

def Conjecture : Prop :=
  ∀ f : Point → ℝ, IsDensity f →
  ∀ N : ℕ, 0 < N →
  ∀ Y₀ : Configuration N, Admissible Y₀ →
  ∀ r : Rule,
    (∃ Y : ℕ → Configuration N, Orbit r f Y₀ Y) ∧
    (∀ Y : ℕ → Configuration N, Orbit r f Y₀ Y →
      ∃ L : Configuration N, Tendsto Y atTop (𝓝 L))
