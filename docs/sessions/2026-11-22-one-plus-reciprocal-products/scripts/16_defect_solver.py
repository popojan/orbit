"""Least-sum representation via defects (README §12).
Sum = f(r) + min total defect of factors with a+1 composite whose coordinates c(a) = e(a+1) - e(a)
cover the negative coordinates of e(r); seeds (a+1 prime) fill the rest at zero defect.
Candidates are restricted to a <= A (an assumption, tested against the exact search)."""
from fractions import Fraction as F
from collections import Counter, defaultdict
from functools import lru_cache
from sympy import factorint
import numpy as np

A = 2**17

spf = np.zeros(A + 3, dtype=np.int64)
for i in range(2, A + 3):
    if spf[i] == 0:
        spf[i::i][spf[i::i] == 0] = i

def factor(n):
    if n <= A + 2:
        out = Counter()
        while n > 1:
            p = int(spf[n]); out[p] += 1; n //= p
        return out
    return Counter(factorint(n))

@lru_cache(None)
def e_prime(p):
    v = Counter(dict(e_int(p - 1))); v[p] += 1
    return tuple(sorted(v.items()))

@lru_cache(None)
def e_int(n):
    v = Counter()
    for p, k in factor(n).items():
        for q, m in e_prime(p):
            v[q] += k * m
    return tuple(sorted(v.items()))

def e_vec(r):
    v = Counter(dict(e_int(r.numerator)))
    v.subtract(Counter(dict(e_int(r.denominator))))
    return {q: m for q, m in v.items() if m}

def f_vec(v): return sum(m * (q - 1) for q, m in v.items())

# candidate table: a + 1 composite, c(a) with a negative entry
cand_c, cand_d = {}, {}
index = defaultdict(list)          # prime q -> [(d, a)] with c(a)_q < 0
for a in range(1, A + 1):
    if spf[a + 1] == a + 1: continue
    c = Counter(dict(e_int(a + 1))); c.subtract(Counter(dict(e_int(a))))
    c = {q: m for q, m in c.items() if m}
    if all(m > 0 for m in c.values()): continue
    d = a - f_vec(dict(e_int(a + 1))) + f_vec(dict(e_int(a)))
    cand_c[a], cand_d[a] = c, d
    for q, m in c.items():
        if m < 0: index[q].append((d, a))
for q in index: index[q].sort()

def seeds(v):
    return sorted(q - 1 for q, m in v.items() for _ in range(m))

def defect_min_sum(r, cap0=8, capmax=10**7):
    """returns (least sum, all optimal lists) or None if no solution within a <= A and capmax"""
    r = F(r)
    v0 = e_vec(r)
    base = f_vec(v0)
    if all(m >= 0 for m in v0.values()):
        return base, [seeds(v0)]
    cap = cap0
    while cap <= capmax:
        best = [cap + 1]; sols = []
        def dfs(v, spent, D):
            neg = [q for q, m in v.items() if m < 0]
            if not neg:
                if spent < best[0]: best[0] = spent; sols.clear()
                if spent == best[0]: sols.append((tuple(sorted(D)), dict(v)))
                return
            q = max(neg)
            for d, a in index.get(q, ()):
                if spent + d > best[0]: break
                w = dict(v)
                for p, m in cand_c[a].items():
                    w[p] = w.get(p, 0) - m
                    if w[p] == 0: del w[p]
                D.append(a)
                dfs(w, spent + d, D)
                D.pop()
        dfs(v0, 0, [])
        if sols:
            lists = sorted({tuple(sorted(list(D) + seeds(w))) for D, w in sols}, key=lambda t: (len(t), t))
            return base + best[0], [list(t) for t in lists]
        cap *= 4
    return None
