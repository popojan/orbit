from math import gcd, log2
from collections import Counter
src = open(__file__.replace('93_exhaustive_depth', '87_height_descent')).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
T_h = ns["T_h"]; memo = {}
def depth(m, n):
    path = []
    while m != n and (m, n) not in memo:
        path.append((m, n)); m, n, _ = T_h(m, n)
    d = 0 if m == n else memo[(m, n)]
    for x in reversed(path): d += 1; memo[x] = d
    return d
over_bits, over_e = Counter(), Counter(); worst_b, worst_e = None, None
for n in range(2, 1001):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        d = depth(m, n); x = d - m.bit_length(); y = d - log2(m - n)
        over_bits[x] += 1
        if worst_b is None or x > worst_b[0]: worst_b = (x, m, n, d)
        if worst_e is None or y > worst_e[0]: worst_e = (y, m, n, d)
print("depth - bits(m) distribution:", sorted(over_bits.items()))
print("worst depth - bits(m):", worst_b, "  worst depth - log2(excess):", (round(worst_e[0], 2),) + worst_e[1:])
