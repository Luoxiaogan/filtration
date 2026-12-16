import Mathlib

noncomputable section

namespace IIDProphet

open MeasureTheory

structure RewardLaw where
  μ : Measure ℝ
  probability : IsProbabilityMeasure μ
  nonnegative : ∀ᵐ x ∂μ, 0 ≤ x
  finiteMean : Integrable (fun x : ℝ => x) μ
  positiveMean : 0 < ∫ x : ℝ, x ∂μ

attribute [instance] RewardLaw.probability

def online (F : RewardLaw) : ℕ → ℕ → ℝ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | n + 1, k + 1 =>
      ∫ x : ℝ, max (online F n (k + 1)) (x + online F n k) ∂F.μ

def topSum (k n : ℕ) (x : Fin n → ℝ) : ℝ :=
  sSup {r : ℝ | ∃ S : Finset (Fin n),
    S.card ≤ k ∧ r = ∑ i ∈ S, x i}

def prophet (F : RewardLaw) (k n : ℕ) : ℝ :=
  ∫ x : Fin n → ℝ, topSum k n x
    ∂(Measure.pi (fun _ : Fin n => F.μ))

def guarantee (k n : ℕ) : ℝ :=
  ⨅ F : RewardLaw, online F n k / prophet F k n

end IIDProphet

def Conjecture : Prop :=
  ∀ k : ℕ, 1 < k →
    Filter.Tendsto (fun n : ℕ => IIDProphet.guarantee k (n + 1))
      Filter.atTop
      (nhds (⨅ n : ℕ, IIDProphet.guarantee k (n + 1)))
