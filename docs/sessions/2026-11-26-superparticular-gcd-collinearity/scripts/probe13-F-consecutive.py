#!/usr/bin/env python3
"""Probe 13 (README section 38): the completely additive F = e_2 (F(2) = 1, F(p) = F(p-1)) on integers,
consecutive integers and around primes.  Usage: probe13-F-consecutive.py [JMAX] [--dry]
Sieve to 2*10^JMAX + 2.  --dry runs everything and prints only a completion line (no statistics)."""
import sys, math
import numpy as np

JMAX = int(sys.argv[1]) if len(sys.argv) > 1 and sys.argv[1].isdigit() else 7
DRY = "--dry" in sys.argv
N = 2 * 10**JMAX + 2
out = []
def P(*a):
    out.append(" ".join(str(x) for x in a))

# smallest prime factor
spf = np.zeros(N + 1, dtype=np.int32)
for p in range(2, int(N**0.5) + 1):
    if spf[p] == 0:
        seg = spf[p * p::p]
        seg[seg == 0] = p
spf_l = spf.tolist()
F = [0] * (N + 1)
for n in range(2, N + 1):
    s = spf_l[n]
    if s == 0:                     # n prime
        F[n] = 1 if n == 2 else F[n - 1]
    else:
        F[n] = F[n // s] + F[s]
isprime = (spf == 0); isprime[:2] = False
F = np.array(F, dtype=np.int32)

# exact layer: F(n) = sum_j v_2(phistar^j(n)), log_3 n <= F(n) <= log_2 n   (n <= 20000)
def phistar(n):
    r = 1
    while n > 1:
        s = spf_l[n] or n
        r *= s - 1; n //= s
    return r
ok_orbit = True; ok_bounds = True
for n in range(2, min(N, 20000) + 1):
    m, tot = n, 0
    while m > 1:
        tot += (m & -m).bit_length() - 1; m = phistar(m)
    ok_orbit &= (tot == F[n]); ok_bounds &= (3**int(F[n]) >= n >= 2**int(F[n]))
P("exact: orbit formula F(n) = sum_j v_2(phistar^j n), n <= 20000:", ok_orbit, " 2^F <= n <= 3^F:", ok_bounds)

def resid(idx, y):                 # OLS residual of y on ln(idx)
    x = np.log(idx.astype(np.float64)); A = np.vstack([x, np.ones_like(x)]).T
    coef, *_ = np.linalg.lstsq(A, y.astype(np.float64), rcond=None)
    return y - A @ coef, coef

# H83: variance of the residual in windows [10^j, 2*10^j)
V = {}
for j in range(3, JMAX + 1):
    idx = np.arange(10**j, 2 * 10**j); r, coef = resid(idx, F[idx]); V[j] = r.var()
    P(f"window j={j}: slope {coef[0]:.4f} intercept {coef[1]:.3f}  V_j = {V[j]:.4f}  V_j/ln(1.44*10^j) = {V[j]/math.log(1.44*10**j):.4f}")
if JMAX >= 7:
    I = {j: V[j + 1] - V[j] for j in range(3, 7)}
    P("H83 increments I_3..I_6:", " ".join(f"{I[j]:.4f}" for j in range(3, 7)), f" R = I_6/I_3 = {I[6]/I[3]:.3f}",
      " (linear in log: 1; loglog: 0.535; confirmed if >= 0.8, falsified if <= 0.65)")

# window W = [10^JMAX, 2*10^JMAX)
lo, hi = 10**JMAX, 2 * 10**JMAX
idx = np.arange(lo, hi)
# H85: correlation of parity-centred residuals at n, n+1
idx2 = np.arange(lo, hi + 1); r2 = np.empty(len(idx2))
for par in (0, 1):
    sel = (idx2 % 2 == par); r2[sel], _ = resid(idx2[sel], F[idx2[sel]])
c85 = np.corrcoef(r2[:-1], r2[1:])[0, 1]
P(f"H85 corr(resid(n), resid(n+1)), parity-centred, window j={JMAX}: {c85:.4f}  (confirmed if |.| <= 0.1, falsified if >= 0.2)")
# H86: ties among n with n+1 composite, by parity of n
D = F[idx + 1] - F[idx]
for par in (0, 1):
    sel = (idx % 2 == par) & ~isprime[idx + 1]; d = D[sel]
    mu, sd = d.mean(), d.std(); pred = math.exp(-mu * mu / (2 * sd * sd)) / (sd * math.sqrt(2 * math.pi)); obs = (d == 0).mean()
    P(f"H86 n {'even' if par == 0 else 'odd'}, n+1 composite: mean D {mu:.4f} sd {sd:.4f}  ties observed {obs:.4f} predicted {pred:.4f} ratio {obs/pred:.3f}",
      " (confirmed if both in [0.8, 1.25], falsified if either outside [0.67, 1.5])")
ties = (D == 0)
P(f"readout window j={JMAX}: P(D=0) = {ties.mean():.4f}; share of ties with n+1 prime = {(ties & isprime[idx + 1]).sum()/ties.sum():.4f}; P(n+1 prime) = {isprime[idx + 1].mean():.4f}")
vals, cnt = np.unique(D, return_counts=True)
P("readout distribution of D in the window:", " ".join(f"{v}:{c/len(D):.4f}" for v, c in zip(vals, cnt) if c / len(D) >= 0.0005))
for j in range(3, JMAX + 1):
    ix = np.arange(10**j, 2 * 10**j); d = F[ix + 1] - F[ix]
    P(f"readout j={j}: P(D=0) = {(d == 0).mean():.4f}  sd(D) = {d.std():.4f}  P(n+1 prime) = {isprime[ix + 1].mean():.4f}")
# H87: symmetry of F(p+1) - F(p-1) over primes in [10^6, 2*10^JMAX)
pl = max(3, min(10**6, 10**(JMAX - 1)))
pr = np.nonzero(isprime[:hi])[0]; pr = pr[pr >= pl]
d = F[pr + 1] - F[pr - 1]; A = (d <= 0).mean(); B = (d == 0).mean()
P(f"H87 primes in [{pl}, {hi}): P(F(p+1) <= F(p-1)) = {A:.4f}  P(=) = {B:.4f}  (1+B)/2 = {(1+B)/2:.4f}  difference {A-(1+B)/2:+.4f}",
  " (confirmed if |diff| <= 0.01, falsified if >= 0.03)")
for j in range(3, JMAX + 1):
    q = np.nonzero(isprime[:2 * 10**j])[0]; q = q[q >= 10**j]; dd = F[q + 1] - F[q - 1]
    P(f"readout primes j={j}: P(F(p+1) <= F(p-1)) = {(dd <= 0).mean():.4f}  P(=) = {(dd == 0).mean():.4f}")
print("dry run completed, %d lines suppressed" % len(out) if DRY else "\n".join(out))
