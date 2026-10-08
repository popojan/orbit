# 28: H22 -- the vortices of f_c(z) = z^2 - |z|^2 + c (shader convention) are foci; Neimark-Sacker bifurcation
#     along x* = -0.241788, y* varied: first Lyapunov coefficient, size, smoothness and rotation number of the
#     invariant curve, and where the curve breaks. Plain float64 iteration (c != 0: no neutral circle to protect).
import numpy as np, math, sys
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt

XS = -0.241788
def cpar(x, y): return (x - 1 + 2*y*y, y*(1 - 2*x))
def jac(x, y): return np.array([[0.0, -4*y], [2*y, 2*x]])
def B(u, v): return np.array([-4*u[1]*v[1], 2*(u[0]*v[1] + u[1]*v[0])])     # f(z*+h) = z* + J h + B(h,h)/2

def lyapunov(x, y):
    A = jac(x, y); ev, V = np.linalg.eig(A); k = np.argmax(ev.imag); lam = ev[k]
    q = V[:, k] / np.linalg.norm(V[:, k])
    evT, W = np.linalg.eig(A.T); p = W[:, np.argmin(abs(evT - np.conj(lam)))]
    p = p / np.conj(np.conj(p) @ q)                                            # <p, q> = conj(p).q = 1
    qb = np.conj(q); br = lambda u, v: np.conj(p) @ B(u, v)
    g20, g11, g02 = br(q, q), br(q, qb), br(qb, qb)
    a0 = (-np.real((1 - 2*lam) * np.conj(lam)**2 / (2*(1 - lam)) * g20 * g11)
          - 0.5*abs(g11)**2 - 0.25*abs(g02)**2)                                # g21 = 0: f is quadratic
    return lam, q, a0

def orbit(c, z0, ntrans, nkeep):
    x, y = z0; c0, c1 = c
    for _ in range(ntrans):
        x, y = 1 - 2*y*y + c0, 2*x*y + c1
        if x*x + y*y > 4096: return None
    out = np.empty((nkeep, 2))
    for n in range(nkeep):
        x, y = 1 - 2*y*y + c0, 2*x*y + c1
        if x*x + y*y > 4096: return None
        out[n] = x, y
    return out

def analyse(pts, zs, H=64):
    d = pts - zs; r = np.hypot(d[:, 0], d[:, 1]); phi = np.arctan2(d[:, 1], d[:, 0])
    dphi = np.angle(np.exp(1j*np.diff(phi))); rho = np.mean(dphi) / (2*np.pi) % 1
    distinct = len(np.unique(np.round(pts, 9), axis=0))
    M = np.column_stack([np.ones_like(phi)] + [f(k*phi) for k in range(1, H + 1) for f in (np.cos, np.sin)])
    coef, *_ = np.linalg.lstsq(M, r, rcond=None); res = np.max(abs(M @ coef - r)) / np.mean(r)
    return np.mean(r*r), rho, res, distinct

print("=== (a), (b) at the bifurcation point y* = 1/sqrt8 ===")
yb = 1/math.sqrt(8); lam0, q0, a0 = lyapunov(XS, yb)
print(f"lambda = {lam0:.6f}, |lambda| = {abs(lam0):.12f}, theta0 = {math.degrees(np.angle(lam0)):.4f} deg, "
      f"rotation number {np.angle(lam0)/(2*np.pi):.5f}, cos theta0 = {lam0.real:.6f} (x* = {XS})")
print(f"first Lyapunov coefficient a(0) = {a0:.6f}   ->  {'supercritical' if a0 < 0 else 'SUBCRITICAL'}")
print(f"c at the bifurcation: {cpar(XS, yb)}")

print("=== (c)-(e) invariant curve along mu = |lambda| - 1 ===")
print(" mu        c                         MSD meas    -2mu/a(0)   ratio   rho      Fourier res  distinct")
mus = np.logspace(-4, -2, 9); rms = []
for mu in mus:
    y = (1 + mu)/math.sqrt(8); c = cpar(XS, y); lam, q, _ = lyapunov(XS, y)
    rho0 = math.sqrt(-mu/a0); z0 = np.array([XS, y]) + 2*np.real(q*rho0)       # start on the predicted circle
    pts = orbit(c, z0, int(40/mu), 60000)
    if pts is None: print(f"{mu:.2e}  escaped"); rms.append(np.nan); continue
    msd, rho, res, dist = analyse(pts, np.array([XS, y])); rms.append(math.sqrt(msd))
    print(f"{mu:.2e}  ({c[0]:+.7f},{c[1]:+.7f})  {msd:.4e}  {-2*mu/a0:.4e}  {msd/(-2*mu/a0):.4f}  {rho:.5f}  {res:.1e}      {dist}")
sl = np.polyfit(np.log(mus), np.log(rms), 1)[0]
print(f"fitted exponent of RMS distance vs mu on [1e-4, 1e-2]: {sl:.4f}")

print("=== (f) breakdown: bounded for 2e5 steps from z* + 1e-3 ===")
def bounded(mu):
    y = (1 + mu)/math.sqrt(8); return orbit(cpar(XS, y), (XS + 1e-3, y), 200000, 1) is not None
lo, hi = 0.018, 0.080
print("bounded at 0.018:", bounded(lo), "  at 0.080:", bounded(hi))
for _ in range(30):
    mid = 0.5*(lo + hi); lo, hi = (mid, hi) if bounded(mid) else (lo, mid)
print(f"escape threshold mu* in [{lo:.6f}, {hi:.6f}], y* = {(1+lo)/math.sqrt(8):.6f}, c = {cpar(XS, (1+lo)/math.sqrt(8))}")
print("attractor on the way (smoothness, rotation number, locking):")
for mu in [0.01, 0.02, 0.03, 0.04, 0.05, lo*0.999]:
    y = (1 + mu)/math.sqrt(8); pts = orbit(cpar(XS, y), (XS + 1e-3, y), 100000, 60000)
    if pts is None: print(f"  mu={mu:.5f} escaped"); continue
    msd, rho, res, dist = analyse(pts, np.array([XS, y]))
    print(f"  mu={mu:.5f}  RMS {math.sqrt(msd):.4f}  rho {rho:.5f}  Fourier res {res:.1e}  distinct points {dist}")

fig, ax = plt.subplots(1, 2, figsize=(11, 5))
for mu in [1e-3, 0.01, 0.03, 0.05, lo*0.999]:
    y = (1 + mu)/math.sqrt(8); pts = orbit(cpar(XS, y), (XS + 1e-3, y), 100000, 20000)
    if pts is not None:
        ax[0].plot(pts[:, 0] - XS, pts[:, 1] - y, ',', label=f"μ={mu:.4g}")
ax[0].set_aspect('equal'); ax[0].set_title("attractor about z* (x*=-0.2418 fixed)"); ax[0].legend(markerscale=20, fontsize=8)
ax[1].loglog(mus, rms, 'o', label='measured RMS distance'); ax[1].loglog(mus, np.sqrt(-2*mus/a0), '-', label='√(−2μ/a(0))')
ax[1].set_xlabel('μ = |λ|−1'); ax[1].legend(); ax[1].set_title('size of the invariant curve')
plt.tight_layout(); plt.savefig(sys.argv[1] if len(sys.argv) > 1 else 'neimark-sacker.png', dpi=110)
