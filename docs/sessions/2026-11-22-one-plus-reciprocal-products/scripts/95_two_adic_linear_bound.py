# §6k: check depth(T2) <= 2*floor(log2(m-n)) + 1 (exhaustive n <= 1000, random b up to 400, adversarial even n).
import random
from math import gcd
def T2(m, n):
    e = m - n; J = e.bit_length() - 1; v = (m & -m).bit_length() - 1
    d = 1 << min(v, J); m2 = m - d; g = gcd(m2, n)
    return m2 // g, n // g
def depth(m, n):
    k = 0
    while m != n: m, n = T2(m, n); k += 1
    return k
viol, tight, tot = 0, 0, 0
for n in range(2, 1001):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        L = (m - n).bit_length() - 1; d = depth(m, n); tot += 1
        viol += d > 2 * L + 1; tight += d == 2 * L + 1
print(f"exhaustive n<=1000: {tot} rationals, violations of 2L+1: {viol}, attained: {tight}")
random.seed(20261125)
for b in (64, 128, 256, 400):
    worst = 0
    for _ in range(2000):
        n = random.randrange(1 << (b - 1), 1 << b) | random.choice([0, 1]); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        L = (m - n).bit_length() - 1; d = depth(m, n); assert d <= 2 * L + 1, (m, n)
        worst = max(worst, d / (2 * L + 1))
    print(f"b={b}: 2000 random, no violation; max depth/(2L+1) = {worst:.2f}", flush=True)
# adversarial: n = 2^k * odd, m = n + (2^j - 1) (all low bits set in the excess)
w = max(depth(n + (1 << j) - 1, n) / (2 * (j - 1) + 1) for k in range(1, 12) for j in range(2, 40)
        for n in [(1 << k) * (2 * random.randrange(1, 10**6) + 1)] if gcd(n + (1 << j) - 1, n) == 1)
print("adversarial family max depth/(2L+1):", round(w, 2))
