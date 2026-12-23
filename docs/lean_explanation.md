# Lean 4 Formal Verification Guide

Our modular formalization lives under [`../lean/`](../lean/), targeting **Lean `v4.37.1`** and **Mathlib `v4.37.1`**.

## Module Map

| File | Key Definitions & Theorems |
|---|---|
| [`lean/SimicHH/HermiteHadamard.lean`](../lean/SimicHH/HermiteHadamard.lean) | `simicN`, `midpoint_gap_nonneg`, `simicN_mono_of_quarter_le`, `hermite_hadamard_right`, `simic_theorem1` |
| [`lean/SimicHH/MainTheorem.lean`](../lean/SimicHH/MainTheorem.lean) | `smoothAbs`, `smoothAbs_contDiff`, `smoothAbs_strictConvexOn`, `integral_abs_sub_mid`, `simic_norm_forced`, `simic_alpha_ge_quarter`, `simic_open_problem_resolution`, `simic_unique_optimal` |
| [`lean/SimicHH/PolynomialExample.lean`](../lean/SimicHH/PolynomialExample.lean) | `p2`, `p2_contDiff`, `p2_convexOn`, `p2_ratio`, `p2_beats_simic_bound` |
| [`lean/SimicHH.lean`](../lean/SimicHH.lean) | Root module re-exporting all three submodules |
| [`lean/VerifyAxioms.lean`](../lean/VerifyAxioms.lean) | Standalone `#print axioms` audit script for every headline theorem |

## What Each Headline Theorem Says

- **`SimicHH.simic_open_problem_resolution`**:
  For any fixed $a < b$,
  $$\Bigl(\forall f \in C^\infty(\mathbb{R}) \text{ strictly convex},\; \tfrac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a,b;\alpha,\beta)\Bigr) \iff \bigl(2\alpha + \beta = 1 \;\land\; \alpha \ge \tfrac{1}{4}\bigr).$$
- **`SimicHH.simic_unique_optimal`**:
  $\frac{1}{4}$ is the least element (`IsLeast`) of the set of all valid $\alpha$ admitting some $\beta \in \mathbb{R}$ for strictly convex $C^\infty$ functions.
- **`SimicHH.p2_beats_simic_bound`**:
  The explicit degree-6 polynomial $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ is $C^\infty(\mathbb{R})$, convex on all of $\mathbb{R}$, and satisfies
  $$\frac{1}{6} < \frac{29}{154} \quad\text{and}\quad \frac{18128}{100000} < F_{p_2}(-1, 1) = \frac{29}{154}.$$

## Faithfulness & Axiom Audit

- **Zero `sorry`**, **zero `admit`**, **zero custom axioms**.
- Every headline theorem depends exclusively on the three standard Lean axioms: `[propext, Classical.choice, Quot.sound]`.

## How to Build & Audit Locally

```powershell
cd lean
lake build
lake env lean VerifyAxioms.lean
```
