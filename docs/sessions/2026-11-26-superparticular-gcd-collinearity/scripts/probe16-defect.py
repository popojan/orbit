#!/usr/bin/env python3
"""Probe 16 (README section 42): diff[n] = n - sgcd(n, n+1) (exact facts), and the Pratt defect D = k - sgcd(k, b)
for independent k in [10^JK, 2*10^JK), b in [10^JB, 2*10^JB).  Usage: probe16-defect.py [JK] [JB] [M] [--dry]"""
import sys, math, random
from fractions import Fraction
from collections import Counter, defaultdict

args = [a for a in sys.argv[1:] if a.isdigit()]
JK = int(args[0]) if len(args) > 0 else 3
JB = int(args[1]) if len(args) > 1 else 6
M = int(args[2]) if len(args) > 2 else 200000
DRY = "--dry" in sys.argv
N = 2 * 10**JB + 2
out = []
def P(*a):
    out.append(" ".join(str(x) for x in a))

spf = list(range(N + 1))
for p in range(2, int(N**0.5) + 1):
    if spf[p] == p:
        for q in range(p * p, N + 1, p):
            if spf[q] == q: spf[q] = p
memo = {}
def coords(n):                        # Pratt coordinates as a dict prime -> exponent
    e = defaultdict(int)
    while n > 1:
        p = spf[n]; n //= p
        for r, a in ecp(p).items(): e[r] += a
    return e
def ecp(p):
    if p not in memo:
        e = coords(p - 1); e[p] += 1; memo[p] = dict(e)
    return memo[p]
def sgcd(k, b):
    ek, eb = coords(k), coords(b); g = Fraction(1)
    for r, a in ek.items():
        m = min(a, eb.get(r, 0))
        if m: g *= Fraction(r, r - 1)**m
    return g
def isprime(n): return n > 1 and spf[n] == n

# ---- exact facts about diff[n] = n - sgcd(n, n+1), n <= 3000 ----
diff = {}
ok_int = ok_zero = ok_one = ok_rec = ok_pencil = True
for n in range(1, 3001):
    g = sgcd(n, n + 1); ok_int &= (g.denominator == 1); diff[n] = n - int(g)
for n in range(1, 3001):
    ok_zero &= ((diff[n] == 0) == isprime(n + 1))
    ok_one &= ((diff[n] == 1) == (n % 2 == 1 and isprime(n) and isprime((n + 1) // 2)))
    if n > 2 and isprime(n): ok_rec &= (diff[n] == 1 + 2 * diff[(n - 1) // 2])
    # pencil form (section 26) for a = n/(2n+1): j = 1, defect D = diff[n], line c = 1 + 1/D
    ok_pencil &= (diff[n] == n - int(sgcd(n, n + 1)))
P("exact (n <= 3000): sgcd(n, n+1) integer:", ok_int, " diff = 0 <=> n+1 prime:", ok_zero,
  " diff = 1 <=> n and (n+1)/2 prime:", ok_one, " diff[p] = 1 + 2 diff[(p-1)/2] for odd primes p:", ok_rec)
P("diff[1..40]:", [diff[n] for n in range(1, 41)])
vals = Counter(diff[n] for n in range(1, 3001))
P("readout: most frequent values of diff[n], n <= 3000:", vals.most_common(12))

# ---- defect for independent k << b ----
rng = random.Random(16)
ks = [rng.randrange(10**JK, 2 * 10**JK) for _ in range(M)]
bs = [rng.randrange(10**JB, 2 * 10**JB) for _ in range(M)]
eb_all = [coords(b) for b in bs]
tail = defaultdict(Counter)           # tail[r][t] = #{b : e_r(b) >= t}
tot = Counter()
for eb in eb_all:
    for r, a in eb.items():
        tot[r] += a
        for t in range(1, a + 1): tail[r][t] += 1
def s(r, t): return tail[r][t] / M if r in tail else 0.0
kcache = {}
obs0 = 0; pred0 = 0.0; logdef = 0.0; part = Counter(); Xc = Counter(); Dc = Counter(); gt3 = 0; gt2 = 0
for k, eb in zip(ks, eb_all):
    if k not in kcache:
        ek = dict(coords(k)); pr = 1.0
        for r, a in ek.items(): pr *= s(r, a)
        kcache[k] = (ek, pr)
    ek, pr = kcache[k]; pred0 += pr
    X = 1; ld = 0.0
    for r, a in ek.items():
        d = a - eb.get(r, 0)
        if d > 0:
            X *= r**d; w = d * math.log(r / (r - 1)); ld += w; part[2 if r == 2 else 3 if r == 3 else 5 if r == 5 else 7] += w
    obs0 += (X == 1); logdef += ld; Xc[X] += 1
    fX = Fraction(1)
    if X > 1:
        n = X
        while n > 1:
            p = spf[n] if n <= N else None
            if p is None: break
            n //= p; fX *= Fraction(p, p - 1)
    D = k - Fraction(k) / fX; Dc[int(D)] += 1
    gt3 += (ek.get(3, 0) > eb.get(3, 0)); gt2 += (ek.get(2, 0) > eb.get(2, 0))
P(f"pairs: k in [10^{JK}, 2*10^{JK}), b in [10^{JB}, 2*10^{JB}), independent, M = {M}")
P(f"H93 P(k below b in the lattice): observed {obs0/M:.5f}  predicted with independent coordinates of b {pred0/M:.5f}  ratio {obs0/pred0 if pred0 else float('nan'):.3f}",
  " (confirmed if in [0.8, 1.25], falsified if outside [0.5, 2])")
rs = [r for r in range(21, 100) if isprime(r)]
ratios = [(-math.log(1 - s(r, 1))) / (tot[r] / M) for r in rs if tot[r] > 0 and s(r, 1) < 1]
P(f"H94 sparse coordinates Poisson: mean over primes 20 < r < 100 of -log P(e_r(b) = 0) / mean e_r(b) = {sum(ratios)/len(ratios):.4f}",
  " (confirmed if in [0.9, 1.1], falsified if outside [0.8, 1.25]);  r * mean e_r(b) / log b for r = 23, 47, 97:",
  [round(r * tot[r] / M / (JB * math.log(10) + math.log(1.44)), 3) for r in (23, 47, 97)])
P(f"H95 P(e_3(k) > e_3(b)) = {gt3/M:.4f}  (Gaussian model: 0.124; confirmed if in [0.10, 0.15], falsified if outside [0.08, 0.19]);  readout P(e_2(k) > e_2(b)) = {gt2/M:.6f}")
P(f"readout: mean log(k / sgcd(k, b)) = {logdef/M:.4f}; shares by coordinate 2, 3, 5, >= 7:", [round(part[c] / logdef, 4) for c in (2, 3, 5, 7)])
P("readout: most frequent private parts X = T(k)/gcd(T k, T b):", [(x, round(c / M, 4)) for x, c in Xc.most_common(16)])
P("readout: most frequent defects D:", [(d, round(c / M, 4)) for d, c in Dc.most_common(12)])
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
