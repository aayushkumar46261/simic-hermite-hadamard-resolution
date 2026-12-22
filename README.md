# Resolution of Simić's Open Question on Hermite–Hadamard Refinements

Complete autonomous mathematical research project discovering, verifying open status of, solving, and formally verifying in Lean 4 an underpublicized open problem from:

> Slavko Simić, *Some refinements of Hermite–Hadamard inequality and an open problem*, `arXiv:1611.01905` (2016); *Kragujevac Journal of Mathematics*, Vol. 42(3), 2018, pp. 349–356.

**Main Result:** The unique best possible constants $(\alpha^*, \beta^*)$ in
$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \alpha\bigl(f(a)+f(b)\bigr) + \beta f\!\left(\frac{a+b}{2}\right)$$
over all convex $f \in C^\infty(I)$ (and even strictly convex real-analytic functions or polynomials) are **$\alpha^* = \frac{1}{4}$ and $\beta^* = \frac{1}{2}$**, completely closing Simić's interval $[0.18128, 0.25]$.

## Repository Structure

```
.
├── START_HERE.md              # Entry point and reading order
├── background.md              # Undergraduate prerequisite guide
├── original_problem.md        # Exact problem statement & citation analysis
├── research_process.md        # Chronological research log
├── proof_explanation.md       # Step-by-step human-readable proof guide
├── lean_explanation.md        # Lean 4 + Mathlib verification guide
├── glossary.md                # Definitions and notation
├── paper/
│   └── main.tex               # Complete LaTeX research paper
├── literature/
│   ├── candidates.md          # Survey of 16 underpublicized open problems
│   └── sources/               # Downloaded original arXiv LaTeX sources
├── scripts/
│   ├── check_citations.py     # OpenAlex forward-citation verification
│   └── verify_results.py      # Numerical verification of all claims
└── lean/
    ├── lean-toolchain         # leanprover/lean4:v4.37.1
    ├── lakefile.toml          # Mathlib v4.37.1 configuration
    └── SimicHermiteHadamard.lean  # Formal proof (zero sorry/admit/axioms)
```

## Quick Verification

```powershell
# Numerical verification
python scripts/verify_results.py

# Lean 4 formal proof check
cd lean
lake build
```
