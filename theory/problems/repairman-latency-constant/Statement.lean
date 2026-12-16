import Mathlib

noncomputable section

open MeasureTheory Filter Topology

namespace RepairmanLatency

abbrev Point := EuclideanSpace ℝ (Fin 2)

def unitSquare : Set Point :=
  {x | ∀ i, x i ∈ Set.Icc (0 : ℝ) 1}

def uniformSquare : Measure Point :=
  volume.restrict unitSquare

def samples (μ : Measure Point) (n : ℕ) : Measure (Fin n → Point) :=
  Measure.pi (fun _ : Fin n => μ)

def latency {n : ℕ} (x : Fin n → Point) (σ : Equiv.Perm (Fin n)) : ℝ :=
  ∑ i : Fin n, ∑ j : Fin n,
    if j.val = i.val + 1 then
      ((n - j.val : ℕ) : ℝ) * dist (x (σ i)) (x (σ j))
    else 0

def cycleLength {n : ℕ} (x : Fin n → Point) (σ : Equiv.Perm (Fin n)) : ℝ :=
  ∑ i : Fin n, ∑ j : Fin n,
    if j.val = (i.val + 1) % n then
      dist (x (σ i)) (x (σ j))
    else 0

def optimalLatency {n : ℕ} (x : Fin n → Point) : ℝ :=
  ⨅ σ : Equiv.Perm (Fin n), latency x σ

def optimalCycle {n : ℕ} (x : Fin n → Point) : ℝ :=
  ⨅ σ : Equiv.Perm (Fin n), cycleLength x σ

def meanLatency (μ : Measure Point) (n : ℕ) : ℝ :=
  ∫ x, optimalLatency x ∂(samples μ n)

def meanCycle (n : ℕ) : ℝ :=
  ∫ x, optimalCycle x ∂(samples uniformSquare n)

def density (μ : Measure Point) (x : Point) : ℝ :=
  (μ.rnDeriv (volume : Measure Point) x).toReal

def gamma (μ : Measure Point) (K : Set Point) : ℝ :=
  ∫ x in K, ∫ y in K,
    Real.sqrt (density μ x) * density μ y *
      (if density μ y < density μ x then (1 : ℝ)
       else if density μ y = density μ x then 1 / 2 else 0)

end RepairmanLatency

open RepairmanLatency

def Conjecture : Prop :=
  ∃ β : ℝ, 0 < β ∧
    Tendsto (fun n : ℕ => meanCycle n / Real.sqrt (n : ℝ))
      atTop (𝓝 β) ∧
    ∀ (μ : Measure Point) [IsProbabilityMeasure μ] (K : Set Point),
      IsCompact K → μ K = 1 →
      Tendsto
        (fun n : ℕ =>
          meanLatency μ n / ((n : ℝ) * Real.sqrt (n : ℝ)))
        atTop (𝓝 (β * gamma μ K))
