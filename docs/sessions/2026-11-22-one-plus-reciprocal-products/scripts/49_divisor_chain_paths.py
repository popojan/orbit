"""E1-E3: least sum as the shortest path Nt -> Mt with steps c -> c + c/a (a | c), cost a."""
import heapq, importlib.util as u, sys
from fractions import Fraction as F
from math import gcd
from sympy import divisors
spec = u.spec_from_file_location("il", "40_ilp_min_sum.py"); IL = u.module_from_spec(spec); spec.loader.exec_module(IL)

def shortest_chain(N, M, t, cap):
    """Dijkstra from N*t to M*t; edge c -> c + g for g | c, cost c/g; returns (cost, list) or None"""
    s, goal = N * t, M * t
    dist = {s: 0}; prev = {}
    heap = [(0, s)]
    while heap:
        d, c = heapq.heappop(heap)
        if c == goal:
            lst, x = [], c
            while x != s: a, x = prev[x]; lst.append(a)
            return d, sorted(lst)
        if d > dist[c] or d > cap: continue
        for g in divisors(c):
            nc = c + g
            if nc > goal: break
            a = c // g; nd = d + a
            if nd <= cap and nd < dist.get(nc, 10**18):
                dist[nc] = nd; prev[nc] = (a, c); heapq.heappush(heap, (nd, nc))
    return None

def chain_min(r, tmax=12):
    N, M = r.denominator, r.numerator
    best = None
    for t in range(1, tmax + 1):
        res = shortest_chain(N, M, t, best[0] if best else 10**18)
        if res and (best is None or res[0] < best[0]): best = (res[0], res[1], t)
    return best

if __name__ == "__main__":
    rs = sorted({F(m, n) for n in range(1, 25) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
    rs += [F(2 * k + 1, k + 1) for k in range(1, 41)] + [F(1) + F(a, b) for b in range(1, 31) for a in range(1, b + 1) if gcd(a, b) == 1]
    rs = [r for r in dict.fromkeys(rs) if r.denominator > 1]
    stuck = set()
    for r in rs:     # the 66 of §34: negative 2-coordinate left after odd peeling
        e = IL.ds.e_vec(r)
        while True:
            negs = [q for q, m in e.items() if m < 0 and q % 2 == 1]
            if not negs: break
            p = max(negs)
            for q, m in IL.ds.e_vec(F(p, p + 1)).items():
                e[q] = e.get(q, 0) + m
                if e[q] == 0: del e[q]
        if e.get(2, 0) < 0: stuck.add(r)
    ok, ok1, tneed, miss = 0, 0, {}, []
    for r in rs:
        s_opt = IL.ilp_min_sum(r, 60)[0]
        c = chain_min(r)
        if c and c[0] == s_opt:
            ok += 1; tneed[c[2]] = tneed.get(c[2], 0) + 1
            if c[2] == 1: ok1 += 1
        else: miss.append((str(r), s_opt, c))
    st = [r for r in rs if r in stuck]
    st_ok = sum(1 for r in st if (lambda c: c and c[0] == IL.ilp_min_sum(r, 60)[0])(chain_min(r)))
    print(f"rationals {len(rs)}; stuck at 2 under peeling: {len(st)}, chain optimum (t <= 12) for {st_ok}")
    print(f"E2 all: chain optimum for {ok}/{len(rs)}; E3 t = 1 suffices for {ok1}; least t needed: {dict(sorted(tneed.items()))}")
    print("misses:", miss[:6])
    print("128/117:", chain_min(F(128, 117)))
