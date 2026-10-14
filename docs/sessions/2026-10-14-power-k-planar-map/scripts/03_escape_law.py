# 03: H3 -- escape from defect Delta0 at a random angle: ballistic slope 1/lambda_k for k >= 3.
# mpmath would be safer near the circle; float64 suffices because for k >= 3 the circle repels (|Delta| only grows).
import numpy as np, math
rng = np.random.default_rng(7)
def esc(k, D0, th, nmax=20000):
    z = np.sqrt(1 + D0) * np.exp(1j*th); T = np.full(th.shape, nmax); alive = np.ones(th.shape, bool)
    for n in range(nmax):
        za = z[alive]; za = za**k - (za.real**2 + za.imag**2 - 1); z[alive] = za
        out = np.abs(za) > 10; idx = np.flatnonzero(alive)[out]; T[idx] = n + 1; alive[idx] = False
        if not alive.any(): break
    return T
for k in [3, 4, 5]:
    lam = math.acosh(k/2); Ls, meds = [], []
    for e in [2, 4, 6, 8, 10, 12]:
        D0 = 10.0**-e; T = esc(k, D0, 2*np.pi*rng.random(4000))
        Ls.append(math.log(1/D0)); meds.append(np.median(T))
        print(f"k={k} Delta0=1e-{e:<2d}: median T = {np.median(T):6.1f}, L/lambda = {math.log(1/D0)/lam:6.1f}, 90% = {np.percentile(T, 90):6.1f}")
    slope = np.polyfit(Ls, meds, 1)[0]
    print(f"k={k}: fitted slope {slope:.4f}, predicted 1/lambda_k = {1/lam:.4f}, ratio {slope*lam:.4f}")
