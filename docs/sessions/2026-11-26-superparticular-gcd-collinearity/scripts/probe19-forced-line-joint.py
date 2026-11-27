#!/usr/bin/env python3
"""Probe 19 (README section 45): as probe 18, plus model C: model B with the joint tail of (e_2, e_3) when 6 | k.
Probe 18 (README section 44): the forced line Phi(N) against two product models.
Model A (probe 17): product over all coordinates of k.  Model B: product over the prime divisors of k only
(domination lemma: k below b  <=>  e_q(b) >= e_q(k) for every prime q | k).  The lemma is checked on every pair.
Usage: probe19-forced-line-joint.py [NMAX] [--dry]"""
import sys, math
import numpy as np

args = [a for a in sys.argv[1:] if a.isdigit()]
NMAX = int(args[0]) if args else 16000
DRY = "--dry" in sys.argv
NS = []
n = NMAX
while n >= 60:
    NS.append(n); n //= 2
NS = NS[::-1]
out = []
def P(*a):
    out.append(" ".join(str(x) for x in a))

spf = list(range(NMAX + 1))
for p in range(2, int(NMAX**0.5) + 1):
    if spf[p] == p:
        for q in range(p * p, NMAX + 1, p):
            if spf[q] == q: spf[q] = p
primes = [p for p in range(2, NMAX // 2 + 1) if spf[p] == p]; K = len(primes); pos = {p: i for i, p in enumerate(primes)}
E = np.zeros((NMAX + 1, K), dtype=np.int8)
for n in range(2, NMAX + 1):
    s = spf[n]
    if s == n:
        E[n] = E[n - 1]
        if n in pos: E[n, pos[n]] += 1
    else:
        E[n] = E[n // s] + E[s]
BIN = np.array([0] + [b.bit_length() - 1 for b in range(1, NMAX + 1)])
NB = int(BIN.max()) + 1; TM = int(E.max()) + 2
parr = np.array(primes)
tail = np.zeros((NB, K, TM)); tailc = np.zeros((NB, K, TM))      # P(e_r(b) >= t | bin), and the same given r does not divide b
for i in range(NB):
    lo, hi = 1 << i, min(1 << (i + 1), NMAX + 1)
    if lo > NMAX: continue
    rows = E[lo:hi]; bsb = np.arange(lo, hi)
    for t in range(TM):
        tail[i, :, t] = (rows >= t).mean(axis=0)
    for c in range(K):
        m = (bsb % primes[c] != 0)
        if m.any():
            col = rows[m, c]
            for t in range(TM): tailc[i, c, t] = (col >= t).mean()

# joint tail of (e_2, e_3) among b coprime to 6, per binary size
J = np.zeros((NB, TM, TM))
for i in range(NB):
    lo, hi = 1 << i, min(1 << (i + 1), NMAX + 1)
    if lo > NMAX: continue
    bsb = np.arange(lo, hi); m = (bsb % 2 != 0) & (bsb % 3 != 0)
    if not m.any(): continue
    a2 = E[lo:hi][m, 0]; a3 = E[lo:hi][m, 1]
    for s2 in range(TM):
        g2 = a2 >= s2
        if not g2.any(): break
        for t3 in range(TM):
            J[i, s2, t3] = (g2 & (a3 >= t3)).mean()

def pfs(n):
    r = []
    while n > 1:
        r.append(spf[n]); n //= spf[n]
    return r

def run(N, detail=False):
    obs = 0; pred = 0.0; predB = 0.0; predC = 0.0; parts = {}; lemma = True
    for k in range(1, (N - 1) // 2 + 1):
        bs = np.arange(k + 1, N - k + 1)
        cop = np.gcd(bs, k) == 1
        cols = np.nonzero(E[k])[0]
        if len(cols):
            dom = np.all(E[k + 1:N - k + 1][:, cols] >= E[k, cols], axis=1)
            pik = np.ones(NB)
            for c in cols:
                tb = tailc if k % primes[c] == 0 else tail
                pik *= tb[:, c, int(E[k, c])]
        else:
            dom = np.ones(len(bs), dtype=bool); pik = np.ones(NB)
        pd = [pos[q] for q in set(pfs(k))]
        pikB = np.ones(NB)
        if pd:
            domB = np.all(E[k + 1:N - k + 1][:, pd] >= E[k, pd], axis=1)
            for c in pd: pikB *= tailc[:, c, int(E[k, c])]
        else:
            domB = np.ones(len(bs), dtype=bool)
        lemma &= bool(np.array_equal(dom, domB))
        cnt = np.bincount(BIN[bs][cop], minlength=NB)
        if k % 6 == 0:
            pikC = J[:, int(E[k, 0]), int(E[k, 1])].copy()
            for c in pd:
                if c > 1: pikC *= tailc[:, c, int(E[k, c])]
        else:
            pikC = pikB
        o = int((dom & cop).sum()); pr = float((cnt * pik).sum()); prB = float((cnt * pikB).sum()); prC = float((cnt * pikC).sum())
        obs += o; pred += pr; predB += prB; predC += prC
        if detail:
            m = k
            while m % 2 == 0: m //= 2
            m3 = m
            while m3 % 3 == 0: m3 //= 3
            key = "k=1" if k == 1 else "k=2^a" if m == 1 else "k=2^a3^b" if m3 == 1 else "k prime" if spf[k] == k else "other k<=100" if k <= 100 else "other k>100"
            if key.startswith("other"): key += (", 6 | k" if k % 6 == 0 else ", 2 | k" if k % 2 == 0 else ", odd")
            a = parts.setdefault(key, [0, 0.0, 0.0, 0.0]); a[0] += o; a[1] += pr; a[2] += prB; a[3] += prC
    return obs, pred, parts, predB, lemma, predC

res = {}
for N in NS:
    res[N] = run(N, detail=(N == NS[-1]))
    o, pr, _, prB, lem, prC = res[N]
    P(f"N = {N}: Phi observed {o}  observed/A {o/pr:.4f}  observed/B {o/prB:.4f}  observed/C {o/prC:.4f}")
five = NS[-5:]
rB = [res[N][0] / res[N][3] for N in five]; rC = [res[N][0] / res[N][5] for N in five]
P("H100 model C ratios at the five largest N:", [round(x, 4) for x in rC], " model B:", [round(x, 4) for x in rB],
  " (confirmed if all C ratios in [0.98, 1.035] and closer to 1 than B at all five; falsified if any outside [0.96, 1.06] or closer at fewer than four)")
o, pr, parts, prB, _, prC = res[NS[-1]]
P(f"readout N = {NS[-1]}: by kind of k (share of Phi, observed/B, observed/C):",
  [(key, round(v[0] / o, 4), round(v[0] / v[2], 3), round(v[0] / v[3], 3)) for key, v in sorted(parts.items(), key=lambda kv: -kv[1][0])])
a, b = NS[-3], NS[-1]
P(f"readout local exponent between N = {a} and {b}: observed {math.log(res[b][0]/res[a][0])/math.log(b/a):.4f}  model C {math.log(res[b][5]/res[a][5])/math.log(b/a):.4f}")
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
