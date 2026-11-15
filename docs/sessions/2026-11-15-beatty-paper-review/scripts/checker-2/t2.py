from core import *
mp.dps=40
from math import gcd

# ---- eq:bstirling: beta(P,Q) = mu(x)^Q / (sqrt(2 pi x (x+1)) Q^{3/2}) e^{-r}, 0<r<1/(6Q)
bad = 0
worst = 0
for Q in list(range(1, 60)) + [100, 500, 3000]:
    for P in list(range(Q + 1, Q + 40)) + [2 * Q + 1, 7 * Q + 3, 50 * Q + 1, 1000 * Q + 1]:
        x = mpf(P) / Q
        lhs = w(Q, P)
        rhs = mu(x) ** Q / (sqrt(2 * pi * x * (x + 1)) * mpf(Q) ** 1.5)
        r = -log(lhs / rhs)
        if not (0 < r < mpf(1) / (6 * Q)):
            bad += 1
        worst = max(worst, r * 6 * Q)
print('bstirling violations:', bad, ' max r*6Q =', worst)

# ---- epsilon(p/q) = (e^Lambda - 1)/b - 1 vs 2^{-3/2} mu^q
print('eps check:  slope q  eps/(2^-1.5 mu^q)-1   times q')
import itertools
worstq = {}
for lo, hi in [(1.1, 1.3), (1.3, 2.0), (2, 5), (5, 40)]:
    mx = 0
    arg = None
    mn = 0
    for q in list(range(1, 60))+[75,100,150,200,300,400]:
        ps = set()
        for xx in [lo, (lo + hi) / 2, hi * 0.999]:
            p = int(xx * q)
            for pp in (p, p + 1):
                if pp > q and gcd(pp, q) == 1 and lo <= pp / q <= hi:
                    ps.add(pp)
        for p in ps:
            r = Fraction(p, q)
            lam = Lambda(r, 30)
            bb = b(r)
            eps = expm1(lam) / bb - 1
            m_ = mu(r)
            ratio = eps / (2 ** mpf(-1.5) * m_ ** q) - 1
            if abs(ratio * q) > mx:
                mx = abs(ratio * q)
                arg = (p, q, float(ratio))
            assert eps >= 0
    print('slopes in [%g,%g]: max |ratio-1|*q = %.4f at %s' % (lo, hi, mx, arg))

# explicit samples
for (p, q) in [(3, 2), (7, 5), (17, 12), (55, 34), (99, 70), (233, 144), (577, 408), (1393, 985), (22, 7), (355, 113), (2, 1), (5, 1), (101, 100)]:
    r = Fraction(p, q)
    lam = Lambda(r, 30)
    bb = b(r)
    eps = expm1(lam) / bb - 1
    m_ = mu(r)
    print(p, q, 'eps=%.6e  2^-1.5 mu^q=%.6e ratio=%.6f  (ratio-1)*q=%.4f' % (eps, 2 ** mpf(-1.5) * m_ ** q, eps / (2 ** mpf(-1.5) * m_ ** q), (eps / (2 ** mpf(-1.5) * m_ ** q) - 1) * q))
