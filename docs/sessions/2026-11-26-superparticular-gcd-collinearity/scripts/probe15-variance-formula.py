#!/usr/bin/env python3
"""Probe 15 (README section 40): is the covariance of (e_2, e_3) per unit log n the sum of squared innovations over
the odd nodes of the tree?  Usage: probe15-variance-formula.py [JT] [--dry]   (sieve to 2*10^JT + 2, windows JT-2, JT)"""
import sys, math
import numpy as np

args = [a for a in sys.argv[1:] if a.isdigit()]
JT = int(args[0]) if args else 6
DRY = "--dry" in sys.argv
N = 2 * 10**JT + 2
out = []
def P(*a):
    out.append(" ".join(str(x) for x in a))

spf = np.zeros(N + 1, dtype=np.int32)
for p in range(2, int(N**0.5) + 1):
    if spf[p] == 0:
        seg = spf[p * p::p]; seg[seg == 0] = p
sl = spf.tolist()
e2 = [0] * (N + 1); e3 = [0] * (N + 1); G = [0] * (N + 1)
Svv = [0] * (N + 1); Svc = [0.0] * (N + 1); Scc = [0.0] * (N + 1); Sc = [0.0] * (N + 1)
LOG = math.log
for n in range(2, N + 1):
    s = sl[n]
    if s == 0:
        if n == 2:
            e2[2] = 1
        else:
            v = ((n - 1) & -(n - 1)).bit_length() - 1; c = LOG(n / ((n - 1) >> v)); m = n - 1
            e2[n] = e2[m]; e3[n] = e3[m] + (n == 3); G[n] = G[m] + 1
            Svv[n] = Svv[m] + v * v; Svc[n] = Svc[m] + v * c; Scc[n] = Scc[m] + c * c; Sc[n] = Sc[m] + c
    else:
        m = n // s
        e2[n] = e2[m] + e2[s]; e3[n] = e3[m] + e3[s]; G[n] = G[m] + G[s]
        Svv[n] = Svv[m] + Svv[s]; Svc[n] = Svc[m] + Svc[s]; Scc[n] = Scc[m] + Scc[s]; Sc[n] = Sc[m] + Sc[s]
arr = {k: np.array(v, dtype=np.float64) for k, v in dict(e2=e2, e3=e3, G=G, Svv=Svv, Svc=Svc, Scc=Scc, Sc=Sc).items()}
chk = max(abs(arr["Sc"][n] + ((n & -n).bit_length() - 1) * LOG(2) - LOG(n)) for n in range(2, 5001))
P("exact: log n = v_2(n) log 2 + sum over odd nodes of log(r/odd(r-1)), n <= 5000: max error", f"{chk:.2e}")

def resid(idx, y):
    x = np.log(idx.astype(np.float64)); A = np.vstack([x, np.ones_like(x)]).T
    coef, *_ = np.linalg.lstsq(A, y, rcond=None)
    return y - A @ coef
jl, jh = JT - 2, JT
wl, wh = np.arange(10**jl, 2 * 10**jl), np.arange(10**jh, 2 * 10**jh)
dL = (jh - jl) * LOG(10)
slope = {k: (a[wh].mean() - a[wl].mean()) / dL for k, a in arr.items()}
a2, a3 = slope["e2"], slope["e3"]; c3 = LOG(3)
pred22 = slope["Svv"] - 2 * a2 * slope["Svc"] + a2 * a2 * slope["Scc"]
pred33 = a3 - 2 * a3 * a3 * c3 + a3 * a3 * slope["Scc"]
pred23 = a3 - a3 * slope["Svc"] - a2 * a3 * c3 + a2 * a3 * slope["Scc"]
meas = {}
for nm, f in (("22", lambda r2, r3: (r2 * r2).mean()), ("33", lambda r2, r3: (r3 * r3).mean()), ("23", lambda r2, r3: (r2 * r3).mean())):
    vals = []
    for w in (wl, wh):
        vals.append(f(resid(w, arr["e2"][w]), resid(w, arr["e3"][w])))
    meas[nm] = (vals[1] - vals[0]) / dL
P(f"windows j={jl}, {jh}: alpha_2 = {a2:.4f}, alpha_3 = {a3:.4f}; node rate A = {slope['G']:.4f} per unit log n; per node: mean v = {slope['e2']/slope['G']:.4f} (incl. top-level 2s), mean c = {slope['Sc']/slope['G']:.4f}, mean c^2 = {slope['Scc']/slope['G']:.4f}, mean v^2 = {slope['Svv']/slope['G']:.4f}, mean vc = {slope['Svc']/slope['G']:.4f}")
for nm, pr in (("22", pred22), ("33", pred33), ("23", pred23)):
    P(f"H92 C_{nm}: measured {meas[nm]:.5f}  predicted (sum of squared innovations) {pr:.5f}  ratio predicted/measured {pr/meas[nm]:.4f}",
      " (confirmed if all three in [0.9, 1.1]; falsified if any outside [0.75, 1.33])")
P(f"readout: implied correlation from the formula {pred23/math.sqrt(pred22*pred33):.4f}, measured {meas['23']/math.sqrt(meas['22']*meas['33']):.4f}")
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
