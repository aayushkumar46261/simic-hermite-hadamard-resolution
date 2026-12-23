# Resolution of Simić's Open Question on Hermite–Hadamard Refinements

A self-contained mathematical research project discovering, verifying the open status of, completely resolving, and formally verifying in **Lean 4 + Mathlib (`v4.37.1`)** an underpublicized open problem from:

> **Slavko Simić**, *Some refinements of Hermite–Hadamard inequality and an open problem*, `arXiv:1611.01905` (2016); *Kragujevac Journal of Mathematics*, Vol. 42(3), 2018, pp. 349–356. DOI: [`10.5937/kgjmath1803349s`](https://doi.org/10.5937/kgjmath1803349s).

> **Read the full paper:** **[`paper/main.pdf`](paper/main.pdf)** (typeset `amsart` LaTeX PDF) · **[`paper/PAPER.md`](paper/PAPER.md)** (GitHub-friendly Markdown) · [`paper/main.tex`](paper/main.tex) (LaTeX source) · [`paper/references.bib`](paper/references.bib) (BibTeX)

![Smoothed absolute-value family and convergence of ratio to 1/4](paper/figures/smooth_abs_convergence.svg)

---

## Main Theorem (Informal & Exact)

For any fixed non-degenerate interval $[a, b] \subset \mathbb{R}$ ($a < b$) with midpoint $m := \frac{a+b}{2}$, define
$$N_f(a, b; \alpha, \beta) := \alpha\bigl(f(a) + f(b)\bigr) + \beta f(m).$$

We prove that for $(\alpha, \beta) \in \mathbb{R}^2$,
$$\left(\forall f \in C^\infty(\mathbb{R}) \text{ strictly convex},\quad \frac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, \beta)\right) \iff \left(2\alpha + \beta = 1 \;\land\; \alpha \ge \frac{1}{4}\right).$$

In particular, the unique best possible constants are **$\alpha^* = \frac{1}{4}$ and $\beta^* = \frac{1}{2}$**, completely closing Simić's reported interval $[0.18128, 0.25]$. Smoothness ($C^\infty$), real-analyticity ($C^\omega$), strict convexity, and even restricting to polynomials yield **no improvement** over Bullen's inequality (1978).

### Proof Idea in One Line

Smooth the corner of $|t - m|$ using the hyperbola
$$f_\varepsilon(t) := \sqrt{(t - m)^2 + \varepsilon^2} \qquad (\varepsilon > 0),$$
which is real-analytic ($C^\infty$) and strictly convex on all of $\mathbb{R}$ ($f_\varepsilon''(t) = \frac{\varepsilon^2}{((t-m)^2+\varepsilon^2)^{3/2}} > 0$). Since $f_\varepsilon(t) \ge |t - m|$, integrating gives
$$\frac{h}{2} \le \frac{1}{b-a}\int_a^b f_\varepsilon(t)\,dt \le 2\alpha\sqrt{h^2 + \varepsilon^2} + (1 - 2\alpha)\varepsilon \xrightarrow{\;\varepsilon \to 0^+\;} 2\alpha h \implies \alpha \ge \frac{1}{4},$$
where $h := \frac{b-a}{2} > 0$. Testing $f_c(t) = c + t^2$ ($c \in \mathbb{R}$) forces $2\alpha + \beta = 1$ even among strictly convex $C^\infty$ functions.

### Additional Contributions

- **Degree-6 Polynomial Example (`SimicHH.p2`):** Simić's test function $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ belongs to $C^3([0, 1]) \setminus C^4([0, 1])$. The explicit degree-6 polynomial $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ (with $p_2''(u) = (1 - u^2)^2 \ge 0$) is $C^\infty(\mathbb{R})$, convex on all of $\mathbb{R}$, and gives ratio $\frac{29}{154} \approx 0.18831 > 0.18128$ — all formally verified in Lean 4.
- **Unified $C^2$ Kernel Identity:** Expresses Simić's ratio in terms of the symmetrized second derivative $w(u) = g''(u) + g''(-u)$, characterizing equality and weakening the $C^4$ assumption of Simić's Theorem 3 to $C^2$ with nondecreasing $w$.

---

## Prior Art & Honest Context

- **P. S. Bullen (1978):** The upper bound $N_f(a, b; \frac{1}{4}, \frac{1}{2})$ is classically *Bullen's inequality*.
- **Simić & Bin-Mohsin (*Symmetry* 12(1), 117, 2020):** Noted in Theorem 1 that $f(t) = |t|$ gives $\alpha^* = \frac{1}{4}$ for *arbitrary (non-smooth)* convex functions, and used an equivalent integral representation for convex $f''$ (Lemmas 1–2). They did **not** resolve or cite the $C^\infty$ Open Question from 2016/2018.
- **Open-status audit:** Checked all 14 OpenAlex forward citations of `W2550254735`, 8 Crossref references, Simić's 15 OpenAlex works (2016–2026), arXiv API, and Bullen-inequality literature. No prior resolution of the $C^\infty$ question was found.
- **Scope note:** We do not exaggerate the depth of this result — the proof is elementary and concise once the smoothed absolute-value family is identified.

---

## Repository Layout

```
.
├── START_HERE.md                       # Friendly entry point & reading order
├── README.md                           # Overview, theorem, prior art & commands
├── LICENSE                             # MIT License
├── CITATION.cff                        # Citation metadata
├── docs/
│   ├── original_problem.md             # Exact problem statement & citation audit
│   ├── background.md                   # Calc I–III & Real Analysis prerequisites
│   ├── proof_explanation.md            # Step-by-step walkthrough of every step
│   ├── lean_explanation.md             # Guide to the modular Lean 4 library
│   ├── research_process.md             # Chronological discovery & audit log
│   └── glossary.md                     # Symbol & terminology reference
├── lean/
│   ├── lean-toolchain                  # leanprover/lean4:v4.37.1
│   ├── lakefile.toml                   # Mathlib v4.37.1 project config
│   ├── SimicHH.lean                    # Root module re-exporting all proofs
│   ├── VerifyAxioms.lean               # Standalone #print axioms audit script
│   └── SimicHH/
│       ├── HermiteHadamard.lean        # simicN, Hermite–Hadamard, Bullen/Thm 1
│       ├── MainTheorem.lean            # smoothAbs, iff characterization, IsLeast
│       └── PolynomialExample.lean      # p2 ∈ C^∞, convex, ratio 29/154 > 0.18128
├── paper/
│   ├── main.pdf                        # Typeset LaTeX PDF (compiled with Tectonic)
│   ├── main.tex                        # Complete LaTeX source (amsart)
│   ├── references.bib                  # BibTeX bibliography
│   ├── PAPER.md                        # Full readable Markdown version
│   └── figures/
│       ├── generate_figures.py         # Regenerates standalone SVGs
│       ├── smooth_abs_convergence.svg  # f_ε(t) and F(f_ε) → 1/4
│       └── polynomial_family.svg       # Polynomial family F(p_n) → 1/4
├── literature/
│   ├── candidates.md                   # Survey of 16 underpublicized open problems
│   └── sources/                        # Archived arXiv LaTeX sources
└── scripts/
    ├── verify_results.py               # Reproduces all numerical values & tables
    ├── check_citations.py              # OpenAlex forward-citation lookup
    ├── check_followups.py              # Abstracts of Simić follow-up papers
    └── deep_literature_audit.py        # Multi-API audit (OpenAlex/arXiv/Crossref)
```

---

## Reproducing Every Result

### Lean 4 Formal Verification (zero `sorry`, zero `admit`, zero custom axioms)
```powershell
cd lean
lake exe cache get   # optional if Mathlib cache is already warm
lake build
lake env lean VerifyAxioms.lean
```

### Python Numerical Verification
```powershell
python scripts/verify_results.py
```

### Compiling the Paper & Figures (Tectonic)
```powershell
cd paper
tectonic -X compile main.tex
python figures/generate_figures.py
```

---

## License & Citation

MIT License — see [`LICENSE`](LICENSE) and [`CITATION.cff`](CITATION.cff). Please cite the original open problem (Simić, 2016/2018) and Bullen (1978) when referencing this work.
