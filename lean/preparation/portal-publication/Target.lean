import Mathlib.Data.Nat.Basic

def gardenProgression404 (c : ℕ → Bool) (b : Bool) (k n : ℕ) : Prop :=
  ∃ a d : ℕ, 0 < a ∧ 0 < d ∧
    ∀ i : ℕ, i < k → a + i * d ≤ n ∧ c (a + i * d) = b

def gardenForces404 (k l n : ℕ) : Prop :=
  0 < n ∧ ∀ c : ℕ → Bool,
    gardenProgression404 c true k n ∨ gardenProgression404 c false l n

def gardenLeast404 (k l n : ℕ) : Prop :=
  gardenForces404 k l n ∧ ∀ m : ℕ, gardenForces404 k l m → n ≤ m

def wishpool_target_prop : Prop :=
  ∀ k l : ℕ, 2 ≤ l → l ≤ k →
    ∃ u v : ℕ, gardenLeast404 k l u ∧ gardenLeast404 (k + 1) (l - 1) v ∧ v ≤ u
