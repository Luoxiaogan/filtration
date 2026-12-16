import Mathlib

namespace BoundedSubdeterminants

def modular {k n : ℕ} (Δ : ℕ) (A : Matrix (Fin k) (Fin n) ℤ) : Prop :=
  (∃ rows : Fin n ↪ Fin k, (A.submatrix rows id).det ≠ 0) ∧
  ∀ rows : Fin n ↪ Fin k, (A.submatrix rows id).det.natAbs ≤ Δ

def feasible {k n : ℕ} (A : Matrix (Fin k) (Fin n) ℤ)
    (b : Fin k → ℤ) (x : Fin n → ℤ) : Prop :=
  ∀ i, ∑ j, A i j * x j ≤ b i

def objective {n : ℕ} (c x : Fin n → ℤ) : ℤ :=
  ∑ j, c j * x j

def encodeNat (a : ℕ) : List Bool :=
  let bits := (Nat.digits 2 a).map (fun d => decide (d = 1))
  List.replicate bits.length true ++ [false] ++ bits

def encodeInt (a : ℤ) : List Bool :=
  decide (a < 0) :: encodeNat a.natAbs

def encodeVector {n : ℕ} (v : Fin n → ℤ) : List Bool :=
  (List.ofFn v).flatMap encodeInt

def encodeInput {k n : ℕ} (A : Matrix (Fin k) (Fin n) ℤ)
    (b : Fin k → ℤ) (c : Fin n → ℤ) : List Bool :=
  encodeNat k ++ encodeNat n ++
    (List.ofFn (fun i => encodeVector (A i))).flatten ++
    encodeVector b ++ encodeVector c

def correct {k n : ℕ} (A : Matrix (Fin k) (Fin n) ℤ)
    (b : Fin k → ℤ) (c : Fin n → ℤ) (out : List Bool) : Prop :=
  (out = [false, false] ∧ ¬ ∃ x, feasible A b x) ∨
  (out = [false, true] ∧
    ∀ z : ℤ, ∃ x, feasible A b x ∧ objective c x < z) ∨
  (∃ x, out = true :: encodeVector x ∧ feasible A b x ∧
    ∀ y, feasible A b y → objective c x ≤ objective c y)

structure Machine where
  states : ℕ
  initial : Fin states
  transition : Fin states → Option Bool → Option Bool →
    Option (Fin states × List Bool × List Bool)

structure Configuration (M : Machine) where
  state : Fin M.states
  left : List Bool
  right : List Bool

def start (M : Machine) (input : List Bool) : Configuration M :=
  ⟨M.initial, input, []⟩

def step (M : Machine) (s : Configuration M) : Option (Configuration M) :=
  match M.transition s.state s.left.head? s.right.head? with
  | none => none
  | some (q, u, v) =>
    some ⟨q, u ++ s.left.drop 1, v ++ s.right.drop 1⟩

def run (M : Machine) (s : Configuration M) : ℕ → Configuration M
  | 0 => s
  | t + 1 =>
    let previous := run M s t
    (step M previous).getD previous

def solves (Δ : ℕ) (M : Machine) (C d : ℕ) : Prop :=
  ∀ (k n : ℕ) (A : Matrix (Fin k) (Fin n) ℤ)
    (b : Fin k → ℤ) (c : Fin n → ℤ),
    modular Δ A →
    let input := encodeInput A b c
    let result := run M (start M input) (C * (input.length + 1) ^ d)
    step M result = none ∧ correct A b c result.right

end BoundedSubdeterminants

def Conjecture : Prop :=
  ∀ Δ : ℕ, 0 < Δ →
    ∃ (M : BoundedSubdeterminants.Machine) (C d : ℕ),
      BoundedSubdeterminants.solves Δ M C d
