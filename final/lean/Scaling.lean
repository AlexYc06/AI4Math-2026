import Mathlib

open MeasureTheory
open scoped Pointwise

namespace Ai4Math

/-- 三维球上的缩放公式：若 a>0，
∫_{B(0,R/a)} f(a x) dx = a⁻³ ∫_{B(0,R)} f(y) dy。 -/
theorem scaling_ball (f : (Fin 3 → ℝ) → ℝ) (a R : ℝ) (ha : 0 < a) :
    ∫ x in Metric.ball (0 : Fin 3 → ℝ) (R / a), f (a • x)
      = (a ^ 3)⁻¹ * ∫ y in Metric.ball (0 : Fin 3 → ℝ) R, f y := by
  have hsmul : a • Metric.ball (0 : Fin 3 → ℝ) (R / a) = Metric.ball (0 : Fin 3 → ℝ) R := by
    rw [smul_ball ha.ne' (0 : Fin 3 → ℝ) (R / a)]
    simp only [smul_zero, Real.norm_of_nonneg ha.le]
    have h : a * (R / a) = R := by field_simp
    rw [h]
  rw [MeasureTheory.Measure.setIntegral_comp_smul_of_pos (μ := volume) f
      (Metric.ball (0 : Fin 3 → ℝ) (R / a)) ha]
  rw [hsmul]
  simp [smul_eq_mul]

end Ai4Math
