import SimicHH.HermiteHadamard

/-!
# Complete Resolution of Simić's Open Question

This module proves that the unique best possible constants `(α*, β*)` in the linear
endpoint–midpoint refinement of the Hermite–Hadamard inequality
\[
  \frac{1}{b-a}\int_a^b f(t)\,dt \le \alpha\bigl(f(a)+f(b)\bigr) + \beta f\!\left(\frac{a+b}{2}\right)
\]
over all `C^∞` strictly convex functions `f : ℝ → ℝ` on any fixed interval `[a, b]` (`a < b`)
are `α* = 1/4` and `β* = 1/2`.

## Source
Slavko Simić, *Some refinements of Hermite–Hadamard inequality and an open problem*,
`arXiv:1611.01905` (2016); *Kragujevac Journal of Mathematics* 42(3) (2018), 349–356.
-/

open MeasureTheory intervalIntegral Set Filter Topology

namespace SimicHH

/-- The smoothed absolute-value test family `f_ε(t) = √((t - m)^2 + ε^2)`.
For every `ε > 0`, it is real-analytic (hence `C^∞`) and strictly convex on all of `ℝ`. -/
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

/-- For every `ε > 0`, `smoothAbs m ε` is strictly convex on all of `ℝ`, proved via positivity
of its second derivative `f_ε''(t) = ε^2 / ((t - m)^2 + ε^2)^(3/2) > 0`. -/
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
      unfold smoothAbs
      rw [mul_div_mul_left _ _ (by norm_num : (2 : ℝ) ≠ 0)]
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

/-- Elementary integral of `|t - m|` over `[a, b]` where `m = (a + b) / 2`. -/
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

/-- Testing `f_c(t) = c + t^2` forces the normalization `2 * α + β = 1` even when the bound is
only assumed for strictly convex `C^∞` functions. -/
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

/-- Sharpness lower bound: testing `smoothAbs m ε` and taking `ε → 0⁺` forces `1 / 4 ≤ α`. -/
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

/-- **Complete Resolution of Simić's Open Question:**
For any fixed non-degenerate interval `[a, b]` (`a < b`), a pair `(α, β) ∈ ℝ²` satisfies
`(1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β`
for all `C^∞` strictly convex functions `f : ℝ → ℝ` if and only if
`2 * α + β = 1` and `1 / 4 ≤ α`. -/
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
    exact le_trans (simic_theorem1 hab hconv hcont)
      (simicN_mono_of_quarter_le hab.le hconv hnorm hα)

/-- Corollary: `(α*, β*) = (1/4, 1/2)` is valid and uniquely minimal in `α` (and maximal in `β`)
among all valid pairs for `C^∞` strictly convex functions. -/
theorem simic_unique_optimal {a b : ℝ} (hab : a < b) :
    IsLeast
      { α : ℝ | ∃ β : ℝ,
          ∀ f : ℝ → ℝ, ContDiff ℝ (⊤ : ℕ∞) f → StrictConvexOn ℝ univ f →
            (1 / (b - a)) * ∫ t in a..b, f t ≤ simicN f a b α β }
      ((1 : ℝ) / 4) := by
  constructor
  · exact ⟨1 / 2, (simic_open_problem_resolution hab).mpr ⟨by norm_num, le_rfl⟩⟩
  · rintro α ⟨β, hbound⟩
    exact ((simic_open_problem_resolution hab).mp hbound).2

end SimicHH
