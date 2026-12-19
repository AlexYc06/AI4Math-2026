import Mathlib

open MeasureTheory
open scoped Pointwise

namespace Ai4Math

/-- 三维球上的缩放公式：若 a>0，
∫_{B(0,R/a)} f(a x) dx = a⁻³ ∫_{B(0,R)} f(y) dy。 -/
theorem scaling_ball (f : (EuclideanSpace ℝ (Fin 3)) → ℝ) (a R : ℝ) (ha : 0 < a) :
    ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) (R / a), f (a • x)
      = (a ^ 3)⁻¹ * ∫ y in Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R, f y := by
  have hsmul : a • Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) (R / a) = Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R := by
    rw [smul_ball ha.ne' (0 : EuclideanSpace ℝ (Fin 3)) (R / a)]
    simp only [smul_zero, Real.norm_of_nonneg ha.le]
    have h : a * (R / a) = R := by field_simp
    rw [h]
  rw [MeasureTheory.Measure.setIntegral_comp_smul_of_pos (μ := volume) f
      (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) (R / a)) ha]
  rw [hsmul]
  simp [smul_eq_mul]

/-- 自相似场的主项缩放：u*(x) = τ^{-1/2} W(x/√τ)。 -/
theorem selfsim_scaling (W : (EuclideanSpace ℝ (Fin 3)) → ℝ) (τ : ℝ) (hτ : 0 < τ) (p : ℝ) :
    ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) (2 * Real.sqrt τ),
        |(τ ^ (-(1 / 2 : ℝ))) * W ((Real.sqrt τ)⁻¹ • x)| ^ p
      = τ ^ (-(p / 2) + 3 / 2) * ∫ y in Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) 2, |W y| ^ p := by
  have htwo : (2 : ℝ) / (Real.sqrt τ)⁻¹ = 2 * Real.sqrt τ := by field_simp
  have h := scaling_ball (fun y : EuclideanSpace ℝ (Fin 3) => |(τ ^ (-(1 / 2 : ℝ))) * W y| ^ p)
      ((Real.sqrt τ)⁻¹) 2 (by positivity)
  rw [htwo] at h
  rw [h]
  have hpow : (fun y : EuclideanSpace ℝ (Fin 3) => |(τ ^ (-(1 / 2 : ℝ))) * W y| ^ p)
      = fun y => τ ^ (-(p / 2)) * |W y| ^ p := by
    funext y
    rw [abs_mul, abs_of_pos (Real.rpow_pos_of_pos hτ _)]
    rw [Real.mul_rpow (Real.rpow_nonneg hτ.le _) (abs_nonneg _)]
    rw [← Real.rpow_mul hτ.le]
    ring_nf
  rw [hpow]
  rw [integral_const_mul]
  have h3 : (Real.sqrt τ) ^ 3 = τ ^ ((3 : ℝ) / 2) := by
    rw [Real.sqrt_eq_rpow]
    rw [← Real.rpow_natCast]
    rw [← Real.rpow_mul hτ.le]
    congr 1
    norm_num
  have hc : (((Real.sqrt τ)⁻¹) ^ 3)⁻¹ = τ ^ ((3 : ℝ) / 2) := by
    rw [inv_pow, inv_inv]
    exact h3
  rw [hc]
  rw [← mul_assoc, ← Real.rpow_add hτ]
  have hexp : (3 / 2 : ℝ) + -(p / 2) = -(p / 2) + 3 / 2 := by ring
  rw [hexp]

end Ai4Math
