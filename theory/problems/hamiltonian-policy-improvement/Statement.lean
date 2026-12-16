import Mathlib

namespace HamiltonianPolicyIteration

abbrev Policy (n k : ℕ) := Fin n → Fin k

structure MDP (n k : ℕ) where
  transition : Fin n → Fin k → Fin n → ℝ
  reward : Fin n → Fin k → ℝ
  discount : ℝ
  discount_nonneg : 0 ≤ discount
  discount_lt_one : discount < 1
  transition_nonneg : ∀ s a t, 0 ≤ transition s a t
  transition_sum : ∀ s a, ∑ t, transition s a t = 1

variable {n k : ℕ}

noncomputable def actionValue (M : MDP n k) (v : Fin n → ℝ)
    (s : Fin n) (a : Fin k) : ℝ :=
  M.reward s a + M.discount * (∑ t, M.transition s a t * v t)

def IsValue (M : MDP n k) (π : Policy n k) (v : Fin n → ℝ) : Prop :=
  ∀ s, v s = actionValue M v s (π s)

def Improves (M : MDP n k) (π π' : Policy n k) : Prop :=
  π ≠ π' ∧ ∃ v : Fin n → ℝ, IsValue M π v ∧
    ∀ s, π s ≠ π' s → v s < actionValue M v s (π' s)

def HasHamiltonianPath (M : MDP n k) : Prop :=
  ∃ order : Fin (k ^ n) ≃ Policy n k,
    ∀ i j : Fin (k ^ n), j.val = i.val + 1 →
      Improves M (order i) (order j)

end HamiltonianPolicyIteration

def Conjecture : Prop :=
  ∀ n k : ℕ, 1 ≤ n → 3 ≤ k →
    ∃ M : HamiltonianPolicyIteration.MDP n k,
      HamiltonianPolicyIteration.HasHamiltonianPath M
