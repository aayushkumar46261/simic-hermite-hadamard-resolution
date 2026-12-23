# Exact Resolution of an Open Question of Simić on Linear Endpoint–Midpoint Refinements of the Hermite–Hadamard Inequality

**Date:** December 22, 2026  
**Source Problem:** Slavko Simić, *Some refinements of Hermite–Hadamard inequality and an open problem*, `arXiv:1611.01905` (2016); *Kragujevac Journal of Mathematics*, Vol. 42(3), 2018, pp. 349–356. DOI: [`10.5937/kgjmath1803349s`](https://doi.org/10.5937/kgjmath1803349s).  
**Formats:** **[`main.pdf`](main.pdf)** (typeset LaTeX PDF compiled with Tectonic) · [`main.tex`](main.tex) (LaTeX source) · [`references.bib`](references.bib) (BibTeX)

---

## Abstract

In *Some refinements of Hermite–Hadamard inequality and an open problem* (`arXiv:1611.01905`, 2016; *Kragujevac J. Math.* 42(3), 2018, pp. 349–356), Slavko Simić proved that for every convex function $f$ on an interval $I$ and $a, b \in I$ with $a < b$,

$$\frac{1}{b - a} \int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f\left(\frac{a + b}{2}\right),$$

and posed the open question of determining the best possible constants $(\alpha^*, \beta^*)$ with $2\alpha^* + \beta^* = 1$ valid for all convex functions in $C^\infty(I)$, reporting $\alpha^* \in [0.18128, 0.25]$.

We resolve this open question completely: the unique optimal constants are **$\alpha^* = 1/4$ and $\beta^* = 1/2$**, even when the function class is restricted to strictly convex real-analytic functions or strictly convex polynomials on a single fixed non-degenerate interval $[a, b]$. The proof uses the elementary one-parameter family $f_\varepsilon(t) = \sqrt{(t - m)^2 + \varepsilon^2}$ ($\varepsilon > 0$), where $m = (a + b)/2$. We also observe that Simić's test function $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ belongs to $C^3([0, 1]) \setminus C^4([0, 1])$, whereas the degree-6 polynomial $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ is $C^\infty(\mathbb{R})$ and already yields the sharper lower bound $29/154 \approx 0.18831$. Finally, we derive a unified $C^2$ integral kernel identity that characterizes equality and weakens the $C^4$ assumption of Simić's Simpson-rule theorem to $C^2$ with midpoint-nondecreasing symmetrized second derivative. The core characterization theorem and supporting lemmas are formally verified in Lean 4 with Mathlib (`v4.37.1`).

![Smoothed absolute-value family and convergence of ratio to 1/4](figures/smooth_abs_convergence.svg)

---

## 1. Introduction

For a convex function $f : I \to \mathbb{R}$ on an interval $I \subseteq \mathbb{R}$ and points $a, b \in I$ with $a < b$, the classical Hermite–Hadamard inequality states that

$$f\left(\frac{a + b}{2}\right) \le \frac{1}{b - a} \int_a^b f(t)\,dt \le \frac{f(a) + f(b)}{2}.$$

Simple linear combinations of the endpoint sum and the midpoint value provide a natural one-parameter family of refinements of this inequality. Writing $m := (a + b)/2$ and

$$N_f(a, b; \alpha, \beta) := \alpha\bigl(f(a) + f(b)\bigr) + \beta f(m),$$

any universal upper bound $\frac{1}{b - a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, \beta)$ over convex functions forces the normalization $2\alpha + \beta = 1$.

---

## 2. Historical and Mathematical Background

The upper bound

$$\frac{1}{b - a} \int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f\left(\frac{a + b}{2}\right)$$

is classically known as *Bullen's inequality* (P. S. Bullen, 1978 [1]). Refinements via endpoint–midpoint combinations are closely related to numerical quadrature rules, especially the composite trapezoidal rule ($\alpha = 1/4, \beta = 1/2$) and Simpson's rule ($\alpha = 1/6, \beta = 2/3$). Slavko Simić (Mathematical Institute SANU, Belgrade, Serbia) studied these bounds in [2] (first circulated as `arXiv:1611.01905` in November 2016) and published in the *Kragujevac Journal of Mathematics*.

A multi-database literature audit across OpenAlex, Crossref, the arXiv API, and publisher pages found:

- **OpenAlex:** `W2550254735` has **14 citing works** through 2026, ten of which extend Hermite–Hadamard inequalities to fractional Caputo and $(h, m)$-convex settings (J. E. Nápoles Valdés and collaborators).
- **Crossref:** `10.5937/kgjmath1803349s` lists **8 citing references**.
- **Simić & Bin-Mohsin (2020) [3]:** Noted in Theorem 1 that $p_0 = q_0 = 1/2$ (i.e., $\alpha = 1/4, \beta = 1/2$) is best possible for *arbitrary (non-smooth)* convex functions via $f(t) = |t|$ on $[-a, a]$, and introduced an integral representation equivalent (under $t = 1 - u$) to our kernel identity for convex $f''$ (Lemmas 1–2). They did *not* address or cite the $C^\infty$ Open Question from [2] (since $|t|$ is not differentiable at $0$).
- **Other follow-ups:** Neither [4, 5], Simić's 2019 *Kragujevac J. Math.* paper on mean-value refinements, nor any other indexed work we located resolves the $C^\infty$ Open Question of [2].

---

## 3. Original Open Problem

For non-affine convex $f$, the upper bound $\frac{1}{b - a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, 1 - 2\alpha)$ is equivalent to $\alpha \ge F_f(a, b)$, where

$$F_f(a, b) := \frac{\frac{1}{b - a}\int_a^b f(t)\,dt - f(m)}{f(a) + f(b) - 2f(m)}.$$

In Section 1 of [2], Simić stated verbatim:

> **Open Question (Simić, 2016/2018).** *Find the best possible bound $N(\alpha^*, \beta^*)$ valid for all convex mappings from the class $C^\infty(I)$.*

Simić noted that for $f \in C^\infty(I)$ with $f'' > 0$, $\lim_{b \to a} F_f(a, b) = 1/6$, and reported that $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ on $[0, 1]$ yields $\alpha \approx 0.18128 > 1/6$, concluding $\alpha^* \in [0.18128, 0.25]$.

---

## 4. Known Results

1. **Simić's Theorem 1 (Bullen's inequality, 1978):** For every convex function $f : I \to \mathbb{R}$ and $a < b$ in $I$, $\frac{1}{b - a}\int_a^b f(t)\,dt \le N_f(a, b; 1/4, 1/2)$.
2. **Simić's Theorem 3:** If $f \in C^4(I)$ has $f''$ convex ($f^{(4)} \ge 0$), then $\frac{1}{b - a}\int_a^b f(t)\,dt \le N_f(a, b; 1/6, 2/3)$. If $f''$ is concave ($f^{(4)} \le 0$), the inequality reverses.

---

## 5. Complete Mathematical Proofs

### Theorem 1 (Complete Resolution)

Fix real numbers $a < b$, and set $m := (a + b)/2$ and $h := (b - a)/2 > 0$. For $(\alpha, \beta) \in \mathbb{R}^2$, the following are equivalent:

1. For every $f \in C^\infty(\mathbb{R})$ that is strictly convex on $\mathbb{R}$,
   $$\frac{1}{b - a} \int_a^b f(t)\,dt \le \alpha\bigl(f(a) + f(b)\bigr) + \beta f(m).$$
2. $2\alpha + \beta = 1$ and $\alpha \ge 1/4$.

Consequently, the unique best possible constants for all convex functions in $C^\infty(I)$ (on any non-degenerate interval $I$) are $\alpha^* = 1/4$ and $\beta^* = 1/2$.

#### Proof

**(2) implies (1).** Let $f \in C^\infty(\mathbb{R})$ be strictly convex (hence convex and continuous on $[a, b]$). For any interval $[u, v]$ with $u < v$ and any $x \in [u, v]$, writing $x = \frac{v - x}{v - u}u + \frac{x - u}{v - u}v$ and applying convexity yields $f(x) \le \frac{v - x}{v - u}f(u) + \frac{x - u}{v - u}f(v)$. Integrating over $[u, v]$ gives the right-hand Hermite–Hadamard inequality $\int_u^v f(t)\,dt \le \frac{v - u}{2}(f(u) + f(v))$. Applying this separately to $[a, m]$ and $[m, b]$, summing, and dividing by $b - a$ yields

$$\frac{1}{b - a} \int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f(m).$$

Since $\beta = 1 - 2\alpha$ and midpoint convexity gives $f(a) + f(b) - 2f(m) \ge 0$,

$$N_f(a, b; \alpha, \beta) - N_f(a, b; 1/4, 1/2) = \left(\alpha - \frac{1}{4}\right)\bigl(f(a) + f(b) - 2f(m)\bigr) \ge 0,$$

establishing (1).

**(1) implies (2).** First, test $f_c(t) := c + t^2$ ($c \in \mathbb{R}$). Since $f_c''(t) = 2 > 0$, each $f_c$ is strictly convex and $C^\infty$ on $\mathbb{R}$. Condition (1) gives

$$\frac{b^3 - a^3}{3(b - a)} + c \le \alpha(a^2 + b^2) + \beta m^2 + (2\alpha + \beta)c,$$

equivalently $(1 - (2\alpha + \beta))c \le K$ for a constant $K$ independent of $c$. Since this holds for all $c \in \mathbb{R}$, we must have $2\alpha + \beta = 1$, i.e., $\beta = 1 - 2\alpha$.

Next, for every $\varepsilon > 0$, define the smoothed absolute-value function

$$f_\varepsilon(t) := \sqrt{(t - m)^2 + \varepsilon^2}.$$

Because $(t - m)^2 + \varepsilon^2 \ge \varepsilon^2 > 0$ for all $t \in \mathbb{R}$, $f_\varepsilon$ is real-analytic (hence $C^\infty$) on $\mathbb{R}$. Differentiating twice gives

$$f_\varepsilon'(t) = \frac{t - m}{\sqrt{(t - m)^2 + \varepsilon^2}}, \qquad f_\varepsilon''(t) = \frac{\varepsilon^2}{\bigl((t - m)^2 + \varepsilon^2\bigr)^{3/2}} > 0$$

for all $t \in \mathbb{R}$, so $f_\varepsilon$ is strictly convex on $\mathbb{R}$. Moreover, $f_\varepsilon(t) \ge |t - m|$ pointwise, so

$$\frac{1}{b - a} \int_a^b f_\varepsilon(t)\,dt \ge \frac{1}{b - a} \int_a^b |t - m|\,dt = \frac{(b - a)^2 / 4}{b - a} = \frac{h}{2}.$$

Since $f_\varepsilon(a) = f_\varepsilon(b) = \sqrt{h^2 + \varepsilon^2}$ and $f_\varepsilon(m) = \varepsilon$, condition (1) with $\beta = 1 - 2\alpha$ implies

$$\frac{h}{2} \le 2\alpha\sqrt{h^2 + \varepsilon^2} + (1 - 2\alpha)\varepsilon \qquad (\forall \varepsilon > 0).$$

Letting $\varepsilon \to 0^+$ yields $h/2 \le 2\alpha h$. Dividing by $2h > 0$ gives $\alpha \ge 1/4$. $\blacksquare$

---

### Proposition 1 (Polynomial Sharpness and Simić's Test Function)

- **(a)** Simić's function $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ is convex on $[0, 1]$ (since $g''(t) = t^{3/2}(1 - \sqrt{t}) \ge 0$) and satisfies $F_g(0, 1) \approx 0.18127975$, but $g \in C^3([0, 1]) \setminus C^4([0, 1])$ because $g^{(4)}(t) = \frac{3}{4}t^{-1/2} - 2 \to +\infty$ as $t \to 0^+$.
- **(b)** For each integer $n \ge 0$, let $p_n$ be the unique even polynomial of degree $2n + 2$ satisfying $p_n(0) = p_n'(0) = 0$ and $p_n''(u) = (1 - u^2)^n$. Then $p_n \in C^\infty(\mathbb{R})$ is strictly convex on $(-1, 1)$ (and $p_n(u) + \frac{1}{n+1}u^2$ is strictly convex on all of $\mathbb{R}$), with $F_{p_1}(-1, 1) = 9/50 = 0.18$, $F_{p_2}(-1, 1) = 29/154 \approx 0.18831169 > 0.18128$, and $\lim_{n \to \infty} F_{p_n}(-1, 1) = 1/4$.

![Polynomial family ratio F(p_n) converging to 1/4](figures/polynomial_family.svg)

| `n` | Degree | `F(p_n)` on `[-1, 1]` | Gap `1/4 - F(p_n)` | Exact fraction |
|---:|---:|---:|---:|---|
| `0` | `2` | `0.16666667` | `0.08333333` | `1/6` |
| `1` | `4` | `0.18000000` | `0.07000000` | `9/50` |
| **`2`** | **`6`** | **`0.18831169`** | **`0.06168831`** | **`29/154`** *(beats `0.18128`)* |
| `3` | `8` | `0.19414576` | `0.05585424` | `325/1674` |
| `4` | `10` | `0.19853980` | `0.05146020` | `843/4246` |
| `10` | `22` | `0.21251862` | `0.03748138` | — |
| `40` | `82` | `0.22922637` | `0.02077363` | — |
| `80` | `162` | `0.23494358` | `0.01505642` | — |

---

### Theorem 2 (Unified $C^2$ Kernel Identity; cf. [3, Lemmas 1–2])

Let $f \in C^2([a, b])$ with $a < b$, set $m = (a + b)/2$, $h = (b - a)/2$, $g(u) := f(m + hu)$ for $u \in [-1, 1]$, and $w(u) := g''(u) + g''(-u)$ for $u \in [0, 1]$. Then:

$$f(a) + f(b) - 2f(m) = \int_0^1 (1 - u)\,w(u)\,du,$$

$$\frac{1}{b - a} \int_a^b f(t)\,dt - f(m) = \frac{1}{4} \int_0^1 (1 - u)^2\,w(u)\,du,$$

$$N_f(a, b; 1/4, 1/2) - \frac{1}{b - a} \int_a^b f(t)\,dt = \frac{1}{4} \int_0^1 u(1 - u)\,w(u)\,du.$$

Consequently, for convex $f \in C^2([a, b])$ ($w \ge 0$):

- **(a)** Equality holds in Simić's Theorem 1 if and only if $f'' \equiv 0$ on $[a, b]$ (i.e., $f$ is affine).
- **(b)** If $w$ is nondecreasing on $[0, 1]$ (in particular, if $f''$ is convex, with no $C^4$ assumption required), then $\frac{1}{b - a}\int_a^b f(t)\,dt \le N_f(a, b; 1/6, 2/3)$.
- **(c)** If $w$ is nonincreasing on $[0, 1]$ (in particular, if $f''$ is concave), the inequality reverses: $N_f(a, b; 1/6, 2/3) \le \frac{1}{b - a}\int_a^b f(t)\,dt$.

*(Proof by Taylor's theorem with integral remainder, Fubini's theorem, and Chebyshev's integral inequality; see [`main.pdf`](main.pdf) for full details.)*

---

## 6. Lean 4 Formal Verification

Organized under `lean/SimicHH/` and compiled in Lean 4 (`v4.37.1`) + Mathlib (`v4.37.1`) with zero `sorry`s, zero `admit`s, and zero custom axioms (`lean/VerifyAxioms.lean` confirms all 12 headline theorems depend exclusively on `[propext, Classical.choice, Quot.sound]`):

- **`SimicHH.HermiteHadamard`:** `simicN`, `hermite_hadamard_right`, `simic_theorem1`, `simicN_mono_of_quarter_le`.
- **`SimicHH.MainTheorem`:** `smoothAbs_contDiff`, `smoothAbs_strictConvexOn`, `simic_norm_forced`, `simic_alpha_ge_quarter`, `simic_open_problem_resolution`, `simic_unique_optimal`.
- **`SimicHH.PolynomialExample`:** `p2_contDiff`, `p2_convexOn`, `p2_ratio` ($29/154$), `p2_beats_simic_bound` ($1/6 < 29/154$ and $0.18128 < 29/154$).

---

## 7. Discussion, Limitations & Conclusion

Smoothness, real-analyticity, strict convexity, and even restriction to polynomials do not improve the optimal constant $\alpha^* = 1/4, \beta^* = 1/2$ in Bullen's inequality. While Simić's Open Question is genuinely documented and unaddressed in all 14 OpenAlex citing works we inspected, we explicitly do *not* exaggerate its depth: the proof is elementary and concise once $f_\varepsilon$ is identified, and an unindexed remark could theoretically exist outside the databases searched.

---

## References

1. P. S. Bullen, *Error estimates for some elementary quadrature rules*, Univ. Beograd. Publ. Elektrotehn. Fak. Ser. Mat. Fiz. **602–633** (1978), 97–103.
2. S. Simić, *Some refinements of Hermite–Hadamard inequality and an open problem*, `arXiv:1611.01905` (2016); Kragujevac J. Math. **42**(3) (2018), 349–356. DOI: [`10.5937/kgjmath1803349s`](https://doi.org/10.5937/kgjmath1803349s).
3. S. Simić and B. Bin-Mohsin, *Some improvements of the Hermite–Hadamard integral inequality*, Symmetry **12**(1) (2020), 117.
4. S. Simić and B. Bin-Mohsin, *Simpson's rule and Hermite–Hadamard inequality for non-convex functions*, Mathematics **8**(8) (2020), 1248.
5. S. Simić and B. Bin-Mohsin, *Some generalizations of the Hermite–Hadamard integral inequality*, J. Inequal. Appl. (2021), 72.
