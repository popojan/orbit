"""All minimal-sum representations (any length) of rationals; bound max(f(rest), a*count)."""
from fractions import Fraction as F
from math import log, ceil, gcd
from functools import lru_cache
from sympy import factorint
from rep2 import ell
import sys, time

@lru_cache(None)
def R(n):
    out = []
    for p, e in factorint(n).items():
        out += e * ([p - 1] + list(R(p - 1)))
    return tuple(sorted(out))

@lru_cache(None)
def fint(n): return sum(R(n))
def f(r): return fint(r.numerator) - fint(r.denominator)

def all_min_sum(r):
    k, short = ell(r, count=True)
    best = [min(sum(t) for t in short)]
    found = []
    def dfs(rr, amin, s, pre):
        if rr == 1:
            if s < best[0]: best[0] = s; found.clear()
            if s == best[0]: found.append(tuple(pre))
            return
        a = max(amin, ceil(1 / (rr - 1)))
        while True:
            cnt = max(1, ceil(log(rr) / log(1 + 1 / a) - 1e-9))
            if s + max(f(rr), a * cnt) > best[0]: break
            dfs(rr * a / (a + 1), a, s + a, pre + [a])
            a += 1
    dfs(F(r), 1, 0, [])
    return best[0], found

if __name__ == "__main__":
    nmax, tlim = int(sys.argv[1]), float(sys.argv[2])
    ties, done, skipped = [], 0, []
    rs = sorted({F(m, n) for n in range(1, nmax + 1) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
    rs += [F(2 * k + 1, k + 1) for k in range(1, 41)]
    for r in dict.fromkeys(rs):
        t0 = time.time()
        s, found = all_min_sum(r)
        done += 1
        if time.time() - t0 > tlim: skipped.append(str(r))
        if len(found) > 1: ties.append((str(r), s, found)); print("TIE", r, s, found, flush=True)
    print("rationals checked:", done, " ties:", len(ties), " slow (> %gs):" % tlim, skipped[:10])
