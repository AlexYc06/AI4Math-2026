import Mathlib

namespace Ai4Math

/-- At any fixed log-time phase, geometric one-period errors leave a
    constant offset. The input is the estimate, not the Navier–Stokes PDE. -/
theorem phase_offset (a : ℕ → ℝ) (m C q : ℝ) (hC : 0 ≤ C)
    (hq : 0 ≤ q) (hq1 : q < 1)
    (step : ∀ n : ℕ, |a (n+1) - a n - m| ≤ C * q ^ n) :
    ∃ b : ℝ, ∀ n : ℕ, |a n - (n : ℝ) * m - b| ≤ C * q ^ n / (1 - q) := by
  let x (n : ℕ) := a n - (n : ℝ) * m
  let d (n : ℕ) := C * q ^ n / (1 - q)
  have hd (n : ℕ) : 0 ≤ d n := by
    unfold d
    exact div_nonneg (mul_nonneg hC (pow_nonneg hq n)) (by linarith)
  have dec (n : ℕ) : d n - d (n+1) = C * q ^ n := by
    unfold d
    rw [pow_succ, ← sub_div, div_eq_iff (by linarith : 1 - q ≠ 0)]
    ring
  have dx (n : ℕ) : |x (n+1) - x n| ≤ d n - d (n+1) := by
    rw [dec]
    convert step n using 2
    unfold x
    push_cast
    ring
  have lo : Monotone (fun n => x n - d n) :=
    monotone_nat_of_le_succ (by
      intro n
      linarith [(abs_le.mp (dx n)).1])
  have hi : Antitone (fun n => x n + d n) :=
    antitone_nat_of_succ_le (by
      intro n
      linarith [(abs_le.mp (dx n)).2])
  have cross (i j : ℕ) : x i - d i ≤ x j + d j := by
    rcases le_total i j with h | h
    · exact (lo h).trans (by dsimp; linarith [hd j])
    · exact le_trans (by dsimp; linarith [hd i]) (hi h)
  let A := Set.range (fun n => x n - d n)
  have upper (j : ℕ) : ∀ y ∈ A, y ≤ x j + d j := by
    rintro _ ⟨i, rfl⟩
    exact cross i j
  have bound : BddAbove A := ⟨_, upper 0⟩
  refine ⟨sSup A, fun n => ?_⟩
  have l : x n - d n ≤ sSup A := le_csSup bound ⟨n, rfl⟩
  have u : sSup A ≤ x n + d n := csSup_le (Set.range_nonempty _) (upper n)
  change |x n - sSup A| ≤ d n
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Cubing an observed norm: a deterministic error bar, without dividing
    by the unknown coefficient. -/
theorem cube_error {x y ε : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : |x - y| ≤ ε) : |x^3 - y^3| ≤ 3 * ε * (y + ε)^2 := by
  have he : 0 ≤ ε := (abs_nonneg _).trans h
  have hxy : x ≤ y + ε := by linarith [(abs_le.mp h).2]
  have hy' : y ≤ y + ε := by linarith
  have h1 := mul_le_mul hxy hxy hx (by positivity)
  have h2 := mul_le_mul hxy hy' hy (by positivity)
  have h3 := mul_le_mul hy' hy' hy (by positivity)
  rw [show x^3 - y^3 = (x-y) * (x^2 + x*y + y^2) by ring,
    abs_mul, abs_of_nonneg (by positivity : 0 ≤ x^2 + x*y + y^2)]
  calc
    _ ≤ ε * (3 * (y + ε)^2) := mul_le_mul h (by nlinarith) (by positivity) he
    _ = _ := by ring

end Ai4Math
