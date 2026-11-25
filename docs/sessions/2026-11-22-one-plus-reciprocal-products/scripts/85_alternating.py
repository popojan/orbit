# §6f A1: alternating greedy product, number of factors K and bits of the largest digit, random m/n in (1,2).
import random, statistics
from math import gcd
def alt(m, n):
    num, den, sign, K, mb = m, n, 1, 0, 0
    while num != den:
        if sign > 0: a = den // (num - den); num, den = num * a, den * (a + 1)   # largest a with 1+1/a >= r
        else:        a = den // (den - num); num, den = num * a, den * (a - 1)   # largest a with 1-1/a <= r
        g = gcd(num, den); num //= g; den //= g; K += 1; mb = max(mb, a.bit_length()); sign = -sign
        if mb > 1 << 22: return K, mb
    return K, mb
random.seed(20261125)
for b in (4, 8, 12, 16, 20, 24, 32):
    Ks, Bs = [], []
    while len(Ks) < 300:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n) if n > 1 else 3
        if gcd(m, n) == 1: K, mb = alt(m, n); Ks.append(K); Bs.append(mb)
    print(f"b={b:2d}  K median={statistics.median(Ks):4.1f} mean={statistics.mean(Ks):5.2f}  largest-digit bits median={statistics.median(Bs):6.0f} max={max(Bs)}")
