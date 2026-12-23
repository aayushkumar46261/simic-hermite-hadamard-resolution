# START HERE

Welcome! This repository documents the discovery, literature verification, complete mathematical resolution, and **Lean 4 + Mathlib** formal verification of an underpublicized open problem in calculus and real analysis: **Slavko Simić's Open Question on best possible constants in refined Hermite–Hadamard inequalities** (`arXiv:1611.01905`, *Kragujevac Journal of Mathematics* 42(3), 2018, pp. 349–356).

## The Problem in One Sentence

For every convex function $f$ on an interval $[a, b]$, Bullen's inequality (1978) says $\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a)+f(b)\bigr) + \frac{1}{2}f\!\left(\frac{a+b}{2}\right)$. **Simić asked:** if we restrict to infinitely differentiable ($C^\infty$) convex functions, can the weight $\frac{1}{4}$ be lowered to some smaller constant $\alpha^* \in [0.18128, 0.25]$?

## The Answer in One Sentence

**No!** The exact best possible constants are **$\alpha^* = \frac{1}{4}$ and $\beta^* = \frac{1}{2}$**, even if you restrict all the way to **strictly convex real-analytic functions** or **strictly convex polynomials**. The decisive test family is simply the smoothed absolute-value hyperbola:
$$f_\varepsilon(t) = \sqrt{\left(t - \frac{a+b}{2}\right)^2 + \varepsilon^2} \qquad (\varepsilon > 0).$$

## Recommended Reading Order

1. **[docs/original_problem.md](docs/original_problem.md)** — Exact statement from Simić's paper, citation context, and why it remained underpublicized.
2. **[docs/background.md](docs/background.md)** — Every prerequisite concept from Calculus I–II and intro Real Analysis (convexity, $C^\infty$, integrals, Hermite–Hadamard, Simpson's rule, Chebyshev's integral inequality).
3. **[docs/proof_explanation.md](docs/proof_explanation.md)** — Step-by-step walkthrough of every algebraic step, derivative, integral, limit, and bonus theorem (including the polynomial family and the unified $C^2$ kernel identity).
4. **[docs/research_process.md](docs/research_process.md)** — How we surveyed 16 candidate open problems, verified open status across forward citations, tested hypotheses numerically, and caught subtle edge cases.
5. **[docs/lean_explanation.md](docs/lean_explanation.md)** — How the modular formal proof in Lean 4 + Mathlib works and how to reproduce the build and axiom audit.
6. **[docs/glossary.md](docs/glossary.md)** — Quick-reference dictionary of every symbol and term.
7. **[paper/main.pdf](paper/main.pdf)** — Typeset LaTeX research paper (also available as **[paper/PAPER.md](paper/PAPER.md)**, [`paper/main.tex`](paper/main.tex), and [`paper/references.bib`](paper/references.bib)).
8. **[literature/candidates.md](literature/candidates.md)** — Full 16-problem survey and selection matrix.

## Reproducing the Results

- **Python numerical checks:**
  ```powershell
  python scripts/verify_results.py
  ```
- **Lean 4 formal verification & axiom audit:**
  ```powershell
  cd lean
  lake build
  lake env lean VerifyAxioms.lean
  ```
