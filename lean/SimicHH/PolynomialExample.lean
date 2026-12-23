import SimicHH.HermiteHadamard

/-!
# Explicit Degree-6 Polynomial Example Beating Simić's Lower Bound

Slavko Simić (2016/2018) reported the lower bound `α* ≥ 0.18128` using the function
`g(t) = (4/35) * t^(7/2) - t^4/12` on `[0, 1]`, which is only `C^3([0, 1])` (its fourth derivative
blows up as `t → 0⁺`).

Here we formally verify that the explicit **degree-6 polynomial**
\[
  p_2(u) := \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}
\]
(whose second derivative is `p_2''(u) = (1 - u^2)^2 ≥ 0`):
1. Is `C^∞` on all of `ℝ` (`p2_contDiff`).
2. Is convex on `[-1, 1]` (`p2_convexOn`).
3. Achieves the exact ratio `29 / 154` (`p2_ratio`).
4. Strictly exceeds Simić's reported bound `0.18128` (and `1/6`) (`p2_beats_simic_bound`).
-/

open MeasureTheory intervalIntegral Set

namespace SimicHH

/-- Explicit degree-6 polynomial with `p2''(u) = (1 - u^2)^2 ≥ 0`. -/
noncomputable def p2 (u : ℝ) : ℝ := u ^ 2 / 2 - u ^ 4 / 6 + u ^ 6 / 30

/-- `p2` is infinitely differentiable (`C^∞`) on all of `ℝ`. -/
theorem p2_contDiff : ContDiff ℝ (⊤ : ℕ∞) p2 := by
  unfold p2; fun_prop

/-- `p2` is convex on all of `ℝ` (since `p2''(u) = (1 - u^2)^2 ≥ 0` for every `u ∈ ℝ`). -/
theorem p2_convexOn : ConvexOn ℝ univ p2 := by
  have hdiff1 : ∀ u : ℝ, HasDerivAt p2 (u - 2 / 3 * u ^ 3 + 1 / 5 * u ^ 5) u := by
    intro u
    unfold p2
    have h1 : HasDerivAt (fun x : ℝ => x ^ 2 / 2) u u := by
      convert ((hasDerivAt_pow 2 u).div_const 2) using 1; ring
    have h2 : HasDerivAt (fun x : ℝ => x ^ 4 / 6) (2 / 3 * u ^ 3) u := by
      convert ((hasDerivAt_pow 4 u).div_const 6) using 1; ring
    have h3 : HasDerivAt (fun x : ℝ => x ^ 6 / 30) (1 / 5 * u ^ 5) u := by
      convert ((hasDerivAt_pow 6 u).div_const 30) using 1; ring
    exact (h1.sub h2).add h3
  have hderiv1 : deriv p2 = fun u => u - 2 / 3 * u ^ 3 + 1 / 5 * u ^ 5 := by
    ext u; exact (hdiff1 u).deriv
  have hdiff2 : ∀ u : ℝ,
      HasDerivAt (fun x : ℝ => x - 2 / 3 * x ^ 3 + 1 / 5 * x ^ 5) ((1 - u ^ 2) ^ 2) u := by
    intro u
    have h1 : HasDerivAt (fun x : ℝ => x) 1 u := hasDerivAt_id u
    have h2 : HasDerivAt (fun x : ℝ => 2 / 3 * x ^ 3) (2 * u ^ 2) u := by
      convert ((hasDerivAt_pow 3 u).const_mul (2 / 3 : ℝ)) using 1; ring
    have h3 : HasDerivAt (fun x : ℝ => 1 / 5 * x ^ 5) (u ^ 4) u := by
      convert ((hasDerivAt_pow 5 u).const_mul (1 / 5 : ℝ)) using 1; ring
    have h := (h1.sub h2).add h3
    have hval : 1 - 2 * u ^ 2 + u ^ 4 = (1 - u ^ 2) ^ 2 := by ring
    exact hval ▸ h
  apply convexOn_of_deriv2_nonneg convex_univ
  · exact p2_contDiff.continuous.continuousOn
  · intro u _
    exact (hdiff1 u).differentiableAt.differentiableWithinAt
  · intro u _
    rw [interior_univ, hderiv1]
    exact (hdiff2 u).differentiableAt.differentiableWithinAt
  · intro u _
    change 0 ≤ deriv (deriv p2) u
    rw [hderiv1, (hdiff2 u).deriv]
    exact sq_nonneg (1 - u ^ 2)

/-- Exact evaluation of Simić's ratio `F_{p2}(-1, 1) = 29 / 154`. -/
theorem p2_ratio :
    ((1 / 2 : ℝ) * (∫ u in (-1 : ℝ)..1, p2 u) - p2 0) /
      (p2 (-1) + p2 1 - 2 * p2 0) = 29 / 154 := by
  have hint : ∫ u in (-1 : ℝ)..1, p2 u = 29 / 105 := by
    unfold p2
    have h1 : ∫ u in (-1 : ℝ)..1, u ^ 2 / 2 = (1 : ℝ) / 3 := by
      rw [intervalIntegral.integral_div, integral_pow]; norm_num
    have h2 : ∫ u in (-1 : ℝ)..1, u ^ 4 / 6 = (1 : ℝ) / 15 := by
      rw [intervalIntegral.integral_div, integral_pow]; norm_num
    have h3 : ∫ u in (-1 : ℝ)..1, u ^ 6 / 30 = (1 : ℝ) / 105 := by
      rw [intervalIntegral.integral_div, integral_pow]; norm_num
    rw [integral_add
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        integral_sub
          (Continuous.intervalIntegrable (by fun_prop) _ _)
          (Continuous.intervalIntegrable (by fun_prop) _ _),
        h1, h2, h3]
    norm_num
  rw [hint]
  unfold p2
  norm_num

/-- `29 / 154 ≈ 0.18831169` strictly beats both `1 / 6` and Simić's reported bound `0.18128`. -/
theorem p2_beats_simic_bound :
    (1 : ℝ) / 6 < 29 / 154 ∧ (18128 : ℝ) / 100000 <
      ((1 / 2 : ℝ) * (∫ u in (-1 : ℝ)..1, p2 u) - p2 0) /
        (p2 (-1) + p2 1 - 2 * p2 0) := by
  rw [p2_ratio]
  constructor <;> norm_num

end SimicHH
