import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let spectralNorm (n : ℕ) (M : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
    sSup {r : ℝ | ∃ x : Fin n → ℂ,
      (∑ j : Fin n, ‖x j‖ ^ 2) = 1 ∧
      r = Real.sqrt (∑ i : Fin n, ‖∑ j : Fin n, M i j * x j‖ ^ 2)}
  let weightedGap (n : ℕ) (a b : Fin n → ℂ) (W : Matrix (Fin n) (Fin n) ℂ) :
      Matrix (Fin n) (Fin n) ℂ :=
    fun i j => W i j * (a i - b j)
  let unitary (n : ℕ) (W : Matrix (Fin n) (Fin n) ℂ) : Prop :=
    W.conjTranspose * W = 1
  let permCost (n : ℕ) (a b : Fin n → ℂ) (σ : Equiv.Perm (Fin n)) : ℝ :=
    spectralNorm n (fun i j => if σ i = j then a i - b j else 0)
  ∃ c : ℝ,
    (∀ (n : ℕ), 1 ≤ n → ∀ (a b : Fin n → ℂ),
      ∃ σ : Equiv.Perm (Fin n),
        (∀ τ : Equiv.Perm (Fin n), permCost n a b σ ≤ permCost n a b τ) ∧
        (∀ W : Matrix (Fin n) (Fin n) ℂ, unitary n W →
          permCost n a b σ ≤ c * spectralNorm n (weightedGap n a b W))) ∧
    (∀ d : ℝ, d < c →
      ∃ (n : ℕ) (a b : Fin n → ℂ) (W : Matrix (Fin n) (Fin n) ℂ),
        1 ≤ n ∧ unitary n W ∧
        ∀ σ : Equiv.Perm (Fin n),
          d * spectralNorm n (weightedGap n a b W) < permCost n a b σ)
