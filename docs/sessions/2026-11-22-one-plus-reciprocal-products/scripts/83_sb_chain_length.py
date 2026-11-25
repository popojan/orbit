# §6f F1: length of the Stern-Brocot chain representation, random m/n in (1,2) with b-bit n.
import random, statistics
from math import gcd
def length(p, q):
    L = 0
    while (p, q) != (1, 1):
        qq = pow(p, -1, q) if q > 1 else 1
        if qq == 0: qq = q
        p, q = (p * qq - 1) // q, qq; L += 1
    return L
random.seed(20261125)
for b in (8, 16, 24, 32, 40):
    Ls = []
    while len(Ls) < 300:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) == 1: Ls.append(length(m, n))
    print(f"b={b:2d}  mean={statistics.mean(Ls):7.1f}  median={statistics.median(Ls):6.1f}  max={max(Ls):8d}  mean/b={statistics.mean(Ls)/b:5.2f}  mean/b^2={statistics.mean(Ls)/b**2:.3f}")
