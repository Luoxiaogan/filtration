import Mathlib

namespace FiltrationOR.ImpartialSelection

/-- Each participant nominates exactly one other participant. -/
structure Profile (n : ℕ) where
  vote : Fin n → Fin n
  noSelf : ∀ i : Fin n, vote i ≠ i

/-- The number of nominations received by participant `i`. -/
def indegree {n : ℕ} (g : Profile n) (i : Fin n) : ℕ :=
  (Finset.univ.filter (fun j : Fin n => g.vote j = i)).card

/-- The maximum indegree Δ(G). -/
def maxIndegree {n : ℕ} (g : Profile n) : ℕ :=
  Finset.univ.sup (fun i : Fin n => indegree g i)

/-- A rule assigns each profile a point in the probability simplex over
participants, representing the distribution of a single winner. -/
structure Rule (n : ℕ) where
  p : Profile n → Fin n → ℝ
  nonneg : ∀ (g : Profile n) (i : Fin n), 0 ≤ p g i
  total : ∀ g : Profile n, (∑ i : Fin n, p g i) = 1

/-- Changing only a participant's outgoing nomination leaves that
participant's own winning probability unchanged. -/
def Impartial {n : ℕ} (r : Rule n) : Prop :=
  ∀ (i : Fin n) (g h : Profile n),
    (∀ j : Fin n, j ≠ i → g.vote j = h.vote j) →
      r.p g i = r.p h i

/-- The expected indegree of the winner under rule `r` on profile `g`. -/
noncomputable def expectedIndegree {n : ℕ} (r : Rule n) (g : Profile n) : ℝ :=
  ∑ i : Fin n, r.p g i * (indegree g i : ℝ)

end FiltrationOR.ImpartialSelection

open FiltrationOR.ImpartialSelection

/--
The open question in Section 5 of Cembrano, Fischer and Klimm,
*Improved Bounds for Single-Nomination Impartial Selection*
(https://arxiv.org/pdf/2305.09998), using the model of Section 2.

For every positive ε, every sufficiently large population admits an
impartial rule achieving a (3/4 − ε) guarantee on every legal profile.
-/
def Conjecture : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, 2 ≤ N ∧
      ∀ n : ℕ, N ≤ n →
        ∃ r : Rule n, Impartial r ∧
          ∀ g : Profile n,
            ((3 : ℝ) / 4 - ε) * (maxIndegree g : ℝ) ≤ expectedIndegree r g
