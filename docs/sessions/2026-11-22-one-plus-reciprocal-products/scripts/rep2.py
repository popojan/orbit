from fractions import Fraction as F
from math import ceil, floor, log2
import sys
sys.setrecursionlimit(10000)

def reps(r, k, amin=1, limit=None):
    """all nondecreasing (a_1..a_k), a_i>=amin, with prod(1+1/a_i) == r"""
    if k == 0:
        return [()] if r == 1 else []
    if r <= 1:
        return []
    out = []
    lo = max(amin, ceil(1/(r-1)))           # factor <= r
    # factor^k >= r  ->  a <= 1/(r^(1/k)-1)
    hi = floor(1/(float(r)**(1/k)-1)) + 3   # float only as a hint; exact break below
    for a in range(lo, hi+1):
        f = F(a+1, a)
        if f**k < r: break
        for t in reps(r/f, k-1, a):
            out.append((a,)+t)
            if limit and len(out) >= limit: return out
    return out

def ell(r, count=False):
    k = max(1, ceil(log2(r)))
    while True:
        s = reps(F(r), k, limit=None if count else 1)
        if s: return k, s
        k += 1

if __name__ == "__main__":
    M = int(sys.argv[1])
    rows = []
    for N in range(2, M+1):
        k, s = ell(N, count=True)
        rows.append((N, k, k - ceil(log2(N)), len(s), s[0]))
    for row in rows[:40]: print(*row)
    from collections import Counter
    print("excess distribution:", Counter(r[2] for r in rows))
    print("excess>=2:", [r[0] for r in rows if r[2]>=2][:40])
    print("ell sequence:", [r[1] for r in rows][:60])
