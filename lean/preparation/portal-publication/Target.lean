import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

open scoped BigOperators Topology

/-- The sum of all entries after scaling by row and column phases. -/
noncomputable def DeVosDeBaerdemackerUnitaryScaling.scalingSum {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ)
    (x : (Fin n → ℝ) × (Fin n → ℝ)) : ℂ :=
  ∑ j, ∑ k, Complex.exp (((x.1 j + x.2 k : ℝ) : ℂ) * Complex.I) * A j k

/-- The potential of Appendix B, using the scaled entries from equation (8). -/
noncomputable def DeVosDeBaerdemackerUnitaryScaling.landscape {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ)
    (x : (Fin n → ℝ) × (Fin n → ℝ)) : ℝ :=
  (n : ℝ) ^ 2 - ‖DeVosDeBaerdemackerUnitaryScaling.scalingSum A x‖ ^ 2

/-- Every local minimum of the phase potential for a fixed unitary is global. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ), A ∈ Matrix.unitaryGroup (Fin n) ℂ →
    ∀ x, IsLocalMin (DeVosDeBaerdemackerUnitaryScaling.landscape A) x →
      ∀ y, DeVosDeBaerdemackerUnitaryScaling.landscape A x ≤
        DeVosDeBaerdemackerUnitaryScaling.landscape A y
