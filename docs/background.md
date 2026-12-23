# Background & Prerequisite Guide

Every concept in this project builds directly on Calculus I, Calculus II, and introductory Real Analysis. Below, each idea is given a rigorous definition, an intuitive picture, a concrete example, and its exact role in our proof.

---

## 1. Convex and Strictly Convex Functions

- **Rigorous definition:** A function $f : I \to \mathbb{R}$ on an interval $I \subseteq \mathbb{R}$ is **convex** if for all $x, y \in I$ and all $p, q \ge 0$ with $p + q = 1$,
  $$f(px + qy) \le p f(x) + q f(y).$$
  It is **strictly convex** if the inequality is strict whenever $x \neq y$ and $p, q \in (0, 1)$.
- **Intuition:** Every secant line segment connecting two points $(x, f(x))$ and $(y, f(y))$ on the graph lies *on or above* the graph (strictly above for strict convexity). The graph "curves upward like a bowl."
- **Examples:** $f(t) = t^2$ (strictly convex), $f(t) = |t|$ (convex, not strictly convex), $f(t) = e^t$ (strictly convex).
- **Connection to our problem:** Convexity is the single hypothesis behind the Hermite–Hadamard inequality and Simić's refinement. Notice that $f(t) = |t - m|$ has a sharp corner at $m$, which is why it isn't $C^\infty$ — smoothing that corner to $\sqrt{(t - m)^2 + \varepsilon^2}$ is the heart of our proof!

---

## 2. Second-Derivative Test for Convexity

- **Rigorous definition / theorem:** If $f$ is twice differentiable on an open interval $I$ (or continuous on $[a, b]$ and twice differentiable on $(a, b)$):
  - $f''(t) \ge 0$ for all $t \in I \implies f$ is convex on $I$.
  - $f''(t) > 0$ for all $t \in I \implies f$ is strictly convex on $I$ (because $f'$ is strictly increasing).
- **Intuition:** $f'' > 0$ means the slope $f'$ is always increasing as you move left to right, so the curve bends strictly upward everywhere.
- **Example:** For $f_\varepsilon(t) = \sqrt{(t - m)^2 + \varepsilon^2}$ ($\varepsilon > 0$),
  $$f_\varepsilon''(t) = \frac{\varepsilon^2}{\bigl((t - m)^2 + \varepsilon^2\bigr)^{3/2}} > 0.$$
- **Connection to our problem:** Gives a one-line proof that $f_\varepsilon$ is strictly convex on all of $\mathbb{R}$, and lets us check convexity of both Simić's $g(t)$ and our polynomial family $p_n(u)$.

---

## 3. Smoothness Classes: $C^k(I)$, $C^\infty(I)$, and Real-Analytic ($C^\omega$)

- **Rigorous definition:**
  - $f \in C^k(I)$ means $f, f', f'', \dots, f^{(k)}$ all exist and are continuous on $I$.
  - $f \in C^\infty(I)$ means $f$ has continuous derivatives of *every* order $k \ge 0$ on $I$.
  - $f$ is **real-analytic** ($C^\omega(I)$) if near every point $t_0 \in I$, $f(t)$ equals its convergent Taylor series.
- **Intuition:** $C^k$ measures how "smooth" a function is — no jumps ($C^0$), no corners ($C^1$), no sudden jumps in curvature ($C^2$), and so on. $C^\infty$ functions are infinitely smooth; polynomials and $\sqrt{u^2 + \varepsilon^2}$ ($\varepsilon > 0$) are even nicer (real-analytic).
- **Example / Catch:** $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$ is $C^3([0,1])$, **not** $C^4([0,1])$ or $C^\infty([0,1])$, because $g^{(4)}(t) = \frac{3}{4}t^{-1/2} - 2 \to +\infty$ as $t \to 0^+$.
- **Connection to our problem:** Simić asked for the best possible constant over $C^\infty(I)$. Our $f_\varepsilon$ belongs to $C^\omega(\mathbb{R}) \subset C^\infty(\mathbb{R})$.

---

## 4. The Classical Hermite–Hadamard Inequality

- **Statement:** If $f : [a, b] \to \mathbb{R}$ is convex and continuous ($a < b$), then
  $$f\!\left(\frac{a+b}{2}\right) \le \frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{f(a) + f(b)}{2}.$$
- **Intuition:** The average height of a convex bowl lies between its height at the midpoint (tangent line lies below the curve) and the average of its endpoint heights (secant line lies above the curve).
- **Example:** For $f(t) = t^2$ on $[0, 1]$: $\frac{1}{4} \le \frac{1}{3} \le \frac{1}{2}$.
- **Connection to our problem:** Applying the right-hand inequality separately to $[a, \frac{a+b}{2}]$ and $[\frac{a+b}{2}, b]$ and averaging gives Simić's Theorem 1:
  $$\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f\!\left(\frac{a+b}{2}\right).$$

---

## 5. Simpson's Rule

- **Statement:** For $f \in C^4([a, b])$ and $m = \frac{a+b}{2}$, $h = \frac{b-a}{2}$,
  $$\frac{1}{b-a}\int_a^b f(t)\,dt = \frac{1}{6}f(a) + \frac{2}{3}f(m) + \frac{1}{6}f(b) - \frac{h^4}{90(b-a)}f^{(4)}(\xi)$$
  for some $\xi \in (a, b)$.
- **Intuition:** Simpson's rule fits a parabola through $(a, f(a)), (m, f(m)), (b, f(b))$. It corresponds to Simić's $N(1/6, 2/3)$!
- **Connection to our problem:** When $f^{(4)} \ge 0$, the error term is $\le 0$, so $N(1/6, 2/3)$ is an upper bound. That is why Simić wondered whether the best constant $\alpha^*$ over $C^\infty$ convex functions lies somewhere between $1/6 \approx 0.1667$ and $1/4 = 0.25$ (he got $0.18128$ from $g(t)$).

---

## 6. Integration by Parts & Kernel Representations

- **Concept:** Repeated integration by parts turns a difference of function values and integrals into an integral against a simple nonnegative weight function (a *kernel*) times $f''$.
- **Connection to our problem:** Our bonus theorem expresses both the numerator and denominator of Simić's ratio $F_f(a, b)$ as integrals against $(1-u)^2$ and $(1-u)$ times $w(u) = g''(u) + g''(-u)$. This immediately exposes why $u = 0$ (the midpoint) gives the extremal ratio $\frac{1}{4}$.

---

## 7. Chebyshev's Integral Inequality

- **Statement:** If $p : [0, 1] \to [0, \infty)$ is integrable, $\phi : [0, 1] \to \mathbb{R}$ is nonincreasing, and $\psi : [0, 1] \to \mathbb{R}$ is nondecreasing, then
  $$\left(\int_0^1 p(u)\,du\right)\left(\int_0^1 p(u)\phi(u)\psi(u)\,du\right) \le \left(\int_0^1 p(u)\phi(u)\,du\right)\left(\int_0^1 p(u)\psi(u)\,du\right).$$
- **Intuition:** Pairing large values of $\phi$ with small values of $\psi$ produces a smaller average than the product of their separate averages.
- **Connection to our problem:** Setting $p(u) = 1-u$, $\phi(u) = 1-u$, and $\psi(u) = w(u)$ proves Simić's Theorem 3 ($\alpha \le 1/6$) whenever $w$ is nondecreasing on $[0, 1]$ — requiring only $C^2$, not $C^4$!
