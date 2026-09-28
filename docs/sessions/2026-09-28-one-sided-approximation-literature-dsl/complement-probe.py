"""EF(q) and EF(1-q): denominators of the fully expanded CF-Egypt representation (egypt --raw,
limit above every tuple length), checked for (a) sum 1, (b) disjointness, over all reduced a/b, b <= B.
Also prints the lower/upper best-approximation sequences for 7/19."""
from math import gcd
from fractions import Fraction
from itertools import accumulate
import sys

def tuples(a, b):
    """CF-Egypt bijection: (q_{2k-2}, q_{2k-1}, 1, a_{2k}); last tuple (q_{n-1}, q_n - q_{n-1}, 1, 1) if n odd."""
    cf = []; x, y = a, b
    while y:
        cf.append(x // y); x, y = y, x % y
    n = len(cf) - 1
    if n == 0: return []
    if n == 1: return [(1, b - 1, 1, 1)]
    qs = [1, cf[1]]
    for i in range(2, len(cf)): qs.append(cf[i] * qs[-1] + qs[-2])
    t = []
    for k in range(1, (n + 1) // 2 + 1):
        if k < (n + 1) // 2 or n % 2 == 0: t.append((qs[2*k-2], qs[2*k-1], 1, cf[2*k]))
        else: t.append((qs[n-1], qs[n] - qs[n-1], 1, 1))
    return t

def dens(a, b):
    return [(u + v*(k-1)) * (u + v*k) for (u, v, i, j) in tuples(a, b) for k in range(1, j + 1)]

B = int(sys.argv[1]) if len(sys.argv) > 1 else 300
total = overlap = badsum = 0; first = None
for b in range(2, B + 1):
    for a in range(1, b):
        if gcd(a, b) != 1 or 2 * a == b: continue
        d1, d2 = dens(a, b), dens(b - a, b); total += 1
        if set(d1) & set(d2):
            overlap += 1; first = first or (a, b)
        if sum(Fraction(1, d) for d in d1 + d2) != 1: badsum += 1
print(f"reduced a/b, b <= {B}, excluding 1/2: {total}; sum != 1: {badsum}; overlapping denominators: {overlap} ({100*overlap/total:.1f}%), first {first}")
a, b = 7, 19
low = list(accumulate(Fraction(1, d) for d in dens(a, b)))
up = [1 - s for s in accumulate(Fraction(1, d) for d in dens(b - a, b))]
print("7/19 lower:", dens(a, b), "->", [str(s) for s in low])
print("7/19 upper:", dens(b - a, b), "->", [str(s) for s in up])
