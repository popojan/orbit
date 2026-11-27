#!/usr/bin/env python3
"""Probe 14 (README section 39): the coordinates e_2, e_3, e_5, e_7 on integers and on (n, n+1); the meet of
consecutive integers against independent marginals.  Usage: probe14-coordinates.py [JMAX] [JB] [--dry]
Part A sieves e_2, e_3, e_5, e_7 to 2*10^JMAX + 2; part B all coordinates e_r, r <= 1000, to 2*10^JB + 2."""
import sys, math
import numpy as np

args = [a for a in sys.argv[1:] if a.isdigit()]
JMAX = int(args[0]) if len(args) > 0 else 7
JB = int(args[1]) if len(args) > 1 else 6
DRY = "--dry" in sys.argv
out = []
def P(*a):
    out.append(" ".join(str(x) for x in a))

def spf_table(N):
    spf = np.zeros(N + 1, dtype=np.int32)
    for p in range(2, int(N**0.5) + 1):
        if spf[p] == 0:
            seg = spf[p * p::p]; seg[seg == 0] = p
    return spf

def resid(idx, y):
    x = np.log(idx.astype(np.float64)); A = np.vstack([x, np.ones_like(x)]).T
    coef, *_ = np.linalg.lstsq(A, y.astype(np.float64), rcond=None)
    return y - A @ coef, coef

# ---------- part A ----------
N = 2 * 10**JMAX + 2
spf = spf_table(N); sl = spf.tolist()
RS = (2, 3, 5, 7)
e2 = [0] * (N + 1); e3 = [0] * (N + 1); e5 = [0] * (N + 1); e7 = [0] * (N + 1)
for n in range(2, N + 1):
    s = sl[n]
    if s == 0:
        e2[n] = e2[n - 1] + (n == 2); e3[n] = e3[n - 1] + (n == 3); e5[n] = e5[n - 1] + (n == 5); e7[n] = e7[n - 1] + (n == 7)
    else:
        m = n // s
        e2[n] = e2[m] + e2[s]; e3[n] = e3[m] + e3[s]; e5[n] = e5[m] + e5[s]; e7[n] = e7[m] + e7[s]
E = {2: np.array(e2, dtype=np.int16), 3: np.array(e3, dtype=np.int16), 5: np.array(e5, dtype=np.int16), 7: np.array(e7, dtype=np.int16)}
del e2, e3, e5, e7, sl
V = {r: {} for r in RS}; C23 = {}
for j in range(3, JMAX + 1):
    idx = np.arange(10**j, 2 * 10**j); res = {}; sl_ = {}
    for r in RS:
        res[r], coef = resid(idx, E[r][idx]); V[r][j] = res[r].var(); sl_[r] = coef[0]
    C23[j] = (res[2] * res[3]).mean()
    P(f"window j={j}: slopes " + " ".join(f"a_{r}={sl_[r]:.4f}" for r in RS) + "  variances " + " ".join(f"V_{r}={V[r][j]:.4f}" for r in RS)
      + f"  cov(2,3)={C23[j]:.4f} corr(2,3)={C23[j]/math.sqrt(V[2][j]*V[3][j]):.4f}")
    if j == JMAX:
        M = np.array([[(res[a] * res[b]).mean() for b in RS] for a in RS]); L = math.log(1.44 * 10**j)
        P("readout: covariance matrix of the residuals (2,3,5,7) per unit log n in the last window:", np.round(M / L, 4).tolist())
        sd = np.sqrt(np.diag(M)); P("readout: correlation matrix:", np.round(M / np.outer(sd, sd), 3).tolist())
        w = [math.log(r / (r - 1)) for r in RS]
        P("readout: sum of slope*log(r/(r-1)) over r = 2,3,5,7:", round(sum(sl_[r] * w[i] for i, r in enumerate(RS)), 4),
          " parts:", [round(sl_[r] * w[i], 4) for i, r in enumerate(RS)])
if JMAX >= 7:
    for r in (3, 5):
        I = [V[r][j + 1] - V[r][j] for j in range(3, 7)]
        P(f"H88 e_{r}: increments I_3..I_6 " + " ".join(f"{x:.4f}" for x in I) + f"  R = I_6/I_3 = {I[3]/I[0]:.3f}",
          " (confirmed for e_3 if >= 0.8, falsified if <= 0.65; e_5 is a readout)")
P(f"H89 corr(resid e_2, resid e_3) in the window j={JMAX}: {C23[JMAX]/math.sqrt(V[2][JMAX]*V[3][JMAX]):.4f}  (confirmed if <= -0.3, falsified if >= -0.1)")
lo, hi = 10**JMAX, 2 * 10**JMAX
idx2 = np.arange(lo, hi + 1)
for r in (3, 2):
    rr = np.empty(len(idx2))
    for c in range(6):
        sel = (idx2 % 6 == c); rr[sel], _ = resid(idx2[sel], E[r][idx2[sel]])
    cc = np.corrcoef(rr[:-1], rr[1:])[0, 1]
    P(f"{'H90' if r == 3 else 'readout'} corr of residuals of e_{r} at n, n+1, centred by n mod 6, window j={JMAX}: {cc:.4f}"
      + ("  (confirmed if |.| <= 0.1, falsified if >= 0.2)" if r == 3 else ""))
del E

# ---------- part B ----------
NB = 2 * 10**JB + 2
spf = spf_table(NB); sl = spf.tolist()
primes = [p for p in range(2, 1001) if sl[p] == 0]; K = len(primes); pos = {p: i for i, p in enumerate(primes)}
EB = np.zeros((NB + 1, K), dtype=np.int8)
for n in range(2, NB + 1):
    s = sl[n]
    if s == 0:
        EB[n] = EB[n - 1]
        if n <= 1000: EB[n, pos[n]] += 1
    else:
        EB[n] = EB[n // s] + EB[s]
w = np.array([math.log(p / (p - 1)) for p in primes])
v2r = np.array([0] + [((p - 1) & -(p - 1)).bit_length() - 1 for p in primes[1:]])
ok1 = ok2 = True
for n in range(2, 1001):
    v2n = (n & -n).bit_length() - 1
    ok1 &= (int(EB[n, 0]) == v2n + int((EB[n, 1:] * v2r[1:]).sum()))
    ok2 &= abs(float((EB[n] * w).sum()) - math.log(n)) < 1e-9
P("exact: F(n) = v_2(n) + sum_{r odd} e_r(n) v_2(r-1), n <= 1000:", ok1, "  log n = sum_r e_r log(r/(r-1)), n <= 1000:", ok2)
isprime = (spf == 0); isprime[:2] = False
lo, hi = 10**JB, 2 * 10**JB
idx = np.arange(lo, hi); idx = idx[~isprime[idx + 1]]
A = EB[idx]; B = EB[idx + 1]
mins = np.minimum(A, B)
Mobs = float((mins.astype(np.float64) @ w).mean()); meanlog = float(np.log(idx.astype(np.float64)).mean())
Mpred = 0.0; parts_obs = (mins.astype(np.float64).mean(axis=0) * w); parts_pred = np.zeros(K)
for c in range(6):
    sel = (idx % 6 == c)
    if not sel.any(): continue
    a = A[sel]; b = B[sel]; frac = sel.mean(); tmax = int(max(a.max(), b.max()))
    pp = np.zeros(K)
    for t in range(1, tmax + 1):
        pp += (a >= t).mean(axis=0) * (b >= t).mean(axis=0)
    parts_pred += frac * pp * w; Mpred += frac * float((pp * w).sum())
Dobs, Dpred = meanlog - Mobs, meanlog - Mpred
P(f"H91 window [10^{JB}, 2*10^{JB}), n+1 composite ({len(idx)} pairs): mean log n = {meanlog:.4f}; mean log(n^(n+1)): observed {Mobs:.4f}, independent marginals {Mpred:.4f};",
  f"deficit observed {Dobs:.4f}, predicted {Dpred:.4f}, ratio {Dobs/Dpred:.4f}  (confirmed if in [0.9, 1.1], falsified if outside [0.8, 1.25])")
P(f"readout: mean log(n^(n+1))/log n = {Mobs/meanlog:.4f}; share of the mean log-meet carried by r = 2: {parts_obs[0]/Mobs:.4f}, r = 3: {parts_obs[1]/Mobs:.4f}, r = 5: {parts_obs[2]/Mobs:.4f}, r >= 7: {parts_obs[3:].sum()/Mobs:.4f}")
P("readout: observed minus predicted contribution to the log-meet by coordinate r = 2, 3, 5, 7, 11, 13:", [round(float(parts_obs[i] - parts_pred[i]), 5) for i in range(6)])
allidx = np.arange(lo, hi); mm = np.minimum(EB[allidx], EB[allidx + 1]).astype(np.float64) @ w
P(f"readout: all pairs in the window (n+1 prime included): mean log(n^(n+1))/log n = {float((mm/np.log(allidx)).mean()):.4f}")
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
