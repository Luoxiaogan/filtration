import Mathlib

open MeasureTheory
open scoped BigOperators Classical

namespace ServiceCovariance

abbrev State (n : ℕ) := Fin n → ℕ → ℝ

def Valid {n : ℕ} (x : State n) : Prop :=
  (∀ i k, 0 ≤ x i k) ∧
  (∀ i k, x i (k + 1) ≤ x i k) ∧
  (∀ i, ∃ m : ℕ, ∀ k ≥ m, x i k = 0) ∧
  (∀ i j, x i 1 ≤ x j 0)

def Chosen {n : ℕ} (x : State n) (i : Fin n) : Prop :=
  (∀ j, x i 0 ≤ x j 0) ∧
  (∀ j, x j 0 = x i 0 → i ≤ j)

noncomputable def insertJob {n : ℕ} (x : State n) (s : ℝ) :
    State n :=
  fun i k =>
    if Chosen x i then
      match k with
      | 0 => x i 0 + s
      | k + 1 => x i k
    else x i k

noncomputable def transition {n : ℕ}
    (z : State n × (ℝ × ℝ)) : State n :=
  fun i k => max 0 (insertJob z.1 z.2.1 i k - z.2.2)

noncomputable def residual {n : ℕ} (x : State n) (i : Fin n) : ℝ :=
  if x i 0 = 0 then 0
  else sInf {r : ℝ | 0 < r ∧ ∃ k : ℕ, x i k = r}

noncomputable def busy {n : ℕ} (x : State n) : ℝ :=
  ∑ i : Fin n, if 0 < residual x i then (1 : ℝ) else 0

noncomputable def work {n : ℕ} (x : State n) : ℝ :=
  ∑ i : Fin n, residual x i

def ExponentialGaps (rate : ℝ) (A : Measure ℝ) : Prop :=
  (∀ᵐ t ∂A, 0 < t) ∧
  ∀ t : ℝ, 0 ≤ t →
    A (Set.Ioi t) = ENNReal.ofReal (Real.exp (-rate * t))

def Stationary {n : ℕ} (π : Measure (State n))
    (G A : Measure ℝ) : Prop :=
  (∀ᵐ x ∂π, Valid x) ∧
  Measurable (transition (n := n)) ∧
  Measure.map (transition (n := n)) (π.prod (G.prod A)) = π

end ServiceCovariance

open ServiceCovariance

def Conjecture : Prop :=
  ∀ (n : ℕ) (rate : ℝ) (G A : Measure ℝ)
    (π : Measure (State n)),
    0 < n →
    0 < rate →
    IsProbabilityMeasure G →
    IsProbabilityMeasure A →
    IsProbabilityMeasure π →
    (∀ᵐ s ∂G, 0 ≤ s) →
    Integrable (fun s : ℝ => s) G →
    Integrable (fun s : ℝ => s ^ 2) G →
    0 < (∫ s : ℝ, s ∂G) →
    rate * (∫ s : ℝ, s ∂G) < (n : ℝ) →
    ExponentialGaps rate A →
    Stationary π G A →
    Integrable (busy (n := n)) π →
    Integrable (work (n := n)) π →
    Integrable (fun x : State n => busy x * work x) π →
    (∫ x : State n, busy x ∂π) * (∫ x : State n, work x ∂π) ≤
      ∫ x : State n, busy x * work x ∂π
