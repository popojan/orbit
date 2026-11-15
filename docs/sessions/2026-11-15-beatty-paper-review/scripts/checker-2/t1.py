from core import *
import numpy as np, time

# ---- 1. validate series vs closed forms and an independent float DP
phi = (1 + sqrt(5)) / 2
t = time.time()
print('C(2) - 1/phi^2 =', C(Fraction(2), 40) - 1 / phi ** 2)
print('C(3/2) =', C(Fraction(3, 2), 30))
print('C(sqrt2)=', C(sqrt(2), 30))
print('C(phi)  =', C(phi, 30))
print('C(e)  =', C(mp.e, 30))
print('C(pi)  =', C(mp.pi, 30))
print('time', time.time() - t)


def dp_sigma(a, ncols, strict=False):
    """P(S_n <= floor(a n) (or < a n) for n<=ncols) by DP on S_n, float64."""
    M = bfloor(a, ncols) + 2
    old = np.zeros(M)
    old[0] = 1.0
    for n in range(1, ncols + 1):
        new = np.empty(M)
        acc = 0.0
        # new[k] = sum_{j<=k} old[j] 2^-(k-j+1)
        for k in range(M):
            acc = (acc + old[k]) / 2
            new[k] = acc
        cap = bfloor(a, n)
        if strict and isinstance(a, Fraction) and n % a.denominator == 0:
            cap -= 1
        new[cap + 1:] = 0
        old = new
    return old.sum()


print('--- table of jumps: series vs DP (800 columns)')
for r in [Fraction(3, 2), Fraction(4, 3), Fraction(5, 3), Fraction(6, 5), Fraction(7, 5), Fraction(8, 5), Fraction(10, 7)]:
    c = C(r, 14)
    cm = Cminus(r, 14)
    lam = Lambda(r)
    J = cm * expm1(lam)
    ncol = 700 if r != Fraction(6, 5) else 2500
    d = dp_sigma(r, ncol) / 2
    dm = dp_sigma(r, ncol, strict=True) / 2
    print(r, 'C-=%.6f C=%.6f J=%.5f q2J=%.4f | J(Bizley)-J(series)=%.1e | DP: C-=%.6f C=%.6f' % (
        cm, c, c - cm, r.denominator ** 2 * (c - cm), J - (c - cm), dm, d))
