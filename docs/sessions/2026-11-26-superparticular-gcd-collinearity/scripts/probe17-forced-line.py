#!/usr/bin/env python3
"""Probe 17 (README section 43): the forced line m = a of the meet chart, Phi(N) = #{1 <= k < b, gcd(k, b) = 1,
k + b <= N, k below b in the lattice}, against the product of one-coordinate domination probabilities.
Usage: probe17-forced-line.py [NMAX] [--dry]   (N runs over 250, 500, ... doubling up to NMAX)"""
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

def run(N, detail=False):
    obs = 0; pred = 0.0; parts = {}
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
        o = int((dom & cop).sum()); pr = float((np.bincount(BIN[bs][cop], minlength=NB) * pik).sum())
        obs += o; pred += pr
        if detail:
            m = k
            while m % 2 == 0: m //= 2
            m3 = m
            while m3 % 3 == 0: m3 //= 3
            key = "k=1" if k == 1 else "k=2^a" if m == 1 else "k=2^a3^b" if m3 == 1 else "k prime" if spf[k] == k else "other k<=100" if k <= 100 else "other k>100"
            a = parts.setdefault(key, [0, 0.0]); a[0] += o; a[1] += pr
    return obs, pred, parts

res = {}
for N in NS:
    res[N] = run(N, detail=(N == NS[-1]))
    o, pr, _ = res[N]
    P(f"N = {N}: Phi observed {o}  predicted {pr:.1f}  observed/predicted {o/pr:.4f}")
anchor = {250: 1736, 500: 4658, 1000: 12404, 2000: 32459, 4000: 84055}
P("sanity (probe 5 counts minus the vertex):", all(res[N][0] == v for N, v in anchor.items() if N in res))
if len(NS) >= 3:
    a, b = NS[-3], NS[-1]
    eo = math.log(res[b][0] / res[a][0]) / math.log(b / a); ep = math.log(res[b][1] / res[a][1]) / math.log(b / a)
    P(f"H97 local exponent between N = {a} and {b}: observed {eo:.4f}  predicted {ep:.4f}  difference {eo-ep:+.4f}  (confirmed if |diff| <= 0.05, falsified if >= 0.12)")
    P("readout local exponents (observed, predicted) per doubling:", [(NS[i + 1], round(math.log2(res[NS[i + 1]][0] / res[NS[i]][0]), 3), round(math.log2(res[NS[i + 1]][1] / res[NS[i]][1]), 3)) for i in range(len(NS) - 1)])
P("H96 observed/predicted at the five largest N:", [round(res[N][0] / res[N][1], 4) for N in NS[-5:]], " (confirmed if all in [0.8, 1.35], falsified if any outside [0.6, 1.7])")
o, pr, parts = res[NS[-1]]
P(f"readout N = {NS[-1]}: shares of Phi by kind of k (observed count, share, observed/predicted):",
  [(key, v[0], round(v[0] / o, 4), round(v[0] / v[1], 3) if v[1] else None) for key, v in sorted(parts.items(), key=lambda kv: -kv[1][0])])
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
