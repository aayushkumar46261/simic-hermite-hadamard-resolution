# Exact Resolution of an Open Question of Simić on Linear Endpoint–Midpoint Refinements of the Hermite–Hadamard Inequality

**Date:** December 22, 2026  
**Source Problem:** Slavko Simić, *Some refinements of Hermite–Hadamard inequality and an open problem*, `arXiv:1611.01905` (2016); *Kragujevac Journal of Mathematics*, Vol. 42(3), 2018, pp. 349–356. DOI: [`10.5937/kgjmath1803349s`](https://doi.org/10.5937/kgjmath1803349s).  
**Other Formats:** [`main.tex`](main.tex) (LaTeX source) · [`main.pdf`](main.pdf) (typeset PDF) · [`paper.html`](paper.html) (standalone HTML)

---

## Abstract

In *Some refinements of Hermite–Hadamard inequality and an open problem* (`arXiv:1611.01905`, 2016; *Kragujevac J. Math.* 42(3), 2018, pp. 349–356), Slavko Simić proved that for every convex function $f$ on an interval $I$ and $a, b \in I$ with $a < b$,

$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f\!\left(\frac{a+b}{2}\right),$$

and posed the open question of determining the best possible constants $(\alpha^*, \beta^*)$ with $2\alpha^* + \beta^* = 1$ valid for all convex functions in $C^\infty(I)$, reporting $\alpha^* \in [0.18128, 0.25]$.

We resolve this open question completely: the unique optimal constants are **$\alpha^* = \frac{1}{4}$ and $\beta^* = \frac{1}{2}$**, even when the function class is restricted to strictly convex real-analytic functions or strictly convex polynomials on a single fixed non-degenerate interval $[a, b]$. The proof uses the elementary one-parameter family $f_\varepsilon(t) = \sqrt{(t - m)^2 + \varepsilon^2}$ ($\varepsilon > 0$), where $m = (a+b)/2$. We also observe that Simić's test function $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ belongs to $C^3([0,1]) \setminus C^4([0,1])$, whereas the degree-$6$ polynomial $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ is $C^\infty(\mathbb{R})$ and already yields the sharper lower bound $\frac{29}{154} \approx 0.18831$. Finally, we derive a unified $C^2$ integral kernel identity that characterizes equality and weakens the $C^4$ assumption of Simić's Simpson-rule theorem to $C^2$ with midpoint-nondecreasing symmetrized second derivative. The core characterization theorem and supporting lemmas are formally verified in Lean 4 with Mathlib (`v4.37.1`).

---

## 1. Introduction

For a convex function $f : I \to \mathbb{R}$ on an interval $I \subseteq \mathbb{R}$ and points $a, b \in I$ with $a < b$, the classical Hermite–Hadamard inequality states that

$$f\!\left(\frac{a+b}{2}\right) \le \frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{f(a)+f(b)}{2}. \tag{1}$$

Simple linear combinations of the endpoint sum and the midpoint value provide a natural one-parameter family of refinements of $(1)$. Writing $m := \frac{a+b}{2}$ and

$$N_f(a, b; \alpha, \beta) := \alpha\bigl(f(a) + f(b)\bigr) + \beta f(m),$$

any universal upper bound $\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, \beta)$ over convex functions forces the normalization $2\alpha + \beta = 1$.

---

## 2. Historical and Mathematical Background

The upper bound

$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f\!\left(\frac{a+b}{2}\right)$$

is classically known as *Bullen's inequality* (P. S. Bullen, 1978 [1]), equivalently rewritten as comparing the midpoint and trapezoidal errors. Refinements of $(1)$ via endpoint–midpoint combinations are closely related to numerical quadrature rules, especially the composite trapezoidal rule ($\alpha = 1/4, \beta = 1/2$) and Simpson's rule ($\alpha = 1/6, \beta = 2/3$). Slavko Simić (Mathematical Institute SANU, Belgrade, Serbia) studied these exact bounds in [2] (first circulated as `arXiv:1611.01905` in November 2016) and published in the *Kragujevac Journal of Mathematics*.

We conducted a multi-database literature audit across OpenAlex, Crossref, the arXiv API, and publisher pages:

- In OpenAlex, the 2018 journal article (`W2550254735`) has **14 citing works** through 2026, ten of which belong to a line of papers by J. E. Nápoles Valdés and collaborators extending Hermite–Hadamard inequalities to fractional Caputo and $(h, m)$-convex settings.
- In Crossref, `10.5937/kgjmath1803349s` lists **8 citing references**.
- In [3] (*Symmetry* 12(1), 117, 2020), Simić and Bin-Mohsin noted that $p_0 = q_0 = \frac{1}{2}$ (i.e., $\alpha = \frac{1}{4}, \beta = \frac{1}{2}$) is best possible for *arbitrary (non-smooth)* convex functions by exhibiting $f(t) = |t|$ on $[-a, a]$, and introduced an integral representation equivalent (under $t = 1 - u$) to our kernel identity for functions with convex $f''$ (their Lemmas 1–2). However, they did *not* address or cite the $C^\infty$ Open Question from [2] (since $|t|$ is not differentiable at $0$).
- Neither Simić's other follow-ups [4, 5], his 2019 *Kragujevac J. Math.* paper on mean-value refinements, nor any other indexed work we located resolves the $C^\infty$ Open Question of [2].

---

## 3. Original Open Problem

For non-affine convex $f$, the upper bound $\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, 1 - 2\alpha)$ is equivalent to $\alpha \ge F_f(a, b)$, where

$$F_f(a, b) := \frac{\frac{1}{b-a}\int_a^b f(t)\,dt - f(m)}{f(a) + f(b) - 2f(m)}.$$

In Section 1 of [2], Simić stated the following question verbatim:

> **Open Question (Simić, 2016/2018).** *Find the best possible bound $N(\alpha^*, \beta^*)$ valid for all convex mappings from the class $C^\infty(I)$.*

Simić noted that for $f \in C^\infty(I)$ with $f'' > 0$, $\lim_{b \to a} F_f(a, b) = \frac{1}{6}$, and reported that the convex function $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ on $[0, 1]$ yields $\alpha \approx 0.18128 > \frac{1}{6}$, concluding that $\alpha^* \in [0.18128, 0.25]$.

---

## 4. Known Results

We recall the two main theorems of [2]:

1. **Simić's Theorem 1 (Bullen's inequality, 1978):** For every convex function $f : I \to \mathbb{R}$ and $a < b$ in $I$,
   $$\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f\!\left(a, b; \tfrac{1}{4}, \tfrac{1}{2}\right).$$
2. **Simić's Theorem 3:** If $f \in C^4(I)$ has $f''$ convex ($f^{(4)} \ge 0$), then $\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f\!\left(a, b; \frac{1}{6}, \frac{2}{3}\right)$. If $f''$ is concave ($f^{(4)} \le 0$), the inequality reverses.

---

## 5. Main Contribution

We establish three results:

1. **Complete resolution of the Open Question (Theorem 1):** For any fixed $a < b$, a pair $(\alpha, \beta) \in \mathbb{R}^2$ satisfies $\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f(a, b; \alpha, \beta)$ for all strictly convex $f \in C^\infty(\mathbb{R})$ if and only if $2\alpha + \beta = 1$ and $\alpha \ge \frac{1}{4}$. Hence $(\alpha^*, \beta^*) = \bigl(\frac{1}{4}, \frac{1}{2}\bigr)$ is uniquely optimal even among strictly convex real-analytic functions.
2. **Polynomial sharpness and remark on Simić's example (Proposition 1):** The same optimal value $\alpha^* = \frac{1}{4}$ holds over strictly convex polynomials. Moreover, Simić's $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ is $C^3([0, 1]) \setminus C^4([0, 1])$, whereas the degree-$6$ polynomial $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ is $C^\infty(\mathbb{R})$ and gives $F_{p_2}(-1, 1) = \frac{29}{154} \approx 0.18831169 > 0.18128$.
3. **Unified $C^2$ kernel identity (Theorem 2):** Expressing $F_f(a, b)$ in terms of the symmetrized second derivative $w(u) = g''(u) + g''(-u)$ unifies Simić's Theorems 1 and 3, characterizes equality, and weakens the $C^4$ hypothesis of Theorem 3 to $C^2$ with nondecreasing $w$ on $[0, 1]$.

---

## 6. Complete Mathematical Proofs

### Theorem 1 (Complete Resolution)

Fix real numbers $a < b$, and set $m := \frac{a+b}{2}$ and $h := \frac{b-a}{2} > 0$. For $(\alpha, \beta) \in \mathbb{R}^2$, the following are equivalent:

- **(i)** For every $f \in C^\infty(\mathbb{R})$ that is strictly convex on $\mathbb{R}$,
  $$\frac{1}{b-a}\int_a^b f(t)\,dt \le \alpha\bigl(f(a) + f(b)\bigr) + \beta f(m).$$
- **(ii)** $2\alpha + \beta = 1$ and $\alpha \ge \frac{1}{4}$.

Consequently, the unique best possible constants for all convex functions in $C^\infty(I)$ (on any non-degenerate interval $I$) are $\alpha^* = \frac{1}{4}$ and $\beta^* = \frac{1}{2}$.

#### Proof

**(ii) $\Rightarrow$ (i).** Let $f \in C^\infty(\mathbb{R})$ be strictly convex (hence convex and continuous on $[a, b]$). For any interval $[u, v]$ with $u < v$ and any $x \in [u, v]$, writing $x = \frac{v-x}{v-u}u + \frac{x-u}{v-u}v$ and applying convexity yields $f(x) \le \frac{v-x}{v-u}f(u) + \frac{x-u}{v-u}f(v)$. Integrating over $[u, v]$ gives the right-hand Hermite–Hadamard inequality $\int_u^v f(t)\,dt \le \frac{v-u}{2}(f(u) + f(v))$. Applying this separately to $[a, m]$ and $[m, b]$, summing, and dividing by $b - a$ yields

$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f(m).$$

Since $\beta = 1 - 2\alpha$ and midpoint convexity gives $f(a) + f(b) - 2f(m) \ge 0$,

$$N_f(a, b; \alpha, \beta) - N_f\!\left(a, b; \tfrac{1}{4}, \tfrac{1}{2}\right) = \left(\alpha - \tfrac{1}{4}\right)\bigl(f(a) + f(b) - 2f(m)\bigr) \ge 0,$$

establishing (i).

**(i) $\Rightarrow$ (ii).** First, to force $2\alpha + \beta = 1$ using strictly convex $C^\infty$ functions, test $f_c(t) := c + t^2$ ($c \in \mathbb{R}$). Since $f_c''(t) = 2 > 0$, each $f_c$ is strictly convex and $C^\infty$ on $\mathbb{R}$. Condition (i) gives

$$\frac{b^3 - a^3}{3(b - a)} + c \le \alpha(a^2 + b^2) + \beta m^2 + (2\alpha + \beta)c,$$

or equivalently $\bigl(1 - (2\alpha + \beta)\bigr)c \le K$ for a constant $K$ independent of $c$. Because this holds for all $c \in \mathbb{R}$, we must have $2\alpha + \beta = 1$, i.e., $\beta = 1 - 2\alpha$.

Next, for every $\varepsilon > 0$, define the smoothed absolute-value function

$$f_\varepsilon(t) := \sqrt{(t - m)^2 + \varepsilon^2}.$$

Because $(t - m)^2 + \varepsilon^2 \ge \varepsilon^2 > 0$ for all $t \in \mathbb{R}$, $f_\varepsilon$ is real-analytic (hence $C^\infty$) on $\mathbb{R}$. Differentiating twice gives

$$f_\varepsilon'(t) = \frac{t - m}{\sqrt{(t - m)^2 + \varepsilon^2}}, \qquad f_\varepsilon''(t) = \frac{\varepsilon^2}{\bigl((t - m)^2 + \varepsilon^2\bigr)^{3/2}} > 0$$

for all $t \in \mathbb{R}$, so $f_\varepsilon$ is strictly convex on $\mathbb{R}$. Moreover, $f_\varepsilon(t) \ge |t - m|$ pointwise, so

$$\frac{1}{b-a}\int_a^b f_\varepsilon(t)\,dt \ge \frac{1}{b-a}\int_a^b |t - m|\,dt = \frac{(b-a)^2/4}{b-a} = \frac{h}{2}.$$

Since $f_\varepsilon(a) = f_\varepsilon(b) = \sqrt{h^2 + \varepsilon^2}$ and $f_\varepsilon(m) = \varepsilon$, condition (i) with $\beta = 1 - 2\alpha$ implies

$$\frac{h}{2} \le 2\alpha\sqrt{h^2 + \varepsilon^2} + (1 - 2\alpha)\varepsilon \qquad (\forall \varepsilon > 0).$$

Letting $\varepsilon \to 0^+$ yields $\frac{h}{2} \le 2\alpha h$. Dividing by $2h > 0$ gives $\alpha \ge \frac{1}{4}$. $\blacksquare$

---

### Proposition 1 (Polynomial Sharpness and Simić's Test Function)

- **(a)** Simić's function $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ is convex on $[0, 1]$ (since $g''(t) = t^{3/2}(1 - \sqrt{t}) \ge 0$) and satisfies $F_g(0, 1) \approx 0.18127975$, but $g \in C^3([0, 1]) \setminus C^4([0, 1])$ because $g^{(4)}(t) = \frac{3}{4}t^{-1/2} - 2 \to +\infty$ as $t \to 0^+$.
- **(b)** For each integer $n \ge 0$, let $p_n$ be the unique even polynomial of degree $2n + 2$ satisfying $p_n(0) = p_n'(0) = 0$ and $p_n''(u) = (1 - u^2)^n$. Then $p_n \in C^\infty(\mathbb{R})$ is strictly convex on $(-1, 1)$ (and $p_n(u) + \frac{1}{n+1}u^2$ is strictly convex on all of $\mathbb{R}$), with
  $$F_{p_1}(-1, 1) = \frac{9}{50} = 0.18, \qquad F_{p_2}(-1, 1) = \frac{29}{154} \approx 0.18831169 > 0.18128,$$
  and $\lim_{n \to \infty} F_{p_n}(-1, 1) = \frac{1}{4}$.

#### Proof

Part (a) follows by direct differentiation. For part (b), direct integration of $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$ on $[-1, 1]$ yields $\int_{-1}^1 p_2(u)\,du = \frac{29}{105}$, $p_2(0) = 0$, and $p_2(\pm 1) = \frac{11}{30}$, so $F_{p_2}(-1, 1) = \frac{29/210}{11/15} = \frac{29}{154}$. The limit $\lim_{n \to \infty} F_{p_n}(-1, 1) = \frac{1}{4}$ follows immediately from Theorem 2 below because the normalized weights $\frac{(1 - u^2)^n}{\int_0^1 (1 - v^2)^n\,dv}$ concentrate arbitrarily close to $u = 0$: for any $\delta \in (0, 1)$,

$$\frac{\int_\delta^1 (1 - u)(1 - u^2)^n\,du}{\int_0^1 (1 - u)(1 - u^2)^n\,du} \longrightarrow 0 \qquad (n \to \infty),$$

so $\liminf_{n \to \infty} F_{p_n}(-1, 1) \ge \frac{1 - \delta}{4}$ for every $\delta \in (0, 1)$. $\blacksquare$

---

### Theorem 2 (Unified $C^2$ Kernel Identity; cf. [3, Lemmas 1–2])

Let $f \in C^2([a, b])$ with $a < b$, set $m = \frac{a+b}{2}$, $h = \frac{b-a}{2}$, $g(u) := f(m + hu)$ for $u \in [-1, 1]$, and $w(u) := g''(u) + g''(-u)$ for $u \in [0, 1]$. Then:

$$f(a) + f(b) - 2f(m) = \int_0^1 (1 - u)\,w(u)\,du, \tag{2}$$

$$\frac{1}{b-a}\int_a^b f(t)\,dt - f(m) = \frac{1}{4}\int_0^1 (1 - u)^2\,w(u)\,du, \tag{3}$$

$$N_f\!\left(a, b; \tfrac{1}{4}, \tfrac{1}{2}\right) - \frac{1}{b-a}\int_a^b f(t)\,dt = \frac{1}{4}\int_0^1 u(1 - u)\,w(u)\,du. \tag{4}$$

Consequently, for convex $f \in C^2([a, b])$ ($w \ge 0$):

- **(a)** Equality holds in Simić's Theorem 1 if and only if $f'' \equiv 0$ on $[a, b]$ (i.e., $f$ is affine).
- **(b)** If $w$ is nondecreasing on $[0, 1]$ (in particular, if $f''$ is convex, with no $C^4$ assumption required), then $\frac{1}{b-a}\int_a^b f(t)\,dt \le N_f\!\left(a, b; \frac{1}{6}, \frac{2}{3}\right)$.
- **(c)** If $w$ is nonincreasing on $[0, 1]$ (in particular, if $f''$ is concave), the inequality reverses: $N_f\!\left(a, b; \frac{1}{6}, \frac{2}{3}\right) \le \frac{1}{b-a}\int_a^b f(t)\,dt$.

#### Proof

By Taylor's theorem with integral remainder at $u = 0$, for any $x \in [0, 1]$,

$$g(x) - g(0) - xg'(0) = \int_0^x (x - u)g''(u)\,du, \qquad g(-x) - g(0) + xg'(0) = \int_0^x (x - u)g''(-u)\,du.$$

Adding these two identities yields $g(x) + g(-x) - 2g(0) = \int_0^x (x - u)w(u)\,du$. Setting $x = 1$ gives $(2)$. Integrating over $x \in [0, 1]$, dividing by $2$, and swapping the order of integration (Fubini's theorem) gives

$$\frac{1}{2}\int_{-1}^1 g(x)\,dx - g(0) = \frac{1}{2}\int_0^1 w(u)\!\left(\int_u^1 (x - u)\,dx\right)du = \frac{1}{4}\int_0^1 (1 - u)^2\,w(u)\,du,$$

which is $(3)$. Subtracting $(3)$ from $\frac{1}{4}$ times $(2)$ yields $(4)$.

Part (a) follows immediately from $(4)$ since $u(1 - u) > 0$ on $(0, 1)$ and $w \ge 0$ is continuous. For (b), apply Chebyshev's integral inequality on $[0, 1]$ with weight $p(u) = 1 - u \ge 0$, decreasing $\phi(u) = 1 - u$, and nondecreasing $\psi(u) = w(u)$:

$$\frac{1}{2}\int_0^1 (1 - u)^2 w(u)\,du \le \frac{1}{3}\int_0^1 (1 - u)w(u)\,du,$$

so $\frac{1}{4}\int_0^1 (1 - u)^2 w(u)\,du \le \frac{1}{6}\int_0^1 (1 - u)w(u)\,du$. Part (c) reverses the inequality when $w$ is nonincreasing. $\blacksquare$

---

## 7. Lean 4 Formal Verification

The core results — organized into three modules under `lean/SimicHH/` — are formally verified in Lean 4 (`v4.37.1`) and Mathlib (`v4.37.1`) with zero `sorry`s, zero `admit`s, and zero custom axioms (checked via `lean/VerifyAxioms.lean`, confirming every theorem depends only on `[propext, Classical.choice, Quot.sound]`):

- **`SimicHH.HermiteHadamard`:** `simicN`, `hermite_hadamard_right`, `simic_theorem1`, and monotonicity in $\alpha$ (`simicN_mono_of_quarter_le`).
- **`SimicHH.MainTheorem`:** `smoothAbs_contDiff`, `smoothAbs_strictConvexOn`, `simic_norm_forced`, `simic_alpha_ge_quarter`, the full iff characterization `simic_open_problem_resolution`, and `simic_unique_optimal` (`IsLeast`).
- **`SimicHH.PolynomialExample`:** `p2_contDiff`, `p2_convexOn`, `p2_ratio` ($29/154$), and `p2_beats_simic_bound` ($29/154 > 18128/100000 > 1/6$).

---

## 8. Discussion

Our result shows that the optimal constant in the linear endpoint–midpoint refinement of Hermite–Hadamard does *not* improve when moving from arbitrary convex functions to $C^\infty$, real-analytic, or even polynomial strictly convex functions. The geometric reason is transparent from Theorem 2: the ratio $F_f(a, b)$ is a weighted average of $\frac{1}{4}(1 - u)$ against the nonnegative measure $(1 - u)w(u)\,du$, whose supremum $\frac{1}{4}$ is attained at $u = 0$ (the midpoint). Smoothness cannot prevent $f''$ from concentrating arbitrarily tightly around the midpoint.

---

## 9. Limitations

While Simić's Open Question is genuinely documented and unaddressed in all 14 OpenAlex citing works we inspected, we explicitly do *not* claim this result as a deep breakthrough: the proof is elementary and concise once the smoothed absolute-value test family is identified. It also remains possible that a remark or note outside the indexed literature (e.g., an unindexed textbook exercise or blog post) previously noted that $|t - m|$ can be smoothed to achieve $\alpha^* = 1/4$.

---

## 10. Conclusion

We have completely resolved Slavko Simić's Open Question from [2]: the unique best possible bound $N(\alpha^*, \beta^*)$ for all convex $C^\infty$ functions is $N(\frac{1}{4}, \frac{1}{2})$, even over strictly convex real-analytic functions or polynomials. Our unified $C^2$ kernel identity further explains both the sharpness of $\frac{1}{4}$ and the role of higher-order convexity in Simpson-type bounds ($\frac{1}{6}$), and our main theorem is formally verified in Lean 4 + Mathlib.

---

## References

1. P. S. Bullen, *Error estimates for some elementary quadrature rules*, Univ. Beograd. Publ. Elektrotehn. Fak. Ser. Mat. Fiz. **602–633** (1978), 97–103.
2. S. Simić, *Some refinements of Hermite–Hadamard inequality and an open problem*, `arXiv:1611.01905` (2016); Kragujevac J. Math. **42**(3) (2018), 349–356. DOI: [`10.5937/kgjmath1803349s`](https://doi.org/10.5937/kgjmath1803349s).
3. S. Simić and B. Bin-Mohsin, *Some improvements of the Hermite–Hadamard integral inequality*, Symmetry **12**(1) (2020), 117.
4. S. Simić and B. Bin-Mohsin, *Simpson's rule and Hermite–Hadamard inequality for non-convex functions*, Mathematics **8**(8) (2020), 1248.
5. S. Simić and B. Bin-Mohsin, *Some generalizations of the Hermite–Hadamard integral inequality*, J. Inequal. Appl. (2021), 72.
