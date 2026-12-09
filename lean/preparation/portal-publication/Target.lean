import Mathlib

open scoped BigOperators Matrix

/-- The squared Frobenius norm of a complex square matrix. -/
noncomputable def frobeniusSq {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ∑ i, ∑ j, Complex.normSq (A i j)

/-- The deformed commutator in equation (2). -/
noncomputable def qDeformedCommutator {n : ℕ} (q : ℝ)
    (A B : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  A * B - (q : ℂ) • (B * A)

/-- The proposed coefficient in equations (24) and (26), for n at least two. -/
noncomputable def conjectureTwoCoefficient (n : ℕ) (q : ℝ) : ℝ :=
  let g := ((n : ℝ) ^ 2 - 3 * n + 3) / (n * (n - 1))
  max (g * (1 - q) ^ 2) (1 + q ^ 2)

/-- Conjecture 2, including the upper bound and its attainment by a nonzero pair. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (q : ℝ), q ≤ 0 →
    (∀ A B : Matrix (Fin n) (Fin n) ℂ, (Matrix.trace A = 0 ∨ Matrix.trace B = 0) →
      frobeniusSq (qDeformedCommutator q A B) ≤
        conjectureTwoCoefficient n q * frobeniusSq A * frobeniusSq B) ∧
    (∃ A B : Matrix (Fin n) (Fin n) ℂ,
      A ≠ 0 ∧ B ≠ 0 ∧ (Matrix.trace A = 0 ∨ Matrix.trace B = 0) ∧
      frobeniusSq (qDeformedCommutator q A B) =
        conjectureTwoCoefficient n q * frobeniusSq A * frobeniusSq B)
