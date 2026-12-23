# Proof Explanation (Step by Step)

This guide explains every single step of our complete resolution of Simić's Open Question at an undergraduate Calculus I–II level.

---

## Step 1: The Upper Bound (Simić's Theorem 1)

**Claim:** For any continuous convex function $f : [a, b] \to \mathbb{R}$ ($a < b$), with $m = \frac{a+b}{2}$,
$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f(m).$$

**Proof:**
1. First recall the right-hand side of Hermite–Hadamard on any interval $[u, v]$ ($u < v$). For any $x \in [u, v]$, write
   $$x = \frac{v - x}{v - u} \cdot u + \frac{x - u}{v - u} \cdot v.$$
   The two weights $\frac{v-x}{v-u}$ and $\frac{x-u}{v-u}$ are nonnegative and sum to $1$. By convexity,
   $$f(x) \le \frac{v - x}{v - u} f(u) + \frac{x - u}{v - u} f(v).$$
   Integrating both sides from $u$ to $v$ (the right-hand side is just a trapezoid of width $v-u$ and heights $f(u), f(v)$):
   $$\int_u^v f(x)\,dx \le (v - u)\,\frac{f(u) + f(v)}{2}.$$
2. Apply this to the left half $[a, m]$ (width $\frac{b-a}{2}$):
   $$\int_a^m f(t)\,dt \le \frac{b-a}{2}\cdot\frac{f(a) + f(m)}{2} = \frac{b-a}{4}\bigl(f(a) + f(m)\bigr).$$
3. Apply it to the right half $[m, b]$ (width $\frac{b-a}{2}$):
   $$\int_m^b f(t)\,dt \le \frac{b-a}{2}\cdot\frac{f(m) + f(b)}{2} = \frac{b-a}{4}\bigl(f(m) + f(b)\bigr).$$
4. Add the two inequalities and divide by $b - a$:
   $$\frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{1}{4}\bigl(f(a) + f(b)\bigr) + \frac{1}{2}f(m). \qquad \square$$

---

## Step 2: Why $2\alpha + \beta = 1$ Is Forced (Even for Strictly Convex $C^\infty$ Functions)

Suppose $(\alpha, \beta) \in \mathbb{R}^2$ satisfies
$$\frac{1}{b-a}\int_a^b f(t)\,dt \le \alpha\bigl(f(a) + f(b)\bigr) + \beta f(m)$$
for every strictly convex $C^\infty$ function $f : \mathbb{R} \to \mathbb{R}$.

Test the family $f_c(t) = c + t^2$ for arbitrary $c \in \mathbb{R}$. Adding a constant $c$ does not change $f_c''(t) = 2 > 0$, so $f_c$ is strictly convex and $C^\infty$ for *every* $c \in \mathbb{R}$! Substituting $f_c$ into the inequality gives:
$$\frac{1}{b-a}\int_a^b t^2\,dt + c \le \alpha(a^2 + b^2) + \beta m^2 + (2\alpha + \beta)c.$$
Rearranging:
$$(1 - (2\alpha + \beta))c \le K,$$
where $K = \alpha(a^2 + b^2) + \beta m^2 - \frac{b^3 - a^3}{3(b-a)}$ does not depend on $c$. If $1 - (2\alpha + \beta) \neq 0$, we can choose $c$ with the same sign and huge magnitude to make the left-hand side exceed $K$ — contradiction! Therefore **$2\alpha + \beta = 1$**. $\square$

*(Notice this improves on testing $f(t) = \pm 1$, which are convex but not strictly convex!)*

---

## Step 3: Sharpness — Why $\alpha \ge \frac{1}{4}$ Always

Let $m = \frac{a+b}{2}$ and $h = \frac{b-a}{2} > 0$. For every $\varepsilon > 0$, define
$$f_\varepsilon(t) := \sqrt{(t - m)^2 + \varepsilon^2}.$$

1. **$f_\varepsilon$ is $C^\infty$ (in fact real-analytic) on $\mathbb{R}$:**
   Because $(t - m)^2 + \varepsilon^2 \ge \varepsilon^2 > 0$, we never hit the singularity of $\sqrt{\cdot}$ at $0$.
2. **$f_\varepsilon$ is strictly convex on $\mathbb{R}$:**
   Differentiate once (chain rule):
   $$f_\varepsilon'(t) = \frac{t - m}{\sqrt{(t - m)^2 + \varepsilon^2}}.$$
   Differentiate again (quotient rule):
   $$f_\varepsilon''(t) = \frac{\sqrt{(t-m)^2 + \varepsilon^2} - \frac{(t-m)^2}{\sqrt{(t-m)^2+\varepsilon^2}}}{(t-m)^2 + \varepsilon^2} = \frac{\varepsilon^2}{\bigl((t-m)^2 + \varepsilon^2\bigr)^{3/2}} > 0.$$
   Since $f_\varepsilon''(t) > 0$ everywhere, $f_\varepsilon$ is strictly convex on $\mathbb{R}$.
3. **Lower bound the integral (no antiderivative needed!):**
   For every $t \in \mathbb{R}$, $(t - m)^2 + \varepsilon^2 \ge (t - m)^2$, so taking square roots gives
   $$f_\varepsilon(t) \ge |t - m|.$$
   Integrating from $a$ to $b$:
   $$\int_a^b f_\varepsilon(t)\,dt \ge \int_a^b |t - m|\,dt = 2\int_0^h u\,du = h^2 = \frac{(b-a)^2}{4}.$$
   Dividing by $b - a = 2h$:
   $$\frac{1}{b-a}\int_a^b f_\varepsilon(t)\,dt \ge \frac{h}{2}.$$
4. **Evaluate endpoints and midpoint:**
   Since $a - m = -h$ and $b - m = h$:
   $$f_\varepsilon(a) = f_\varepsilon(b) = \sqrt{h^2 + \varepsilon^2}, \qquad f_\varepsilon(m) = \varepsilon.$$
   Thus (using $\beta = 1 - 2\alpha$):
   $$N_{f_\varepsilon}(a, b; \alpha, 1 - 2\alpha) = 2\alpha\sqrt{h^2 + \varepsilon^2} + (1 - 2\alpha)\varepsilon.$$
5. **Take the limit $\varepsilon \to 0^+$:**
   Since the inequality holds for every $\varepsilon > 0$,
   $$\frac{h}{2} \le 2\alpha\sqrt{h^2 + \varepsilon^2} + (1 - 2\alpha)\varepsilon.$$
   As $\varepsilon \to 0^+$, the right-hand side converges to $2\alpha\sqrt{h^2} + 0 = 2\alpha h$. Hence
   $$\frac{h}{2} \le 2\alpha h.$$
   Dividing by $2h > 0$ gives **$\alpha \ge \frac{1}{4}$**! $\square$

---

## Step 4: Combining Steps 1–3 (Monotonicity in $\alpha$)

For any valid pair $(\alpha, \beta)$ with $2\alpha + \beta = 1$ and $\alpha \ge \frac{1}{4}$,
$$N_f(a, b; \alpha, \beta) - N_f(a, b; \tfrac{1}{4}, \tfrac{1}{2}) = \left(\alpha - \tfrac{1}{4}\right)\bigl(f(a) + f(b) - 2f(m)\bigr) \ge 0$$
by midpoint convexity $f(m) \le \frac{f(a)+f(b)}{2}$. Hence $(\alpha^*, \beta^*) = \bigl(\frac{1}{4}, \frac{1}{2}\bigr)$ is the **unique** best possible pair. $\square$

---

## Step 5: Bonus — Strictly Convex Polynomials & Critique of Simić's $g(t)$

Can you even restrict to **polynomials**? **Yes!** For each integer $n \ge 0$, define $p_n$ on $[-1, 1]$ by
$$p_n(0) = 0, \qquad p_n'(0) = 0, \qquad p_n''(u) = (1 - u^2)^n.$$
Then $p_n$ is an even polynomial of degree $2n + 2$ with $p_n''(u) > 0$ on $(-1, 1)$ (and adding $\frac{1}{n}u^2$ makes $p_n'' > 0$ on all of $[-1, 1]$).

- At $n = 0$: $p_0(u) = \frac{u^2}{2}$, giving $F_{p_0}(-1, 1) = \frac{1}{6}$.
- At $n = 1$: $p_1(u) = \frac{u^2}{2} - \frac{u^4}{12}$, giving $F_{p_1}(-1, 1) = \frac{9}{50} = 0.18 > \frac{1}{6}$.
- At $n = 2$: $p_2(u) = \frac{u^2}{2} - \frac{u^4}{6} + \frac{u^6}{30}$, giving $F_{p_2}(-1, 1) = \frac{29}{154} \approx 0.18831 > 0.18128$ — **already beating Simić's $C^3$ test function** $g(t) = \frac{4}{35}t^{7/2} - \frac{1}{12}t^4$!
- As $n \to \infty$, the mass of $(1 - u^2)^n$ concentrates sharply around $u = 0$, driving $F_{p_n}(-1, 1) \to \frac{1}{4}$.

---

## Step 6: Bonus — Unified $C^2$ Kernel Identity

For any $f \in C^2([a, b])$, rescale to $g(u) = f(m + hu)$ on $[-1, 1]$ and set $w(u) = g''(u) + g''(-u)$. By integration by parts on $[0, 1]$:
- **Denominator:** $g(-1) + g(1) - 2g(0) = \int_0^1 (1 - u)\,w(u)\,du$.
- **Numerator:** $\frac{1}{2}\int_{-1}^1 g(u)\,du - g(0) = \frac{1}{4}\int_0^1 (1 - u)^2\,w(u)\,du$.
- **Gap to $\frac{1}{4}$:** $N_f(a, b; \tfrac{1}{4}, \tfrac{1}{2}) - \frac{1}{b-a}\int_a^b f(t)\,dt = \frac{1}{4}\int_0^1 u(1 - u)\,w(u)\,du$.

This immediately yields:
1. **Exactness of $\frac{1}{4}$:** Since $0 \le 1 - u \le 1$, the ratio is $\le \frac{1}{4}$, with equality iff $f'' \equiv 0$ on $[a, b]$ (for $C^2$ convex functions).
2. **Generalization of Simić's Theorem 3:** Whenever $w(u)$ is nondecreasing on $[0, 1]$ (in particular whenever $f''$ is convex — no $C^4$ hypothesis needed!), Chebyshev's integral inequality gives $F_f(a, b) \le \frac{1}{6}$.
3. **Dual:** Whenever $w(u)$ is nonincreasing on $[0, 1]$ (e.g., $f''$ is concave), $F_f(a, b) \ge \frac{1}{6}$.
