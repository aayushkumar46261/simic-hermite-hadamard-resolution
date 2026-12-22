"""Numerical verification script for our resolution of Simic's Open Question
(arXiv:1611.01905 / Kragujevac J. Math. 42(3), 2018, pp. 349-356).

Reproduces every numerical value cited in the paper and learning docs.
"""
from fractions import Fraction
import math


def verify_simic_g():
    print("=== 1. Simic's test function g(t) = (4/35) t^(7/2) - (1/12) t^4 on [0, 1] ===")
    g = lambda t: (4.0 / 35.0) * (t ** 3.5) - (t ** 4) / 12.0
    g1 = Fraction(4, 35) - Fraction(1, 12)
    int_g = Fraction(8, 315) - Fraction(1, 60)
    g05 = g(0.5)
    F = (float(int_g) - g05) / (float(g1) - 2.0 * g05)
    print(f"  g(0) = 0, g(1/2) = {g05:.10f}, g(1) = {g1} = {float(g1):.10f}")
    print(f"  int_0^1 g(t) dt = {int_g} = {float(int_g):.10f}")
    print(f"  F_g(0, 1) = {F:.10f} (Simic reported 0.18128)")
    print("  Regularity check: g''(t) = t^(3/2)*(1 - sqrt(t)) >= 0 on [0, 1]")
    print("  g'''(t) = (3/2) t^(1/2) - 2t, finite at 0; g''''(t) = (3/4) t^(-1/2) - 2 -> +inf as t -> 0+")
    print()


def verify_smooth_abs():
    print("=== 2. Smooth strictly convex family f_eps(t) = sqrt((t - 1/2)^2 + eps^2) on [0, 1] ===")
    print(f"  {'eps':>8} | {'integral':>12} | {'N(1/4,1/2)':>12} | {'F_f(0,1)':>12} | {'1/4 - F_f':>12}")
    print("  " + "-" * 66)
    for eps in [1.0, 0.5, 0.2, 0.1, 0.05, 0.02, 0.01, 0.005, 0.001]:
        f = lambda t, e=eps: math.sqrt((t - 0.5) ** 2 + e ** 2)
        int_f = 0.5 * math.sqrt(0.25 + eps ** 2) + (eps ** 2) * math.asinh(0.5 / eps)
        n_q = 0.25 * (f(0.0) + f(1.0)) + 0.5 * f(0.5)
        F = (int_f - f(0.5)) / (f(0.0) + f(1.0) - 2.0 * f(0.5))
        print(f"  {eps:8.4f} | {int_f:12.8f} | {n_q:12.8f} | {F:12.8f} | {0.25 - F:12.8e}")
    print()


def verify_polynomial_family():
    print("=== 3. Strictly convex polynomial family p_n''(u) = (1 - u^2)^n on [-1, 1] ===")
    print(f"  {'n':>4} | {'deg':>4} | {'F_{p_n}(-1,1)':>14} | {'1/4 - F':>12} | exact fraction (n <= 4)")
    print("  " + "-" * 72)
    for n in [0, 1, 2, 3, 4, 5, 10, 20, 40, 80]:
        coeffs = [((-1) ** k) * math.comb(n, k) for k in range(n + 1)]
        f1 = sum(Fraction(coeffs[k], (2 * k + 1) * (2 * k + 2)) for k in range(n + 1))
        avg = sum(Fraction(coeffs[k], (2 * k + 1) * (2 * k + 2) * (2 * k + 3)) for k in range(n + 1))
        F = avg / (2 * f1)
        exact = str(F) if n <= 4 else ""
        print(f"  {n:4d} | {2 * n + 2:4d} | {float(F):14.10f} | {0.25 - float(F):12.8e} | {exact}")
    print()


if __name__ == "__main__":
    verify_simic_g()
    verify_smooth_abs()
    verify_polynomial_family()
