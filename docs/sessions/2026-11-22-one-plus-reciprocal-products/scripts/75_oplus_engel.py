# Brute force: r = prod (1+1/d_k), d_1 | d_2 | ..., strictly increasing, all d_k <= X.
from fractions import Fraction
from collections import defaultdict
def primefactors(n):
    f, p = [], 2
    while p*p <= n:
        if n % p == 0:
            f.append(p)
            while n % p == 0: n //= p
        p += 1
    return f + ([n] if n > 1 else [])
def multiplicity(q, n):
    k = 0
    while n % q == 0: n //= q; k += 1
    return k
import sys
X = int(sys.argv[1]); NMAX = int(sys.argv[2])
reps = defaultdict(list); nchains = 0; lemma_bad = 0
def walk(chain, r):
    global nchains, lemma_bad
    nchains += 1
    d1 = chain[0] if chain[0] > 1 else (chain[1] if len(chain) > 1 else None)
    K = len(chain) - (chain[0] == 1)
    if d1:
        for q in primefactors(d1):
            if q == 2 and chain[0] == 1: continue   # d_1 = 1 contributes a factor 2
            if multiplicity(q, r.denominator) < K: lemma_bad += 1
    if r.denominator <= NMAX and r <= 2: reps[r].append(tuple(chain))
    d = chain[-1]
    for m in range(2*d, X+1, d):
        walk(chain + [m], r * Fraction(m+1, m))
for d in range(1, X+1):
    walk([d], Fraction(d+1, d))
print("chains:", nchains, "lemma violations:", lemma_bad)
tot = [Fraction(m, n) for n in range(1, NMAX+1) for m in range(n+1, 2*n+1) if Fraction(m, n).denominator == n]
hit = [q for q in tot if q in reps]
print(f"rationals in (1,2], den<={NMAX}: {len(tot)}, representable (d<={X}): {len(hit)}")
print("non-superparticular hits:", [(str(q), reps[q]) for q in hit if q.numerator != q.denominator + 1][:15])
print("multiple reps:", [(str(q), reps[q]) for q in hit if len(reps[q]) > 1][:10])
