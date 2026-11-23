from fractions import Fraction as F
from math import log, ceil
from rep2 import ell
import sys

def min_sum_reps(r):
    """all nondecreasing lists (any length) with prod(1+1/a)=r and minimal sum"""
    r = F(r)
    k, short = ell(r, count=True)
    best = [min(sum(s) for s in short)]
    found = []
    def lb(rr, a):
        return a * max(1, ceil(log(rr) / log(1 + 1/a) - 1e-9))
    def dfs(rr, amin, s, pre):
        if rr == 1:
            if s < best[0]: best[0] = s; found.clear()
            if s == best[0]: found.append(tuple(pre))
            return
        a = max(amin, ceil(1/(rr-1)))
        while s + lb(rr, a) <= best[0]:
            dfs(rr * a / (a+1), a, s + a, pre + [a])
            a += 1
    dfs(r, 1, 0, [])
    return k, short, best[0], found

for n in range(2, int(sys.argv[1])+1):
    k, short, s, ms = min_sum_reps(n)
    bys = min(short, key=lambda t: (sum(t), t))
    flag = "" if (min(map(len, ms)) == k and s == sum(bys)) else "  <-- global min-sum NOT among shortest"
    print(n, "shortest+minsum", bys, sum(bys), "| global minsum", ms, s, flag, flush=True)
