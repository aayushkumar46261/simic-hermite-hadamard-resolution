# Glossary

| Term / Symbol | Meaning |
|---|---|
| $C^k(I)$ | Functions on interval $I$ whose derivatives up to order $k$ exist and are continuous. |
| $C^\infty(I)$ | Infinitely differentiable functions on $I$ (all derivatives exist and are continuous). |
| $C^\omega(I)$ | Real-analytic functions on $I$ (locally equal to their convergent Taylor series). |
| Convex function | Satisfies $f(px + qy) \le pf(x) + qf(y)$ for all $x, y \in I$ and $p, q \ge 0$ with $p+q=1$. |
| Strictly convex | Strict inequality above whenever $x \neq y$ and $p, q \in (0, 1)$. |
| $m$ | Midpoint $\frac{a+b}{2}$ of the interval $[a, b]$. |
| $h$ | Half-width $\frac{b-a}{2}$ of the interval $[a, b]$. |
| $N_f(a, b; \alpha, \beta)$ | Simić's upper-bound functional $\alpha(f(a) + f(b)) + \beta f\!\left(\frac{a+b}{2}\right)$. |
| $F_f(a, b)$ | Simić's ratio $\frac{\frac{1}{b-a}\int_a^b f(t)\,dt - f(m)}{f(a)+f(b)-2f(m)}$. |
| $f_\varepsilon(t)$ | Smoothed absolute-value hyperbola $\sqrt{(t - m)^2 + \varepsilon^2}$ ($\varepsilon > 0$). |
| $p_n(u)$ | Even polynomial with $p_n(0) = p_n'(0) = 0$ and $p_n''(u) = (1 - u^2)^n$. |
| $w(u)$ | Symmetrized second derivative $g''(u) + g''(-u)$ on $[0, 1]$. |
| Hermite–Hadamard | $f(m) \le \frac{1}{b-a}\int_a^b f(t)\,dt \le \frac{f(a)+f(b)}{2}$ for convex $f$. |
| Simpson's rule | Quadrature rule corresponding to $N_f(a, b; 1/6, 2/3)$, exact for cubics. |
| Lean 4 / Mathlib | Proof assistant and its community mathematics library used for machine-checked verification. |
