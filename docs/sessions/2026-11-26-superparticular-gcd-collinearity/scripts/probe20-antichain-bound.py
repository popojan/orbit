#!/usr/bin/env python3
"""Probe 20 (README section 47): the antichain lower bound for the forced line.
L(b) = #{k <= b : k below b}; antichain bound A(b) = #{squarefree products of pairwise incomparable tree primes
of b that are <= b}.  Checks the two proved claims and measures how much of L the bound captures.
Usage: probe20-antichain-bound.py [NMAX] [--dry]"""
import sys, math, random
from collections import defaultdict
args = [a for a in sys.argv[1:] if a.isdigit()]
NMAX = int(args[0]) if args else 20000
DRY = "--dry" in sys.argv
out = []
def P(*a): out.append(" ".join(str(x) for x in a))

spf = list(range(NMAX + 1))
for p in range(2, int(NMAX**0.5) + 1):
    if spf[p] == p:
        for q in range(p * p, NMAX + 1, p):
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
E = [None, {}] + [dict(coords(n)) for n in range(2, NMAX + 1)]
def below(k, b):                                  # domination lemma: test the prime divisors of k only
    m = k
    while m > 1:
        q = spf[m]
        while m % q == 0: m //= q
        if E[b].get(q, 0) < E[k].get(q, 0): return False
    return True
def inc(q, r):                                    # q <= r in the lattice
    return E[r].get(q, 0) >= 1 if q != r else True
def antichain_count(b, cap):
    prs = sorted(E[b])                            # tree primes of b
    tot = 0; stack = [(1, 0, [])]
    while stack:
        prod, i, chosen = stack.pop()
        if prod > 1: tot += 1
        if tot > cap: return tot
        for j in range(i, len(prs)):
            q = prs[j]; np_ = prod * q
            if np_ > b: continue
            if any(inc(q, c) or inc(c, q) for c in chosen): continue
            stack.append((np_, j + 1, chosen + [q]))
    return tot
# claim 1: a squarefree product of pairwise incomparable tree primes of b, of size <= b, is below b
ok1 = True; ok2 = True; rng = random.Random(20)
lo1 = min(2001, NMAX)
for b in list(range(2, lo1)) + ([rng.randrange(lo1, NMAX) for _ in range(300)] if NMAX > lo1 else []):
    prs = sorted(E[b])
    for _ in range(40):
        sel = [q for q in prs if rng.random() < 0.5]
        if not sel: continue
        if any(q != r and (inc(q, r) or inc(r, q)) for q in sel for r in sel): continue
        pr = 1
        for q in sel: pr *= q
        if pr <= b: ok1 &= below(pr, b)
    ok2 &= (E[b].get(2, 0) >= len(prs) - 1)       # claim 2: F(b) >= (number of distinct tree primes) - 1
P("claim 1 (squarefree products of incomparable tree primes, <= b, are below b):", ok1)
P("claim 2 (F(b) >= number of distinct tree primes of b, minus one for b = 2^a):", ok2)
for J in range(1, 5):
    lo, hi = 10**J, min(2 * 10**J, NMAX)
    if hi - lo < 10: continue
    bs = [rng.randrange(lo, hi) for _ in range(min(300, hi - lo))]
    Ls = [sum(1 for k in range(1, b + 1) if below(k, b)) for b in bs]
    As = [antichain_count(b, 10**6) for b in bs]
    nd = [len(E[b]) for b in bs]
    P(f"b in [10^{J}, 2*10^{J}): mean L(b) = {sum(Ls)/len(Ls):.2f}  mean antichain count = {sum(As)/len(As):.2f}  mean ratio A/L = {sum(a/l for a, l in zip(As, Ls))/len(bs):.3f}"
      f"  mean number of distinct tree primes = {sum(nd)/len(nd):.2f}  mean log L / (log b/log log b) = {sum(math.log(l)/(math.log(b)/math.log(math.log(b))) for b, l in zip(bs, Ls))/len(bs):.3f}")
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
