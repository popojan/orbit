# 04: H4 (interior attractor, k >= 3; open, no prediction about its type) and H5 (float32 speckle).
import numpy as np, os
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
FIG = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'figures')
rng = np.random.default_rng(3)

def step(z, k): return z**k - (z.real**2 + z.imag**2 - 1)
def jac(z, k):                                    # real 2x2 Jacobian from dF/dz, dF/dzbar
    a = k*z**(k - 1) - np.conj(z); b = -z         # dF = a dz + b dzbar
    return np.array([[ (a + b).real, (-a + b).imag], [(a + b).imag, (a - b).real]])

def fixed_points(k):
    pts = []
    for z in (rng.random(400)*np.exp(2j*np.pi*rng.random(400))):
        for _ in range(60):
            Fz = step(z, k) - z; J = jac(z, k) - np.eye(2)
            try: d = np.linalg.solve(J, [Fz.real, Fz.imag])
            except np.linalg.LinAlgError: break
            z = z - (d[0] + 1j*d[1])
            if abs(z) > 3: break
        if abs(step(z, k) - z) < 1e-12 and abs(z) <= 1 + 1e-9 and not any(abs(z - p) < 1e-7 for p in pts): pts.append(z)
    return pts

def lyap(z, k, n=20000):
    v = np.array([1.0, 0.3]); s = 0.0
    for _ in range(n):
        v = jac(z, k) @ v; nv = np.linalg.norm(v); s += np.log(nv); v /= nv; z = step(z, k)
    return s/n

fig, axs = plt.subplots(1, 4, figsize=(17, 4.6))
for ax, k in zip(axs, [3, 4, 5, 6]):
    fps = fixed_points(k)
    print(f"k={k}: fixed points in the closed disk:")
    for p in sorted(fps, key=lambda p: (round(abs(p), 6), np.angle(p))):
        ev = np.linalg.eigvals(jac(p, k)); print(f"   z*={p:.6f}  |z*|={abs(p):.6f}  eigenvalues {np.round(ev, 5)}  |.|={np.round(abs(ev), 5)}")
    n0 = 4000; z = np.sqrt(rng.random(n0))*np.exp(2j*np.pi*rng.random(n0))
    for _ in range(5000): z = step(z, k)
    tail = np.empty((300, n0), complex)
    for i in range(300): z = step(z, k); tail[i] = z
    r = np.abs(tail)
    per = np.full(n0, 0)
    for p in range(1, 61):
        hit = (per == 0) & (np.abs(tail[-1] - tail[-1 - p]) < 1e-9); per[hit] = p
    print(f"k={k}: tail radius: min {r.min():.4f}, max {r.max():.4f}; orbits with max tail radius > 0.999: {np.sum(r.max(0) > 0.999)} of {n0}")
    vals, cnt = np.unique(per, return_counts=True)
    print(f"k={k}: period found (0 = none <= 60): {dict(zip(vals.tolist(), cnt.tolist()))}")
    for z0 in tail[-1][:3]: print(f"   Lyapunov exponent along orbit from {z0:.4f}: {lyap(z0, k):.4f}")
    pts = tail[-50:].ravel()
    ax.plot(pts.real, pts.imag, ',', color='#1f4e8c', alpha=0.4)
    th = np.linspace(0, 2*np.pi, 400); ax.plot(np.cos(th), np.sin(th), color='#d62728', lw=0.6)
    rr = np.clip(2/k*np.cos(k*th), 0, None)**(1/(k - 2)); ax.plot(rr*np.cos(th), rr*np.sin(th), color='#888', lw=0.6)
    for p in fps: ax.plot(p.real, p.imag, 'o', ms=3, color='#e08000')
    ax.set_aspect('equal'); ax.set_xlim(-1.05, 1.05); ax.set_ylim(-1.05, 1.05); ax.set_title(f"k = {k}")
fig.suptitle("interior: last 50 points of 4000 orbits after 5000 steps; grey = critical rose, orange = fixed points", fontsize=11)
fig.tight_layout(); fig.savefig(os.path.join(FIG, 'interior-attractors.png'), dpi=110)

print("H5 float32, plain iteration, 300 steps, interior r < 0.98:")
for k in [2, 3, 4, 5]:
    n0 = 100000; z = (0.98*np.sqrt(rng.random(n0))*np.exp(2j*np.pi*rng.random(n0))).astype(np.complex64)
    one = np.float32(1); esc = np.zeros(n0, bool)
    with np.errstate(all='ignore'):
        for _ in range(300):
            z = (z**k - (z.real*z.real + z.imag*z.imag - one)).astype(np.complex64)
            esc |= ~(np.abs(z) < 10)
    print(f"  k={k}: interior points that 'escape': {esc.mean()*100:.2f} %")
