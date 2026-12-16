import Mathlib

noncomputable section

namespace RotationProjection

abbrev Word := List Bool

inductive Action where
  | keep
  | pop
  | push (bit : Bool)

def applyAction (a : Action) (s : Word) : Word :=
  match a with
  | .keep => s
  | .pop => s.tail
  | .push b => b :: s

structure Machine where
  states : ℕ
  start : Fin (states + 1)
  transition :
    Fin (states + 1) → Option Bool → Option Bool →
      Fin (states + 1) × Action × Action

abbrev Config (m : Machine) :=
  Fin (m.states + 1) × Word × Word

def step (m : Machine) (c : Config m) : Config m :=
  if c.1 = 0 then c
  else
    let t := m.transition c.1 c.2.1.head? c.2.2.head?
    (t.1, applyAction t.2.1 c.2.1, applyAction t.2.2 c.2.2)

def run (m : Machine) (x w : Word) (t : ℕ) : Config m :=
  (step m)^[t] (m.start, x, w)

def timeBound (c k n : ℕ) : ℕ :=
  c * (n + 1) ^ k

def InNP (L : Set Word) : Prop :=
  ∃ (m : Machine) (c k : ℕ),
    (∀ x w : Word,
      (run m x w (timeBound c k (x.length + w.length))).1 = 0) ∧
    ∀ x : Word, x ∈ L ↔
      ∃ w : Word, w.length ≤ timeBound c k x.length ∧
        (run m x w (timeBound c k (x.length + w.length))).2.1 = [true]

def Reduces (L K : Set Word) : Prop :=
  ∃ (m : Machine) (c k : ℕ),
    ∀ x : Word,
      let out := run m x [] (timeBound c k x.length)
      out.1 = 0 ∧ (x ∈ L ↔ out.2.1 ∈ K)

abbrev Pattern (n : ℕ) := Fin n → Fin n → Bool

def encode {n : ℕ} (S : Pattern n) : Word :=
  (List.ofFn fun i : Fin n => List.ofFn fun j : Fin n => S i j).flatten

abbrev Coordinates {n : ℕ} (S : Pattern n) :=
  {p : Fin n × Fin n // S p.1 p.2 = true}

def rotations (n : ℕ) : Set (Matrix (Fin n) (Fin n) ℝ) :=
  {X | X.transpose * X = 1 ∧ X.det = 1}

def project {n : ℕ} (S : Pattern n)
    (X : Matrix (Fin n) (Fin n) ℝ) : Coordinates S → ℝ :=
  fun p => X p.val.1 p.val.2

def convexLanguage : Set Word :=
  {x | ∃ (n : ℕ) (S : Pattern n), 3 ≤ n ∧ encode S = x ∧
    Convex ℝ (project S '' rotations n)}

end RotationProjection

def Conjecture : Prop :=
  ∀ L : Set RotationProjection.Word,
    RotationProjection.InNP L →
      RotationProjection.Reduces L RotationProjection.convexLanguage
