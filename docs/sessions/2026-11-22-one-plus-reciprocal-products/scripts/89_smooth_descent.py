# §6h C1: descent using only 100-smooth divisors of m, n plus the left parent (no factoring), vs T_h on the same samples.
import random, statistics
from math import gcd
src = open(__file__.replace("89_smooth_descent", "87_height_descent")).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
depth_h = ns["depth_h"]
SMALL = [p for p in range(2, 101) if all(p % d for d in range(2, p))]
def smooth_divisors(n):
    ds = [1]
    for p in SMALL:
        e = 0
        while n % p == 0: n //= p; e += 1
        if e: ds = [d * p**k for d in ds for k in range(e + 1)]
    return ds
def left_parent(p, q):
    qq = pow(p, -1, q) if q > 1 else 1
    if qq == 0: qq = q
    return (p * qq - 1) // q, qq
def T_B(m, n):
    amin = -(-n // (m - n)); best = None
    pp, qq = left_parent(m, n); best = ((max(pp, qq), pp * n), pp, qq, pp * n)
    for g1 in smooth_divisors(m):
        for g2 in smooth_divisors(n):
            M = g1 * g2; a0 = ((-pow(g1, -1, g2) % g2) * g1 - 1 if g2 > 1 else g1 - 1) % M
            a = a0 + M * max(0, -(-(amin - a0) // M))
            if a == 0: a = M
            num, den = m * a, n * (a + 1); g = gcd(num, den); num //= g; den //= g
            if num >= den and ((max(num, den), a) < best[0]): best = ((max(num, den), a), num, den, a)
    return best[1], best[2]
def depth_B(m, n):
    d = 0
    while m != n:
        h = max(m, n); m, n = T_B(m, n); d += 1; assert max(m, n) < h
    return d
random.seed(20261125)
for b in (8, 16, 24, 32, 40):
    DH, DB = [], []
    while len(DH) < 200:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        DH.append(depth_h(m, n)[0]); DB.append(depth_B(m, n))
    print(f"b={b:2d}  T_h mean={statistics.mean(DH):5.1f} max={max(DH):3d}  |  T_B mean={statistics.mean(DB):5.1f} max={max(DB):3d}"
          f"  ratio of means={statistics.mean(DB)/statistics.mean(DH):.2f}  (3b={3*b})", flush=True)
