import Mathlib

/-!
# Hermite–Hadamard and Bullen Inequalities (Simić's Theorem 1)

This module defines Simić's linear endpoint–midpoint functional
\[
  N_f(a, b; \alpha, \beta) := \alpha \bigl(f(a) + f(b)\bigr) + \beta f\!\left(\frac{a + b}{2}\right)
\]
and proves:
- `hermite_hadamard_right`: The right-hand side of the classical Hermite–Hadamard inequality
  for continuous convex functions on `[a, b]` (`a < b`).
- `simic_theorem1`: Bullen's inequality (1978) / Simić's Theorem 1 (2018), stating that
  `(1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b (1/4) (1/2)`.
- `simicN_mono_alpha`: For `2 * α + β = 1` and `1/4 ≤ α`, `N_f(a, b; 1/4, 1/2) ≤ N_f(a, b; α, β)`.
-/

open MeasureTheory intervalIntegral Set

namespace SimicHH

/-- Simić's linear endpoint–midpoint functional:
`N_f(a, b; α, β) = α * (f a + f b) + β * f ((a + b) / 2)`. -/
noncomputable def simicN (f : ℝ → ℝ) (a b α β : ℝ) : ℝ :=
  α * (f a + f b) + β * f ((a + b) / 2)

/-- Midpoint convexity implies `f a + f b - 2 * f ((a + b) / 2) ≥ 0`. -/
lemma midpoint_gap_nonneg {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hconv : ConvexOn ℝ (Icc a b) f) :
    0 ≤ f a + f b - 2 * f ((a + b) / 2) := by
  have hm := hconv.2 (left_mem_Icc.mpr hab) (right_mem_Icc.mpr hab)
    (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  simp only [smul_eq_mul] at hm
  have heq : (1 / 2 : ℝ) * a + (1 / 2) * b = (a + b) / 2 := by ring
  rw [heq] at hm
  linarith

/-- Monotonicity of `simicN f a b α β` in `α` along the affine line `2 * α + β = 1`. -/
lemma simicN_mono_of_quarter_le {f : ℝ → ℝ} {a b α β : ℝ} (hab : a ≤ b)
    (hconv : ConvexOn ℝ (Icc a b) f) (hnorm : 2 * α + β = 1) (hα : (1 : ℝ) / 4 ≤ α) :
    simicN f a b (1 / 4) (1 / 2) ≤ simicN f a b α β := by
  have hmid := midpoint_gap_nonneg hab hconv
  have hβ : β = 1 - 2 * α := by linarith
  unfold simicN
  rw [hβ]
  nlinarith

/-- Right-hand side of the classical Hermite–Hadamard inequality for a continuous convex function
on `[a, b]` with `a < b`:
`(1 / (b - a)) * ∫ t in a..b, f t ≤ (f a + f b) / 2`. -/
theorem hermite_hadamard_right {f : ℝ → ℝ} {a b : ℝ} (hab : a < b)
    (hconv : ConvexOn ℝ (Icc a b) f) (hcont : ContinuousOn f (Icc a b)) :
    (1 / (b - a)) * ∫ t in a..b, f t ≤ (f a + f b) / 2 := by
  have hba : 0 < b - a := sub_pos.mpr hab
  have hpoint : ∀ x ∈ Icc a b,
      f x ≤ ((b - x) / (b - a)) * f a + ((x - a) / (b - a)) * f b := by
    intro x hx
    have h1 : 0 ≤ (b - x) / (b - a) := div_nonneg (sub_nonneg.mpr hx.2) hba.le
    have h2 : 0 ≤ (x - a) / (b - a) := div_nonneg (sub_nonneg.mpr hx.1) hba.le
    have hsum : (b - x) / (b - a) + (x - a) / (b - a) = 1 := by
      field_simp [hba.ne']; ring
    have heq : ((b - x) / (b - a)) * a + ((x - a) / (b - a)) * b = x := by
      field_simp [hba.ne']; ring
    have hle := hconv.2 (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) h1 h2 hsum
    simp only [smul_eq_mul] at hle
    rwa [heq] at hle
  have hfi : IntervalIntegrable f volume a b :=
    (hcont.mono (by rw [uIcc_of_le hab.le])).intervalIntegrable
  have hlin_int : IntervalIntegrable
      (fun x : ℝ => ((b - x) / (b - a)) * f a + ((x - a) / (b - a)) * f b) volume a b :=
    Continuous.intervalIntegrable (by fun_prop) a b
  have hint_le : ∫ t in a..b, f t ≤
      ∫ t in a..b, (((b - t) / (b - a)) * f a + ((t - a) / (b - a)) * f b) :=
    integral_mono_on hab.le hfi hlin_int hpoint
  have hlin_eval :
      ∫ t in a..b, (((b - t) / (b - a)) * f a + ((t - a) / (b - a)) * f b) =
        (b - a) * ((f a + f b) / 2) := by
    have hlin_eq : (fun t : ℝ => ((b - t) / (b - a)) * f a + ((t - a) / (b - a)) * f b) =
        fun t => ((f b - f a) / (b - a)) * t + (b * f a - a * f b) / (b - a) := by
      ext t; field_simp [hba.ne']; ring
    rw [hlin_eq]
    rw [integral_add (Continuous.intervalIntegrable (by fun_prop) a b)
                     (Continuous.intervalIntegrable (by fun_prop) a b)]
    rw [intervalIntegral.integral_const_mul, integral_id, intervalIntegral.integral_const]
    simp only [smul_eq_mul]
    field_simp [hba.ne']
    ring
  rw [hlin_eval] at hint_le
  have hdiv : (1 / (b - a)) * (∫ t in a..b, f t) ≤ (1 / (b - a)) * ((b - a) * ((f a + f b) / 2)) :=
    mul_le_mul_of_nonneg_left hint_le (by positivity)
  have hsimp : (1 / (b - a)) * ((b - a) * ((f a + f b) / 2)) = (f a + f b) / 2 := by
    field_simp [hba.ne']
  linarith

/-- Bullen's inequality (1978) / Simić's Theorem 1 (2018):
For any continuous convex function `f` on `[a, b]` with `a < b`,
`(1 / (b - a)) * ∫ t in a..b, f t ≤ (1/4) * (f a + f b) + (1/2) * f ((a + b) / 2)`. -/
theorem simic_theorem1 {f : ℝ → ℝ} {a b : ℝ} (hab : a < b)
    (hconv : ConvexOn ℝ (Icc a b) f) (hcont : ContinuousOn f (Icc a b)) :
    (1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b (1 / 4) (1 / 2) := by
  set m := (a + b) / 2 with hm_def
  have ham : a < m := by linarith
  have hmb : m < b := by linarith
  have hsub1 : Icc a m ⊆ Icc a b := Icc_subset_Icc_right hmb.le
  have hsub2 : Icc m b ⊆ Icc a b := Icc_subset_Icc_left ham.le
  have h1 := hermite_hadamard_right ham (hconv.subset hsub1 (convex_Icc a m)) (hcont.mono hsub1)
  have h2 := hermite_hadamard_right hmb (hconv.subset hsub2 (convex_Icc m b)) (hcont.mono hsub2)
  have hi1 : IntervalIntegrable f volume a m :=
    (hcont.mono (by rw [uIcc_of_le ham.le]; exact hsub1)).intervalIntegrable
  have hi2 : IntervalIntegrable f volume m b :=
    (hcont.mono (by rw [uIcc_of_le hmb.le]; exact hsub2)).intervalIntegrable
  have hsplit : ∫ t in a..b, f t = (∫ t in a..m, f t) + ∫ t in m..b, f t :=
    (integral_add_adjacent_intervals hi1 hi2).symm
  have hba : 0 < b - a := sub_pos.mpr hab
  have hma : m - a = (b - a) / 2 := by rw [hm_def]; ring
  have hbm : b - m = (b - a) / 2 := by rw [hm_def]; ring
  have hi1_bound : ∫ t in a..m, f t ≤ ((b - a) / 2) * ((f a + f m) / 2) := by
    rw [hma] at h1
    have hpos : 0 < (b - a) / 2 := by positivity
    calc ∫ t in a..m, f t
        = ((b - a) / 2) * ((1 / ((b - a) / 2)) * ∫ t in a..m, f t) := by field_simp [hpos.ne']
      _ ≤ ((b - a) / 2) * ((f a + f m) / 2) := mul_le_mul_of_nonneg_left h1 hpos.le
  have hi2_bound : ∫ t in m..b, f t ≤ ((b - a) / 2) * ((f m + f b) / 2) := by
    rw [hbm] at h2
    have hpos : 0 < (b - a) / 2 := by positivity
    calc ∫ t in m..b, f t
        = ((b - a) / 2) * ((1 / ((b - a) / 2)) * ∫ t in m..b, f t) := by field_simp [hpos.ne']
      _ ≤ ((b - a) / 2) * ((f m + f b) / 2) := mul_le_mul_of_nonneg_left h2 hpos.le
  rw [hsplit, simicN, ← hm_def]
  have hsum : (∫ t in a..m, f t) + (∫ t in m..b, f t) ≤
      (b - a) * ((1 / 4) * (f a + f b) + (1 / 2) * f m) := by linarith
  calc (1 / (b - a)) * ((∫ t in a..m, f t) + ∫ t in m..b, f t)
      ≤ (1 / (b - a)) * ((b - a) * ((1 / 4) * (f a + f b) + (1 / 2) * f m)) :=
        mul_le_mul_of_nonneg_left hsum (by positivity)
    _ = (1 / 4) * (f a + f b) + (1 / 2) * f m := by field_simp [hba.ne']

end SimicHH
