# §6k D1/D2: 2-adic numerator descent T2(m/n) = (m - d)/n, d = 2^min(v2(m), floor(log2(m - n))).
import random, statistics
from math import gcd
from fractions import Fraction as F
def T2(m, n):
    e = m - n; J = e.bit_length() - 1; v = (m & -m).bit_length() - 1
    d = 1 << min(v, J); m2 = m - d; g = gcd(m2, n)
    return m2 // g, n // g, (m - d) // d
def orbit(m, n):
    L = (m - n).bit_length() - 1; digs = []; r = F(m, n)
    while m != n: m, n, a = T2(m, n); digs.append(a)
    from math import prod
    assert prod(1 + F(1, a) for a in digs) == r
    return len(digs), L, max(digs)
bad = 0; worst = (0, None)
for n in range(2, 301):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        d, L, amax = orbit(m, n)
        if d > (L + 1) * (L + 2) // 2 or amax >= m: bad += 1
        if d / ((L + 1) * (L + 2) / 2) > worst[0]: worst = (d / ((L + 1) * (L + 2) / 2), (m, n, d, L))
print("D1 exhaustive n<=300: violations:", bad, "  max depth/bound:", round(worst[0], 2), worst[1])
src = open(__file__.replace("94_two_adic_descent", "87_height_descent")).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
random.seed(20261125)
for b in (8, 16, 24, 32, 40):
    D, R, DH = [], [], []
    while len(D) < 200:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        d, L, amax = orbit(m, n); assert d <= (L + 1) * (L + 2) // 2 and amax < m
        D.append(d); R.append(d / ((L + 1) * (L + 2) / 2)); DH.append(ns["depth_h"](m, n)[0])
    print(f"b={b:2d}  T2 depth mean={statistics.mean(D):6.1f} max={max(D):4d}  mean/b={statistics.mean(D)/b:.2f}  b^2/4={b*b/4:.0f}"
          f"  max depth/bound={max(R):.2f}  | T_h mean={statistics.mean(DH):5.1f}", flush=True)
