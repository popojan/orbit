# §11 Q1: parity lemmas along T_h orbits (fixed Python T_h); exhaustive n <= 500 and 2000 random r at b = 64.
import random
from math import gcd, log2
src = open(__file__.replace("98_parity_lemmas", "87_height_descent")).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
T_h = ns["T_h"]
def check(m, n):
    H0, k, bad = max(m, n), 0, []
    while m != n:
        m2, n2, _ = T_h(m, n); k += 1
        if (m % 2 == 0 or n % 2 == 0):
            if 2 * max(m2, n2) > max(m, n): bad.append(("A", m, n, m2, n2))
        elif (m2, n2) != (1, 1) and m2 % 2 and n2 % 2: bad.append(("B", m, n, m2, n2))
        m, n = m2, n2
    if k > 2 * log2(H0): bad.append(("depth", H0, k))
    return bad, k / log2(H0)
tot = viol = 0; worst = 0; first = None
for n in range(2, 501):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        b, w = check(m, n); tot += 1; worst = max(worst, w)
        if b: viol += 1; first = first or b
print(f"exhaustive n<=500: {tot} rationals, orbits with a violation: {viol}, first {first}, max depth/log2 H = {worst:.2f}")
random.seed(20261125); viol = 0; worst = 0
for _ in range(2000):
    n = random.randrange(1 << 63, 1 << 64); m = random.randrange(n + 1, 4 * n)
    if gcd(m, n) != 1: continue
    b, w = check(m, n); worst = max(worst, w); viol += bool(b)
print(f"b=64, 2000 random (m < 4n): orbits with a violation: {viol}, max depth/log2 H = {worst:.2f}")
