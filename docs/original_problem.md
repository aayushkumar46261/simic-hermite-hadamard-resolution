# Original Open Problem

## Bibliographic Details

- **Author:** Slavko Simić
- **Institution:** Mathematical Institute SANU, Kneza Mihaila 36, 11000 Belgrade, Serbia
- **Email:** `ssimic@turing.mi.sanu.ac.rs`
- **Title:** *Some refinements of Hermite–Hadamard inequality and an open problem*
- **Preprint:** `arXiv:1611.01905` (submitted November 7, 2016)
- **Published Journal:** *Kragujevac Journal of Mathematics*, Vol. 42, No. 3 (2018), pp. 349–356
- **DOI:** `10.5937/kgjmath1803349s`
- **MSC 2010:** 26D07 (26D15)

## Exact Notation & Statement

For a convex function $f : I \subset \mathbb{R} \to \mathbb{R}$ and $a, b \in I$ with $a < b$, Simić considers upper bounds of the form
$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \alpha\bigl(f(a) + f(b)\bigr) + \beta f\!\left(\frac{a+b}{2}\right) =: N_f(a, b; \alpha, \beta),$$
with necessary normalization condition $2\alpha + \beta = 1$ (obtained by testing linear functions $f(t) = Ct$).

Defining the ratio
$$F_f(a, b) := \frac{\frac{1}{b-a}\int_a^b f(t)\,dt - f\!\left(\frac{a+b}{2}\right)}{f(a) + f(b) - 2f\!\left(\frac{a+b}{2}\right)},$$
we have the equivalence (for non-affine convex $f$):
$$\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, 1 - 2\alpha) \iff \alpha \ge F_f(a, b).$$

In Section 1 of `arXiv:1611.01905` (lines 263–269 of the LaTeX source), Simić states verbatim:

> **Open Question.** *Find the best possible bound $N(\alpha^*, \beta^*)$ valid for all convex mappings from the class $C^{\infty}(I)$.*
>
> Since the function $g(t) = \frac{4t^3\sqrt{t}}{35} - \frac{t^4}{12}$, convex on $I = [0, 1]$, gives the value $\alpha = .18128 > 1/6$, we have that $\alpha^* \in [.18128, .25]$.

## Deep Literature Audit Results (OpenAlex, Crossref, arXiv, Publisher Sites)

- Published in a regional Serbian university journal (*Kragujevac Journal of Mathematics*, University of Kragujevac).
- As of our OpenAlex check, the 2018 journal article (`W2550254735`) has **14 citations** over 8 years; Crossref (`10.5937/kgjmath1803349s`) lists **8 citing references**.
- Of the 14 OpenAlex citing papers, **10** are from J. E. Nápoles Valdés and collaborators extending Hermite–Hadamard inequalities to fractional Caputo / $(h, m)$-convex settings.
- The upper bound $N_f(a, b; 1/4, 1/2)$ itself is classically **Bullen's inequality** (P. S. Bullen, *Univ. Beograd. Publ. Elektrotehn. Fak. Ser. Mat. Fiz.* 602–633, 1978, pp. 97–103).
- In **Simić & Bin-Mohsin (*Symmetry* 12(1), 117, 2020)**, the authors noted that $p_0 = q_0 = \frac{1}{2}$ (i.e., $\alpha = \frac{1}{4}, \beta = \frac{1}{2}$) is best possible for **arbitrary (non-smooth) convex functions** using $f(t) = |t|$ on $[-a, a]$, and introduced an integral representation equivalent (under $t = 1 - u$) to our $C^2$ kernel identity for functions with convex $f''$ (their Lemmas 1–2). They did **not** address or cite the $C^\infty$ Open Question from 2016/2018 (since $|t|$ is not differentiable at $0$).
- Simić's 2019 *Kragujevac J. Math.* paper (*Further improvements of Hermite–Hadamard integral inequality*, 43(2), 259–265), Simić & Bin-Mohsin (2020 *Mathematics* 8(8), 1248), Simić (2021 *Int. J. Comput. Methods* Simpson's Rule Revisited), and Simić & Bin-Mohsin (2021 *J. Inequal. Appl.* 72) were all checked — none resolves the $C^\infty$ Open Question.
- **No paper in OpenAlex, Crossref, arXiv, or web search resolved the exact $C^\infty$ Open Question prior to this work.**

## Status Assessment

**Classification prior to our work:** *Apparently unresolved* (explicitly left open in `arXiv:1611.01905` and *Kragujevac J. Math.* 42(3), 2018; no resolution found in forward citations, author follow-ups, Bullen-inequality literature, or arXiv API queries).
