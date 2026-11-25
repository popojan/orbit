from fractions import Fraction as F
from math import gcd, prod
import random
def cf(p, q):
    out = []
    while q: out.append(p // q); p, q = q, p % q
    return out
def sb_left(p, q):
    """digits along the chain of left Stern-Brocot ancestors from 1/1 up to p/q (> 1)"""
    digs = []
    while (p, q) != (1, 1):
        qq = pow(p, -1, q) if q > 1 else 1
        if qq == 0: qq = q
        pp = (p * qq - 1) // q
        assert p * qq - pp * q == 1 and qq <= q and F(pp, qq) < F(p, q)
        digs.append(pp * q); p, q = pp, qq
    return digs[::-1]
random.seed(3); bad = 0
for _ in range(5000):
    q = random.randint(1, 10**6); p = random.randint(q + 1, 50 * q)
    g = gcd(p, q); p //= g; q //= g
    d = sb_left(p, q); c = cf(p, q)
    ok = prod(F(x + 1, x) for x in d) == F(p, q) and max(d) <= p * q and len(d) == sum(c[0::2]) - (len(c) % 2)
    if not ok:
        bad += 1
        if bad < 4: print("mismatch", p, q, len(d), c, sum(c[0::2]))
print("bad:", bad)
print("5/3:", sb_left(5, 3), " 13/10:", sb_left(13, 10), cf(13, 10), " 7/1:", sb_left(7, 1))
