# §6j W1/W2: worst depth of T_h over m in (n, 2n) for prime n near 2^k; memoised depth.
import random, sys
from math import gcd
src = open(__file__.replace("92_worst_case_prime_denominator", "87_height_descent")).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
T_h, is_prime = ns["T_h"], ns["is_prime"]
sys.setrecursionlimit(100000); memo = {}
def depth(m, n):
    path = []
    while m != n and (m, n) not in memo:
        path.append((m, n)); m, n, _ = T_h(m, n)
    d = 0 if m == n else memo[(m, n)]
    for x in reversed(path): d += 1; memo[x] = d
    return d
def worst_orbit(m, n):
    out = [(m, n)]
    while m != n: m, n, _ = T_h(m, n); out.append((m, n))
    return out
random.seed(20261125)
for k in (12, 16, 20):
    ps = []; p = (1 << k) + 1
    while len(ps) < 3:
        if is_prime(p): ps.append(p)
        p += 2 * random.randint(1, 50)
    for n in ps:
        ms = range(n + 1, 2 * n) if k <= 16 else random.sample(range(n + 1, 2 * n), 50000)
        best = max(((depth(m, n) / m.bit_length(), m) for m in ms))
        m = best[1]; orb = worst_orbit(m, n)
        fixed_den = sum(1 for (a, b), (c, d) in zip(orb, orb[1:]) if b == d)
        print(f"k={k} n={n}: max depth/bits = {best[0]:.2f} at m={m} (depth {len(orb)-1}), steps with fixed denominator: {fixed_den}", flush=True)
