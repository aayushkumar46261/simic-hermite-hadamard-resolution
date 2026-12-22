import Mathlib

/-!
# Resolution of Simić's Open Question on Refinements of the Hermite–Hadamard Inequality

This file formally verifies our complete resolution of the Open Question posed by
Slavko Simić in:
  *Some refinements of Hermite–Hadamard inequality and an open problem*,
  arXiv:1611.01905 (2016); Kragujevac Journal of Mathematics 42(3) (2018), 349–356.

## Main Definitions and Results

- `simicN f a b α β := α * (f a + f b) + β * f ((a + b) / 2)`.
- `hermite_hadamard_right`: For any continuous convex `f : ℝ → ℝ` on `[a, b]` with `a < b`,
  `(1 / (b - a)) * ∫ t in a..b, f t ≤ (f a + f b) / 2`.
- `simic_theorem1`: For any continuous convex `f : ℝ → ℝ` on `[a, b]` with `a < b`,
  `(1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b (1/4) (1/2)`.
- `smoothAbs m ε t := Real.sqrt ((t - m) ^ 2 + ε ^ 2)`.
- `smoothAbs_contDiff`: For `ε > 0`, `ContDiff ℝ ⊤ (smoothAbs m ε)`.
- `smoothAbs_strictConvexOn`: For `ε > 0`, `StrictConvexOn ℝ Set.univ (smoothAbs m ε)`.
- `simic_norm_forced`: Testing `f_c(t) = c + t^2` forces `2 * α + β = 1` even over strictly convex
  `C^∞` functions.
- `simic_alpha_ge_quarter`: If `α, β : ℝ` with `2 * α + β = 1` satisfy the upper bound for all
  `C^∞` strictly convex functions `f : ℝ → ℝ` on a fixed interval `[a, b]` (`a < b`),
  then `1 / 4 ≤ α`.
- `simic_open_problem_resolution`: Complete characterization of valid `(α, β)` for all `C^∞`
  strictly convex functions on `[a, b]`: `2 * α + β = 1 ∧ 1 / 4 ≤ α`.
  Thus the unique best possible constants are `α* = 1/4` and `β* = 1/2`.
- `degree6_poly_beats_simic` (`p2_contDiff`, `p2_ratio`): The explicit degree-6 polynomial
  `p2 u := u ^ 2 / 2 - u ^ 4 / 6 + u ^ 6 / 30` is `C^∞` and achieves ratio `29 / 154 > 0.18128`.
-/

open MeasureTheory intervalIntegral Set Filter Topology

namespace SimicHH

/-- Simić's linear combination of endpoints and midpoint:
`N_f(a, b; α, β) = α * (f a + f b) + β * f ((a + b) / 2)`. -/
noncomputable def simicN (f : ℝ → ℝ) (a b α β : ℝ) : ℝ :=
  α * (f a + f b) + β * f ((a + b) / 2)

/-- Right-hand side of the classical Hermite–Hadamard inequality for a continuous convex function
on `[a, b]` with `a < b`. -/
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
  have hfi : IntervalIntegrable f volume a b := by
    exact (hcont.mono (by rw [uIcc_of_le hab.le])).intervalIntegrable
  have hlin_int : IntervalIntegrable
      (fun x : ℝ => ((b - x) / (b - a)) * f a + ((x - a) / (b - a)) * f b) volume a b := by
    exact Continuous.intervalIntegrable (by fun_prop) a b
  have hint_le : ∫ t in a..b, f t ≤
      ∫ t in a..b, (((b - t) / (b - a)) * f a + ((t - a) / (b - a)) * f b) := by
    apply integral_mono_on hab.le hfi hlin_int hpoint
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

/-- Simić's Theorem 1 (Bullen's inequality): For any continuous convex function on `[a, b]` with
`a < b`, `(1 / (b - a)) * ∫ t in a..b, f t ≤ (1/4) * (f a + f b) + (1/2) * f ((a + b) / 2)`. -/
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
  have hba : b - a > 0 := sub_pos.mpr hab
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

/-- The smoothed absolute-value test family `f_ε(t) = √((t - m)^2 + ε^2)`. -/
noncomputable def smoothAbs (m ε t : ℝ) : ℝ :=
  Real.sqrt ((t - m) ^ 2 + ε ^ 2)

/-- For every `ε > 0`, `smoothAbs m ε` is infinitely differentiable (`C^∞`) on all of `ℝ`. -/
theorem smoothAbs_contDiff (m ε : ℝ) (hε : 0 < ε) :
    ContDiff ℝ (⊤ : ℕ∞) (smoothAbs m ε) := by
  unfold smoothAbs
  have hinner : ContDiff ℝ (⊤ : ℕ∞) (fun t : ℝ => (t - m) ^ 2 + ε ^ 2) := by fun_prop
  refine hinner.sqrt fun t => ?_
  have : 0 < (t - m) ^ 2 + ε ^ 2 := by positivity
  exact this.ne'

/-- For every `ε > 0`, `smoothAbs m ε` is strictly convex on all of `ℝ`. -/
theorem smoothAbs_strictConvexOn (m ε : ℝ) (hε : 0 < ε) :
    StrictConvexOn ℝ univ (smoothAbs m ε) := by
  have hdiff1 : ∀ t : ℝ, HasDerivAt (smoothAbs m ε) ((t - m) / smoothAbs m ε t) t := by
    intro t
    have hpos : (t - m) ^ 2 + ε ^ 2 ≠ 0 := by positivity
    have hinner : HasDerivAt (fun x : ℝ => (x - m) ^ 2 + ε ^ 2) (2 * (t - m)) t := by
      have h1 : HasDerivAt (fun x : ℝ => x - m) 1 t := (hasDerivAt_id t).sub_const m
      have h2 := h1.pow 2
      have h3 := h2.add_const (ε ^ 2)
      simpa [mul_comm, mul_left_comm, mul_assoc] using h3
    have hs := hinner.sqrt hpos
    have hval : 2 * (t - m) / (2 * Real.sqrt ((t - m) ^ 2 + ε ^ 2)) =
        (t - m) / smoothAbs m ε t := by
      unfold smoothAbs; rw [mul_div_mul_left _ _ (by norm_num : (2 : ℝ) ≠ 0)]
    exact hval ▸ hs
  have hderiv1 : deriv (smoothAbs m ε) = fun t => (t - m) / smoothAbs m ε t := by
    ext t; exact (hdiff1 t).deriv
  have hdiff2 : ∀ t : ℝ, HasDerivAt (fun x => (x - m) / smoothAbs m ε x)
      (ε ^ 2 / ((t - m) ^ 2 + ε ^ 2) / smoothAbs m ε t) t := by
    intro t
    have hs_pos : 0 < smoothAbs m ε t := Real.sqrt_pos.mpr (by positivity)
    have hs_ne : smoothAbs m ε t ≠ 0 := hs_pos.ne'
    have hsq : (smoothAbs m ε t) ^ 2 = (t - m) ^ 2 + ε ^ 2 := by
      unfold smoothAbs; exact Real.sq_sqrt (by positivity)
    have hnum : HasDerivAt (fun x : ℝ => x - m) 1 t := (hasDerivAt_id t).sub_const m
    have hdiv := hnum.div (hdiff1 t) hs_ne
    convert hdiv using 1
    field_simp [hs_ne]
    nlinarith [hsq]
  apply strictConvexOn_of_deriv2_pos convex_univ
  · exact (smoothAbs_contDiff m ε hε).continuous.continuousOn
  · intro t _
    change 0 < deriv (deriv (smoothAbs m ε)) t
    rw [hderiv1, (hdiff2 t).deriv]
    have hs_pos : 0 < smoothAbs m ε t := Real.sqrt_pos.mpr (by positivity)
    have hden_pos : 0 < (t - m) ^ 2 + ε ^ 2 := by positivity
    positivity

/-- Integral of `|t - m|` over `[a, b]` where `m = (a + b) / 2` equals `(b - a)^2 / 4`. -/
lemma integral_abs_sub_mid {a b : ℝ} (hab : a < b) :
    ∫ t in a..b, |t - (a + b) / 2| = (b - a) ^ 2 / 4 := by
  set m := (a + b) / 2 with hm_def
  have ham : a ≤ m := by linarith
  have hmb : m ≤ b := by linarith
  have hi1 : IntervalIntegrable (fun t : ℝ => |t - m|) volume a m :=
    Continuous.intervalIntegrable (by fun_prop) a m
  have hi2 : IntervalIntegrable (fun t : ℝ => |t - m|) volume m b :=
    Continuous.intervalIntegrable (by fun_prop) m b
  rw [← integral_add_adjacent_intervals hi1 hi2]
  have hleft : ∫ t in a..m, |t - m| = ∫ t in a..m, (m - t) := by
    apply integral_congr
    intro t ht
    rw [uIcc_of_le ham] at ht
    dsimp only
    rw [abs_of_nonpos (by linarith [ht.2])]
    ring
  have hright : ∫ t in m..b, |t - m| = ∫ t in m..b, (t - m) := by
    apply integral_congr
    intro t ht
    rw [uIcc_of_le hmb] at ht
    dsimp only
    exact abs_of_nonneg (by linarith [ht.1])
  rw [hleft, hright]
  have hl : ∫ t in a..m, (m - t) = (m - a) ^ 2 / 2 := by
    rw [integral_sub (Continuous.intervalIntegrable (by fun_prop) a m)
                     (Continuous.intervalIntegrable (by fun_prop) a m)]
    rw [intervalIntegral.integral_const, integral_id]
    simp only [smul_eq_mul]; ring
  have hr : ∫ t in m..b, (t - m) = (b - m) ^ 2 / 2 := by
    rw [integral_sub (Continuous.intervalIntegrable (by fun_prop) m b)
                     (Continuous.intervalIntegrable (by fun_prop) m b)]
    rw [integral_id, intervalIntegral.integral_const]
    simp only [smul_eq_mul]; ring
  rw [hl, hr, hm_def]
  ring

/-- **Resolution of Simić's Open Question (Lower Bound on `α`):**
If `α, β : ℝ` satisfy `2 * α + β = 1` and
`(1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β`
for every `C^∞` strictly convex function `f : ℝ → ℝ` on `[a, b]` (`a < b`),
then `1 / 4 ≤ α`. -/
theorem simic_alpha_ge_quarter {a b α β : ℝ} (hab : a < b) (hnorm : 2 * α + β = 1)
    (hbound : ∀ f : ℝ → ℝ, ContDiff ℝ (⊤ : ℕ∞) f → StrictConvexOn ℝ univ f →
      (1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β) :
    (1 : ℝ) / 4 ≤ α := by
  set m := (a + b) / 2 with hm_def
  set h := (b - a) / 2 with hh_def
  have hba : 0 < b - a := sub_pos.mpr hab
  have hh_pos : 0 < h := by linarith
  have hβ : β = 1 - 2 * α := by linarith
  have hineq : ∀ ε : ℝ, 0 < ε → h / 2 ≤ 2 * α * Real.sqrt (h ^ 2 + ε ^ 2) + (1 - 2 * α) * ε := by
    intro ε hε
    have hb := hbound (smoothAbs m ε) (smoothAbs_contDiff m ε hε) (smoothAbs_strictConvexOn m ε hε)
    have hpt : ∀ t ∈ Icc a b, |t - m| ≤ smoothAbs m ε t := by
      intro t _
      unfold smoothAbs
      rw [← Real.sqrt_sq_eq_abs]
      exact Real.sqrt_le_sqrt (by linarith [sq_nonneg ε])
    have hi_abs : IntervalIntegrable (fun t : ℝ => |t - m|) volume a b :=
      Continuous.intervalIntegrable (by fun_prop) a b
    have hi_sm : IntervalIntegrable (smoothAbs m ε) volume a b :=
      (smoothAbs_contDiff m ε hε).continuous.intervalIntegrable a b
    have hint_ge : (b - a) ^ 2 / 4 ≤ ∫ t in a..b, smoothAbs m ε t := by
      rw [← integral_abs_sub_mid hab]
      exact integral_mono_on hab.le hi_abs hi_sm hpt
    have hlhs : h / 2 ≤ (1 / (b - a)) * ∫ t in a..b, smoothAbs m ε t := by
      have : (1 / (b - a)) * ((b - a) ^ 2 / 4) = h / 2 := by
        rw [hh_def]; field_simp [hba.ne']; ring
      rw [← this]
      exact mul_le_mul_of_nonneg_left hint_ge (by positivity)
    have hfa : smoothAbs m ε a = Real.sqrt (h ^ 2 + ε ^ 2) := by
      unfold smoothAbs; rw [hm_def, hh_def]; congr 1; ring
    have hfb : smoothAbs m ε b = Real.sqrt (h ^ 2 + ε ^ 2) := by
      unfold smoothAbs; rw [hm_def, hh_def]; congr 1; ring
    have hfm : smoothAbs m ε m = ε := by
      unfold smoothAbs; simp [Real.sqrt_sq hε.le]
    have hrhs : simicN (smoothAbs m ε) a b α β =
        2 * α * Real.sqrt (h ^ 2 + ε ^ 2) + (1 - 2 * α) * ε := by
      rw [simicN, ← hm_def, hfa, hfb, hfm, hβ]; ring
    linarith
  have hlim : Tendsto (fun ε : ℝ => 2 * α * Real.sqrt (h ^ 2 + ε ^ 2) + (1 - 2 * α) * ε)
      (𝓝[>] (0 : ℝ)) (𝓝 (2 * α * h)) := by
    have hcont : Continuous (fun ε : ℝ => 2 * α * Real.sqrt (h ^ 2 + ε ^ 2) + (1 - 2 * α) * ε) := by
      fun_prop
    have hval : 2 * α * Real.sqrt (h ^ 2 + (0 : ℝ) ^ 2) + (1 - 2 * α) * 0 = 2 * α * h := by
      simp [Real.sqrt_sq hh_pos.le]
    rw [← hval]
    exact hcont.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have hge_lim : h / 2 ≤ 2 * α * h := by
    apply ge_of_tendsto hlim
    filter_upwards [self_mem_nhdsWithin] with ε hε
    exact hineq ε hε
  nlinarith [hh_pos]

/-- Even without assuming `2 * α + β = 1` beforehand, testing `f_c(t) = c + t^2` forces
`2 * α + β = 1` among strictly convex `C^∞` functions. -/
theorem simic_norm_forced {a b α β : ℝ} (hab : a < b)
    (hbound : ∀ f : ℝ → ℝ, ContDiff ℝ (⊤ : ℕ∞) f → StrictConvexOn ℝ univ f →
      (1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β) :
    2 * α + β = 1 := by
  have hba : 0 < b - a := sub_pos.mpr hab
  have htest : ∀ c : ℝ,
      (1 - (2 * α + β)) * c ≤
        α * (a ^ 2 + b ^ 2) + β * ((a + b) / 2) ^ 2 - (1 / (b - a)) * ((b ^ 3 - a ^ 3) / 3) := by
    intro c
    let f : ℝ → ℝ := fun t => c + t ^ 2
    have hcd : ContDiff ℝ (⊤ : ℕ∞) f := by fun_prop
    have hsc : StrictConvexOn ℝ univ f := by
      refine ⟨convex_univ, fun x _ y _ hxy p q hp hq hpq => ?_⟩
      simp only [f, smul_eq_mul]
      have hdiff : p * (c + x ^ 2) + q * (c + y ^ 2) - (c + (p * x + q * y) ^ 2) =
          p * q * (x - y) ^ 2 := by
        have hq' : q = 1 - p := by linarith
        rw [hq']; ring
      have hpos : 0 < p * q * (x - y) ^ 2 := by
        have hxy2 : 0 < (x - y) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hxy)
        positivity
      linarith
    have hb := hbound f hcd hsc
    have hint : ∫ t in a..b, f t = c * (b - a) + (b ^ 3 - a ^ 3) / 3 := by
      change ∫ t in a..b, (c + t ^ 2) = c * (b - a) + (b ^ 3 - a ^ 3) / 3
      rw [integral_add (Continuous.intervalIntegrable (by fun_prop) a b)
                       (Continuous.intervalIntegrable (by fun_prop) a b)]
      rw [intervalIntegral.integral_const, integral_pow]
      simp only [smul_eq_mul]; ring
    rw [hint, simicN] at hb
    dsimp [f] at hb
    have hdiv : (1 / (b - a)) * (c * (b - a) + (b ^ 3 - a ^ 3) / 3) =
        (1 / (b - a)) * ((b ^ 3 - a ^ 3) / 3) + c := by
      field_simp [hba.ne']; ring
    linarith
  set K := α * (a ^ 2 + b ^ 2) + β * ((a + b) / 2) ^ 2 - (1 / (b - a)) * ((b ^ 3 - a ^ 3) / 3)
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hpos : 0 < 1 - (2 * α + β) := by linarith
    have hc := htest ((K + 1) / (1 - (2 * α + β)))
    rw [mul_div_cancel₀ _ hpos.ne'] at hc
    linarith
  · have hpos : 0 < (2 * α + β) - 1 := by linarith
    have hc := htest (-(K + 1) / ((2 * α + β) - 1))
    have hmul : (1 - (2 * α + β)) * (-(K + 1) / ((2 * α + β) - 1)) = K + 1 := by
      field_simp [hpos.ne']; ring
    rw [hmul] at hc
    linarith

/-- **Complete Resolution of Simić's Open Question:**
For any fixed non-degenerate interval `[a, b]` (`a < b`), a pair `(α, β) ∈ ℝ²` satisfies
`(1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β`
for all `C^∞` strictly convex functions `f : ℝ → ℝ` if and only if
`2 * α + β = 1` and `1 / 4 ≤ α`.
In particular, the unique best possible constants are `α* = 1/4` and `β* = 1/2`. -/
theorem simic_open_problem_resolution {a b α β : ℝ} (hab : a < b) :
    (∀ f : ℝ → ℝ, ContDiff ℝ (⊤ : ℕ∞) f → StrictConvexOn ℝ univ f →
      (1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β) ↔
    (2 * α + β = 1 ∧ (1 : ℝ) / 4 ≤ α) := by
  constructor
  · intro hbound
    have hnorm := simic_norm_forced hab hbound
    exact ⟨hnorm, simic_alpha_ge_quarter hab hnorm hbound⟩
  · rintro ⟨hnorm, hα⟩ f hcd hsc
    have hconv : ConvexOn ℝ (Icc a b) f := (hsc.convexOn).subset (subset_univ _) (convex_Icc a b)
    have hcont : ContinuousOn f (Icc a b) := hcd.continuous.continuousOn
    have ht1 := simic_theorem1 hab hconv hcont
    have hβ : β = 1 - 2 * α := by linarith
    have hmid : 0 ≤ f a + f b - 2 * f ((a + b) / 2) := by
      have hm := hconv.2 (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le)
        (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
      simp only [smul_eq_mul] at hm
      have heq : (1 / 2 : ℝ) * a + (1 / 2) * b = (a + b) / 2 := by ring
      rw [heq] at hm
      linarith
    have hmono : simicN f a b (1 / 4) (1 / 2) ≤ simicN f a b α β := by
      unfold simicN
      rw [hβ]
      nlinarith
    exact le_trans ht1 hmono

/-- Explicit degree-6 polynomial `p2(u) = u^2/2 - u^4/6 + u^6/30` (whose second derivative is
`(1 - u^2)^2 ≥ 0`). It is `C^∞` everywhere, convex on `[-1, 1]`, and gives ratio `29 / 154 > 0.18128`,
already surpassing Simić's own `C^3` example `g(t) = (4/35) t^(7/2) - t^4/12`. -/
noncomputable def p2 (u : ℝ) : ℝ := u ^ 2 / 2 - u ^ 4 / 6 + u ^ 6 / 30

theorem p2_contDiff : ContDiff ℝ (⊤ : ℕ∞) p2 := by
  unfold p2; fun_prop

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

end SimicHH
