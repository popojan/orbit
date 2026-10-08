# 22: does the interior colouring of fraktal-robust.glsl (INTERIOR 1, log10|Delta_N|) tend to a uniform colour as N grows?
# Delta carried exactly (Delta' = 4 y^2 Delta), point projected to radius sqrt(1 + Delta); float64; interior points r < 0.98.
# Prediction: log10|Delta_N| drifts like -0.79 sqrt(N) (zero-drift walk, sigma^2 = pi^2/3 in natural log) with a spread of
# the same order, so no uniform colour within the animated range N <= 40; the clamp at 1e-30 is reached only for N ~ 1500.
import numpy as np
n = 500
g = np.linspace(-0.98, 0.98, n)
X, Y = np.meshgrid(g, g); mask = (X**2 + Y**2) < 0.98**2
x = X[mask].copy(); y = Y[mask].copy()
dlt = x*x + y*y - 1.0
checkpoints = [1, 5, 10, 20, 40, 100, 300, 1000, 1500, 3000]
print(f"{len(x)} interior points; columns: N, median log10|Delta_N|, 10%..90% quantiles, fraction at the 1e-30 clamp, -0.79*sqrt(N)+median(log10|Delta_0|)")
l0 = np.median(np.log10(np.abs(dlt)))
for k in range(1, max(checkpoints) + 1):
    xn = 1.0 - 2.0*y*y; yn = 2.0*x*y
    dlt = 4.0*y*y*dlt
    r2 = 1.0 + dlt
    rr = np.sqrt(r2/(xn*xn + yn*yn))
    x = xn*rr; y = yn*rr
    if k in checkpoints:
        l = np.log10(np.maximum(np.abs(dlt), 1e-300))
        q = np.quantile(l, [0.1, 0.5, 0.9])
        print(f"N={k:5d}  median {q[1]:7.2f}  [{q[0]:7.2f}, {q[2]:7.2f}]  at clamp {np.mean(l < -30)*100:5.1f} %   walk estimate {l0 - 0.79*np.sqrt(k):7.2f}")
# how many oscillations around a circle of radius 0.5 after N steps: count sign changes of (l - running median) along the angle
for N in [3, 6, 10]:
    th = np.linspace(0, 2*np.pi, 200000, endpoint=False)
    xx = 0.5*np.cos(th); yy = 0.5*np.sin(th); d = xx*xx + yy*yy - 1.0
    for k in range(N):
        xn = 1.0 - 2.0*yy*yy; yn = 2.0*xx*yy; d = 4.0*yy*yy*d
        rr = np.sqrt((1.0 + d)/(xn*xn + yn*yn)); xx = xn*rr; yy = yn*rr
    l = np.log10(np.abs(d)); s = np.sign(l - np.median(l))
    print(f"N={N}: sign changes of log10|Delta_N| around the circle r=0.5: {np.sum(s[1:] != s[:-1])}   (2^N = {2**N}; expected about 2^N bands, i.e. ~2^(N+1) sign changes)")
