# Research Process Log

This document records the honest chronological workflow of this research project.

## Phase 1: Broad Discovery (16 Candidates)
We searched across smaller/regional journals (*Real Analysis Exchange*, *Kragujevac Journal of Mathematics*, *Turkish Journal of Inequalities*, *Missouri Journal of Mathematical Sciences*, *Journal of Classical Analysis*, *IJOPCM*, *Annals of West University of Timisoara*), arXiv `math.CA` and `math.GM`, and authors at regional institutions (e.g., Slavko Simić in Serbia, Głąb & Prus-Wiśniowski in Poland, Kwara Nantomah in Ghana, Yogesh Bagul in India).

We cataloged **16 concrete problems** in [literature/candidates.md](literature/candidates.md) and excluded several famous or already-resolved problems (e.g., First & Second Jones Problems, Boppana's convergence proof for the Borwein–Bailey–Girgensohn series, Nantomah's 2019/2024 conjectures, Bagul et al. 2019 trig inequalities, GPW Problem 14).

## Phase 2: Source Retrieval & Open-Status Verification
We downloaded the complete LaTeX source of two primary candidates directly from arXiv:
- `arXiv:1611.01905` — Slavko Simić, *Some refinements of Hermite–Hadamard inequality and an open problem* (*Kragujevac J. Math.* 42(3), 2018, pp. 349–356).
- `arXiv:2512.17285` — Szymon Głąb & Franciszek Prus-Wiśniowski, *Achievement sets — current results and open problems* (*Real Analysis Exchange*, 2025/2026).

Using the OpenAlex API, Crossref API, arXiv API, and direct inspection of publisher HTML, we checked:
- All **14 forward citations** of Simić (2018) (`W2550254735`) in OpenAlex and **8** in Crossref (`10.5937/kgjmath1803349s`).
- Simić's complete 2016–2026 publication list on OpenAlex (15 papers), specifically inspecting *Further improvements...* (2019), *Symmetry* 12(1):117 (2020 — **full text checked!**), *Mathematics* 8(8):1248 (2020), *Simpson's Rule Revisited* (2021), and *J. Inequal. Appl.* 72 (2021).
- Related literature on **Bullen's inequality** (P. S. Bullen, 1978; Acu & Gonska, `arXiv:1502.04605`, 2015).

**Crucial finding from the deep dive:** Simić & Bin-Mohsin (*Symmetry* 2020, Theorem 1) noted that $|t|$ proves $\alpha^* = \frac{1}{4}, \beta^* = \frac{1}{2}$ for *arbitrary (non-smooth)* convex functions, and gave a change-of-variables equivalent of the $C^2$ kernel identity for convex $f''$ (their Lemmas 1–2). However, they did **not** solve or mention the $C^\infty$ Open Question from 2016/2018 (since $|t|$ is not differentiable at $0$). No other indexed paper we found resolved it. We updated [paper/main.tex](paper/main.tex) and [original_problem.md](original_problem.md) to properly credit Bullen (1978) and Simić & Bin-Mohsin (2020).

## Phase 3: Mathematical Investigation
1. **Reading Simić's exact question:** Simić asked for the best possible $N(\alpha^*, \beta^*)$ over $C^\infty(I)$ convex functions, noting that $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ gave $0.18128$.
2. **Spotting the extremal geometry:** For non-smooth convex functions, the "pointiest" V-shape at the midpoint $f(t) = |t - m|$ gives $F_f(a, b) = \frac{1/4}{1} = \frac{1}{4}$ immediately.
3. **Smoothing the corner:** Replace $|t - m|$ by the hyperbola $f_\varepsilon(t) = \sqrt{(t - m)^2 + \varepsilon^2}$ ($\varepsilon > 0$). This is real-analytic, $C^\infty$, and strictly convex on all of $\mathbb{R}$.
4. **Simplifying the integral bound:** Instead of even needing `arsinh`, the pointwise inequality $\sqrt{(t-m)^2+\varepsilon^2} \ge |t - m|$ bounds the integral below by $\frac{h}{2}$ directly! Taking $\varepsilon \to 0^+$ proves $\alpha \ge \frac{1}{4}$.
5. **Catching a subtle hypothesis edge case:** Testing $f(t) = \pm 1$ proves $2\alpha + \beta = 1$ for convex functions, *not* strictly convex functions. We fixed this by testing $f_c(t) = c + t^2$ ($c \in \mathbb{R}$), which is strictly convex and $C^\infty$ for every $c$ and still forces $2\alpha + \beta = 1$.
6. **Checking Simić's own $g(t)$:** We computed $F_g(0, 1) \approx 0.18127975$ (matching Simić's `.18128`) and verified convexity ($g''(t) = t^{3/2}(1 - \sqrt{t}) \ge 0$), while noticing $g^{(4)}(t) = \frac{3}{4}t^{-1/2} - 2$ blows up at $t = 0$ — so $g$ is only $C^3([0,1])$, not $C^\infty([0,1])$.
7. **Polynomial family & kernel unification:** Integrating $(1 - u^2)^n$ twice yields an even strictly convex polynomial family driving $F_{p_n}(-1,1) \to \frac{1}{4}$, with $n = 2$ ($p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$) already giving $\frac{29}{154} \approx 0.18831 > 0.18128$. Deriving the $C^2$ kernel identity unified Theorem 1, Theorem 3 (weakening $C^4$ to $C^2$), and the equality characterization.

## Phase 4: Numerical Verification & Lean 4 Formalization
We wrote `scripts/verify_results.py` to double-check every fraction and limit, and formalized the entire core theorem, strict convexity proof, normalization lemma, sharpness proof, iff characterization, and $p_2$ example in `lean/SimicHermiteHadamard.lean` (Lean 4 `v4.37.1` + Mathlib).
