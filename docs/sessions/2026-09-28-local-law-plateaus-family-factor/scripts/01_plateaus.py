"""H1: q_-(eps) (smallest denominator of a rational in (alpha-eps, alpha)) equals the denominator of the
first lower semiconvergent whose distance is < eps; the plateau boundaries are the semiconvergent
distances d_{n,m} = (zeta_{n+1} - m) / ((q_n zeta_{n+1} + q_{n-1})(q_{n-1} + m q_n)).  Same for q_+ with
upper semiconvergents.  alpha is a rational proxy from a long CF; everything is exact rational arithmetic.
Brute force: the simplest-rational-in-an-open-interval (Stern-Brocot) algorithm."""
from fractions import Fraction
from math import floor
import random

def from_cf(a):
    x = Fraction(a[-1])
    for t in reversed(a[:-1]): x = t + 1 / x
    return x

def simplest(lo, hi):
    """fraction with the smallest denominator in the open interval (lo, hi), lo < hi"""
    fl = floor(lo)
    if lo == fl:
        return fl + Fraction(1, floor(1 / (hi - fl)) + 1)
    if fl + 1 < hi:
        return Fraction(fl + 1)
    return fl + 1 / simplest(1 / (hi - fl), 1 / (lo - fl))

def convergents(a):
    p0, q0, p1, q1 = 1, 0, a[0], 1
    P, Q = [p1], [q1]
    for t in a[1:]:
        p0, q0, p1, q1 = p1, q1, t * p1 + p0, q0 + t * q1  # careful: q recurrence
        P.append(p1); Q.append(q1)
    return P, Q

def semis_with_formula(a, alpha):
    """all semiconvergents (p, q, side, distance, formula distance) from levels n >= 0:
    s_m = (p_{n-1} + m p_n)/(q_{n-1} + m q_n), m = 1..a_{n+1}, with p_{-1}/q_{-1} = 1/0."""
    P, Q = convergents(a)
    P = [1] + P; Q = [0] + Q          # index shift: P[n+1] = p_n
    out = []
    for n in range(0, len(a) - 1):
        zeta = from_cf(a[n + 1:])       # complete quotient zeta_{n+1}
        pn1, qn1, pn, qn = P[n], Q[n], P[n + 1], Q[n + 1]
        for m in range(1, a[n + 1] + 1):
            p, q = pn1 + m * pn, qn1 + m * qn
            s = Fraction(p, q)
            d_formula = (zeta - m) / ((qn * zeta + qn1) * (qn1 + m * qn))
            out.append((p, q, 'below' if s < alpha else 'above', abs(alpha - s), abs(d_formula)))
            if abs(alpha - s) < Fraction(1, 10 ** 15) and m < a[n + 1] - 1: break   # rest of the family is below the test range
    return out

def check(name, a):
    alpha = from_cf(a)
    S = semis_with_formula(a, alpha)
    formula_ok = all(d == df for *_, d, df in S)
    below = sorted([(q, d) for p, q, side, d, _ in S if side == 'below'])
    above = sorted([(q, d) for p, q, side, d, _ in S if side == 'above'])
    def predicted(eps, lst):                       # first (smallest q) semiconvergent with distance < eps
        for q, d in lst:
            if d < eps: return q
    # test grid: 10^{-j/4} plus points just inside and outside every plateau boundary
    grid = [Fraction(10) ** Fraction(-j, 4) for j in range(4, 60)]
    grid = [Fraction(1, 10 ** (j // 4)) / (Fraction(178, 100) ** (j % 4)) for j in range(4, 60)]
    bounds = [d for q, d in below + above if d > Fraction(1, 10 ** 15)]
    bounds = bounds[::max(1, len(bounds) // 40)]          # at most ~40 boundaries per side
    grid += [d * (1 + Fraction(1, 10 ** 6)) for d in bounds] + [d * (1 - Fraction(1, 10 ** 6)) for d in bounds]
    bad_minus = bad_plus = 0; n = 0
    for eps in grid:
        if eps > Fraction(1, 10 ** 15) and eps < Fraction(1, 2):
            n += 1
            qm = simplest(alpha - eps, alpha).denominator
            qp = simplest(alpha, alpha + eps).denominator   # open on both ends; the paper's (alpha, alpha+eps] differs only at boundary points
            if qm != predicted(eps, below): bad_minus += 1
            if qp != predicted(eps, above): bad_plus += 1
    print(f'{name:10} formula d==alpha-s: {formula_ok}   grid points {n}: q_- mismatches {bad_minus}, q_+ mismatches {bad_plus}   (plateau values below: {[q for q, d in below][:8]})')

random.seed(2)
cases = {'phi': [1] * 60, 'sqrt2': [1] + [2] * 40, 'e': [2, 1, 2] + [x for k in range(1, 14) for x in (1, 1, 2 * k + 2)],
         'alpha_L': [1, 2, 4, 81, 534361, 534361 ** 2 * 5, 1, 1, 1, 1, 1],
         'random': [1] + [random.randint(1, 9) for _ in range(40)], 'one-big': [1, 1, 30] + [1] * 40}
for name, a in cases.items(): check(name, a)
