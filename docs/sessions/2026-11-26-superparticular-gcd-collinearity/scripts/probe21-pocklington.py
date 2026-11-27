#!/usr/bin/env python3
"""Probe 21 (README section 50): Lucas / Pocklington against the lattice.
For 2 <= N <= NMAX: gamma(N) = gcd over primes p | N of (p - 1)   (what a Pocklington certificate can certify),
beta(N) = gcd(N - 1, phi*(N)), phi*(N) = prod (p - 1)^v_p(N)        (level one, pooled over the prime factors),
g(N) = (N - 1) meet N, and ell(N) = the largest divisor F of N - 1 with F below N in the lattice (all levels, pooled).
Usage: probe21-pocklington.py [NMAX] [--dry]"""
import sys, math
from collections import Counter

args = [a for a in sys.argv[1:] if a.isdigit()]
NMAX = int(args[0]) if args else 10**6
DRY = "--dry" in sys.argv
out = []
def P(*a):
    out.append(" ".join(str(x) for x in a))

spf = list(range(NMAX + 1))
for p in range(2, int(NMAX**0.5) + 1):
    if spf[p] == p:
        for q in range(p * p, NMAX + 1, p):
            if spf[q] == q: spf[q] = p

def fac(n):
    f = {}
    while n > 1:
        s = spf[n]; f[s] = f.get(s, 0) + 1; n //= s
    return f

EP = {}                                   # coordinates of primes: e(p) = delta_p + e(p - 1)
def e_int(f):
    c = Counter()
    for p, a in f.items():
        for q, m in EP[p].items(): c[q] += a * m
    return c
for p in range(2, NMAX + 1):
    if spf[p] == p:
        c = e_int(fac(p - 1)); c[p] += 1; EP[p] = dict(c)

def value(c):                             # product of (q/(q-1))^c_q, an integer for the vectors used here
    num = den = 1
    for q, m in c.items():
        num *= q**m; den *= (q - 1)**m
    assert num % den == 0
    return num // den

def leq(a, b):
    return all(b.get(q, 0) >= m for q, m in a.items())

def ell(fm, eN):
    """largest divisor F of N - 1 with e_q(N) >= e_q(F) for all primes q | F (domination lemma)"""
    qs = sorted(fm)                        # increasing; e_q(F) = v_q(F) + sum over larger r | F of v_r(F) e_q(r)
    best = 1
    def rec(i, F, need):                   # choose exponents from the largest prime down; need[q] = e_q of the part chosen so far
        nonlocal best
        if i < 0:
            if F > best: best = F
            return
        q = qs[i]
        base = need.get(q, 0)
        for a in range(fm[q] + 1):
            if a > 0 and base + a > eN.get(q, 0): break
            if a == 0:
                rec(i - 1, F, need)
            else:
                nd = dict(need)
                for r, m in EP[q].items():
                    if r != q: nd[r] = nd.get(r, 0) + a * m
                # coordinates of primes not dividing F need no check (lemma), but those of smaller primes dividing F do
                rec(i - 1, F * q**a, nd)
    rec(len(qs) - 1, 1, {})
    return best

viol = Counter(); first = []; decades = {}
depth = Counter(); maxratio = (0, 0, 0); gap3 = []
nodes = []; distinct = []
for N in range(3, NMAX + 1):
    fN = fac(N); fm = fac(N - 1)
    eN = e_int(fN); em = e_int(fm)
    gam = 0; phis = 1
    for p, a in fN.items():
        gam = math.gcd(gam, p - 1); phis *= (p - 1)**a
    beta = math.gcd(N - 1, phis)
    gvec = {q: min(m, eN.get(q, 0)) for q, m in em.items() if eN.get(q, 0) > 0}
    g = value(gvec)
    prime = (spf[N] == N)
    Om = sum(fN.values())
    eg = e_int(fac(gam)); eb = e_int(fac(beta))
    if (N - 1) % gam: viol["gamma does not divide N-1"] += 1
    if beta % gam: viol["gamma does not divide beta"] += 1
    if not (leq(eb, eN) and leq(eb, em)): viol["beta not below g"] += 1
    if not all(eN.get(q, 0) >= Om * m for q, m in eg.items()): viol["e(N) < Omega e(gamma)"] += 1
    if prime != (gam == N - 1): viol["prime <=> gamma = N-1"] += 1
    if prime != (g == N - 1): viol["prime <=> g = N-1"] += 1
    if not prime and gam * gam >= N: viol["gamma >= sqrt N, N composite"] += 1
    if prime:
        if N > NMAX // 2:
            nodes.append(sum(eN.values()) / math.log(N)); distinct.append(len(eN) / math.log(N))
        continue
    L = ell(fm, eN)
    if L % beta: viol["beta does not divide ell"] += 1
    if not leq(e_int(fac(L)), eN): viol["ell not below N"] += 1
    d = len(str(N - 1)) if N > 9 else 1
    dec = decades.setdefault(d, Counter())
    dec["composite"] += 1
    if L * L > N:
        dec["ell > sqrt"] += 1
        if len(first) < 25: first.append((N, L, beta, gam, g))
    if beta * beta > N: dec["beta > sqrt"] += 1
    if L > beta: dec["ell > beta"] += 1
    r = math.log(L) / math.log(N)
    if r > maxratio[0]: maxratio = (r, N, L)
    if g == N - 3: gap3.append(N)

P("NMAX", NMAX)
P("violations of the proved statements (H103):", dict(viol) if viol else "none")
if not DRY:
    P("decade of N | composites | share ell > sqrt N | share beta > sqrt N | share ell > beta")
    for d in sorted(decades):
        c = decades[d]; n = c["composite"]
        P(" 10^%d" % d, n, "%.4f" % (c["ell > sqrt"] / n), "%.4f" % (c["beta > sqrt"] / n), "%.4f" % (c["ell > beta"] / n))
    P("first composite N with ell > sqrt N, as (N, ell, beta, gamma, g):", first)
    P("largest log ell / log N over composites: %.4f at N = %d, ell = %d" % maxratio)
    P("composite N with g = N - 3 (first 15):", gap3[:15], "count", len(gap3))
    P("primes in (NMAX/2, NMAX]: mean nodes/log p = %.4f, mean distinct primes/log p = %.4f"
      % (sum(nodes) / len(nodes), sum(distinct) / len(distinct)))
print("\n".join(out))
