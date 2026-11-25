# §6h T1/T2: height-greedy descent T_h(r) = least-height predecessor r*a/(a+1) >= 1; depth vs Stern-Brocot length.
import random, statistics, sys
from math import gcd, isqrt
from fractions import Fraction as F
def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
def rho(n):
    if n % 2 == 0: return 2
    c = 1
    while True:
        x = y = 2; d = 1
        while d == 1:
            x = (x * x + c) % n; y = (y * y + c) % n; y = (y * y + c) % n; d = gcd(abs(x - y), n)
        if d != n: return d
        c += 1
def factor(n, out=None):
    out = {} if out is None else out
    if n == 1: return out
    if is_prime(n): out[n] = out.get(n, 0) + 1; return out
    d = rho(n); factor(d, out); factor(n // d, out); return out
def divisors(n):
    ds = [1]
    for p, e in factor(n).items(): ds = [d * p**k for d in ds for k in range(e + 1)]
    return ds
def T_h(m, n):
    amin = -(-n // (m - n)); best = None
    for g1 in divisors(m):
        for g2 in divisors(n):
            M = g1 * g2; a0 = pow(g1, -1, g2) * g1 - 1 if g2 > 1 else g1 - 1   # a = -1 mod g1, 0 mod g2
            a0 %= M
            a = a0 + M * max(0, -(-(amin - a0) // M))
            if a == 0: a = M
            assert a % g1 == g1 - 1 and a % g2 == 0   # a = -1 mod g1, 0 mod g2
            num, den = m * a, n * (a + 1); g = gcd(num, den); num //= g; den //= g
            key = (max(num, den), a)
            if num >= den and (best is None or key < best[0]): best = (key, num, den, a)
    return best[1], best[2], best[3]
def depth_h(m, n):
    H0, d, digs = max(m, n), 0, []
    while m != n:
        h = max(m, n); m, n, a = T_h(m, n); d += 1; digs.append(a)
        assert max(m, n) < h
    return d, max(digs)
def depth_sb(p, q):
    L = 0
    while (p, q) != (1, 1):
        qq = pow(p, -1, q) if q > 1 else 1
        if qq == 0: qq = q
        p, q = (p * qq - 1) // q, qq; L += 1
    return L
# sanity: product of the orbit digits reproduces r
m, n = 13, 10; r = F(m, n); x = (m, n); prod_ = F(1)
while x[0] != x[1]:
    y = T_h(*x); prod_ *= 1 + F(1, y[2]); x = y[:2]
assert prod_ == r
print("T_h orbit of 7:", [7], end=" ")
x = (7, 1)
while x[0] != x[1]: x = T_h(*x)[:2]; print(F(*x), end=" ")
print()
random.seed(20261125)
for b in (8, 16, 24, 32, 40):
    D, S, A = [], [], []
    while len(D) < 200:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        d, amax = depth_h(m, n); D.append(d); S.append(depth_sb(m, n)); A.append(amax.bit_length())
    print(f"b={b:2d}  T_h depth mean={statistics.mean(D):5.1f} max={max(D):3d} (3b={3*b})  mean/b={statistics.mean(D)/b:.2f}"
          f"  | SB length mean={statistics.mean(S):6.1f} max={max(S):5d}  | max digit bits={max(A)} (2b={2*b})", flush=True)
