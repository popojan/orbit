#!/usr/bin/env python3
"""Lines of slope one in the plot of diff[n] = n - sgcd(n, n+1): level sets of the meet (README section 45)."""
import math
from fractions import Fraction
from collections import defaultdict
N = 20001
spf = list(range(N + 1))
for p in range(2, int(N**0.5) + 1):
    if spf[p] == p:
        for q in range(p * p, N + 1, p):
            if spf[q] == q: spf[q] = p
memo = {}
def coords(n):
    e = defaultdict(int)
    while n > 1:
        p = spf[n]; n //= p
        for r, a in ecp(p).items(): e[r] += a
    return e
def ecp(p):
    if p not in memo:
        e = coords(p - 1); e[p] += 1; memo[p] = dict(e)
    return memo[p]
E = [None, {}] + [dict(coords(n)) for n in range(2, N + 1)]
def meet(a, b):
    g = Fraction(1)
    for r, x in E[a].items():
        m = min(x, E[b].get(r, 0))
        if m: g *= Fraction(r, r - 1)**m
    assert g.denominator == 1
    return int(g)
lines = defaultdict(list)
for n in range(1, N):
    lines[meet(n, n + 1)].append(n)
L3 = math.log(3) / math.log(2)
print("n <= 20000: number of distinct values c of the meet (lines diff = n - c):", len(lines))
print("every n on the line c satisfies c <= n <= c^(log 3/log 2):", all(c <= n and n**1 <= c**L3 + 1e-9 for c, ns in lines.items() for n in ns))
print("line c starts on the axis (n = c, diff = 0) iff c + 1 is prime:", all(((c in ns) == (spf[c + 1] == c + 1 and c + 1 > 1)) for c, ns in lines.items()))
# points of the line c: n/c and (n+1)/c are elements of the monoid with coprime addresses at distance 1/c
def addr(a, c):                   # T(a/c) as (numerator, denominator) exponent dicts
    num, den = {}, {}
    for r in set(E[a]) | set(E[c]):
        d = E[a].get(r, 0) - E[c].get(r, 0)
        if d > 0: num[r] = d
        elif d < 0: den[r] = -d
    return num, den
ok = True
for c, ns in lines.items():
    for n in ns:
        (xn, xd), (yn, yd) = addr(n, c), addr(n + 1, c)
        ok &= (not xd and not yd and not (set(xn) & set(yn)))
print("on every line: n/c, (n+1)/c lie in the monoid and their addresses are coprime:", ok)
top = sorted(lines.items(), key=lambda kv: -len(kv[1]))[:14]
print("longest lines (c, number of n, first n, last n, last n as a power of c):", [(c, len(ns), ns[0], ns[-1], round(math.log(ns[-1]) / math.log(c), 3)) for c, ns in top])
def kind(c):
    m = c
    while m % 2 == 0: m //= 2
    if m == 1: return "2^a"
    while m % 3 == 0: m //= 3
    return "2^a 3^b" if m == 1 else "other"
tot = defaultdict(int)
for c, ns in lines.items(): tot[kind(c)] += len(ns)
print("share of the n <= 20000 by kind of the meet c:", {k: round(v / (N - 1), 4) for k, v in tot.items()})
half = [n for n in range(10000, N)]
print("share for 10000 <= n <= 20000:", {k: round(sum(1 for n in half if kind(meet(n, n + 1)) == k) / len(half), 4) for k in ("2^a", "2^a 3^b", "other")})
print("smallest integers that are never the meet of consecutive integers up to 20000:", [c for c in range(1, 60) if c not in lines])
print("lines with one point only:", sum(1 for ns in lines.values() if len(ns) == 1), " mean points per line:", round((N - 1) / len(lines), 2))
