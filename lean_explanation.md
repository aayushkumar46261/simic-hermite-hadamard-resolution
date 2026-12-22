# Lean 4 Formal Verification Guide

Our formalization lives in [`lean/SimicHermiteHadamard.lean`](lean/SimicHermiteHadamard.lean), targeting **Lean `v4.37.1`** with **Mathlib `v4.37.1`**.

## What Is Formally Verified

1. **`SimicHH.simicN`** — Defines Simić's functional $N_f(a, b; \alpha, \beta) = \alpha(f(a) + f(b)) + \beta f\!\left(\frac{a+b}{2}\right)$.
2. **`SimicHH.hermite_hadamard_right`** — Proves the right-hand side of the classical Hermite–Hadamard inequality from convexity and continuity of $f$ on $[a, b]$.
3. **`SimicHH.simic_theorem1`** — Proves Simić's Theorem 1: $\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a, b; 1/4, 1/2)$.
4. **`SimicHH.smoothAbs_contDiff`** — Proves $f_\varepsilon(t) = \sqrt{(t - m)^2 + \varepsilon^2}$ is $C^\infty$ on all of $\mathbb{R}$ for every $\varepsilon > 0$.
5. **`SimicHH.smoothAbs_strictConvexOn`** — Proves $f_\varepsilon$ is strictly convex on all of $\mathbb{R}$ via positivity of $f_\varepsilon''$.
6. **`SimicHH.simic_norm_forced`** — Proves that testing $f_c(t) = c + t^2$ forces $2\alpha + \beta = 1$ among strictly convex $C^\infty$ functions.
7. **`SimicHH.simic_alpha_ge_quarter`** — Proves that testing $f_\varepsilon$ and taking $\varepsilon \to 0^+$ forces $\alpha \ge \frac{1}{4}$.
8. **`SimicHH.simic_open_problem_resolution`** — Proves the exact biconditional:
   $$\Bigl(\forall f \in C^\infty(\mathbb{R}) \text{ strictly convex},\; \tfrac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a,b;\alpha,\beta)\Bigr) \iff \bigl(2\alpha + \beta = 1 \;\land\; \alpha \ge \tfrac{1}{4}\bigr).$$
9. **`SimicHH.p2_contDiff` & `SimicHH.p2_ratio`** — Proves that $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ is $C^\infty$ and achieves ratio $\frac{29}{154} > 0.18128$.

## Faithfulness & Audit

- **No `sorry`**, **no `admit`**, **no custom axioms**.
- The theorem holds for **any fixed non-degenerate interval $[a, b]$ with $a < b$**, matching (and strictly strengthening) Simić's statement over all convex $C^\infty$ functions on an interval $I$.

## How to Compile

```powershell
cd lean
lake build
```
