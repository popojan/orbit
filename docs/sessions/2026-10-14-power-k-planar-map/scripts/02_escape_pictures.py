# 02: H1, H2 (symmetry), H8 -- escape-time pictures of F_k(z) = z^k - (|z|^2 - 1) for k = -3..6.
# Complex float64, plain iteration; bailout |z| > 10 (for k < 0 also |z| < 1e-8, the pole).
import numpy as np, os
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
FIG = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'figures')

def escape(k, Z0, nmax):
    Z = Z0.copy(); T = np.full(Z.shape, nmax, dtype=np.int32); alive = np.ones(Z.shape, bool)
    with np.errstate(all='ignore'):
        for n in range(nmax):
            Za = Z[alive]
            Za = Za**k - (Za.real**2 + Za.imag**2 - 1)
            Z[alive] = Za
            bad = (np.abs(Za) > 10) | ~np.isfinite(Za)
            if k < 0: bad |= np.abs(Za) < 1e-8
            idx = np.flatnonzero(alive)[bad]
            T.flat[idx] = n + 1; alive.flat[idx] = False
            if not alive.any(): break
    return T

N, L = 801, 2.2                                   # odd N: grid symmetric under z -> -z and conj
xs = np.linspace(-L, L, N); X, Y = np.meshgrid(xs, xs); Z0 = X + 1j*Y
R2 = X**2 + Y**2
ks = [-3, -2, -1, 0, 1, 2, 3, 4, 5, 6]
nmax = 500
res = {}
for k in ks:
    T = escape(k, Z0, nmax); res[k] = T
    ext = R2 - 1 > 0.05
    print(f"k={k:2d}: exterior (Delta>0.05) not escaped in {nmax}: {np.sum(T[ext] == nmax)} of {ext.sum()};"
          f"  interior (r<1) not escaped: {np.sum(T[R2 < 1] == nmax)} of {np.sum(R2 < 1)};"
          f"  bounded points with r>2.0: {np.sum((T == nmax) & (R2 > 4.0))}")

# H2 symmetry: escape time invariant under rotation by 2pi/k and conj; test on a polar grid (pixel grids are not D_k-symmetric)
rng = np.random.default_rng(1)
for k in [3, 4, 5, 6]:
    z = (0.3 + 1.6*rng.random(20000)) * np.exp(2j*np.pi*rng.random(20000))
    T0 = escape(k, z, 200)
    Tw = escape(k, z*np.exp(2j*np.pi/k), 200); Tc = escape(k, np.conj(z), 200)
    print(f"k={k}: symmetry mismatches (rotation, conj) out of 20000: {np.sum(T0 != Tw)}, {np.sum(T0 != Tc)}")

# H8 k=0: bounded set = disk of radius 2
T0 = res[0]
print("k=0: bounded points with r<2-0.02:", np.sum(T0[R2 < (2-0.02)**2] == nmax), "of", np.sum(R2 < (2-0.02)**2),
      "; bounded with r>2+0.02:", np.sum(T0[R2 > (2+0.02)**2] == nmax))

fig, axs = plt.subplots(2, 5, figsize=(17, 7.2))
for ax, k in zip(axs.flat, ks):
    T = res[k].astype(float); V = np.where(T >= nmax, np.nan, np.log1p(T))
    cm = plt.get_cmap('Blues').copy(); cm.set_bad('#141414')
    ax.imshow(V, origin='lower', extent=[-L, L, -L, L], cmap=cm, vmin=0, vmax=np.log1p(60))
    ax.add_patch(plt.Circle((0, 0), 1, fill=False, color='#d62728', lw=0.6))
    ax.set_title(f"k = {k}", fontsize=11); ax.set_xticks([]); ax.set_yticks([])
fig.suptitle("escape time of z -> z^k - (|z|^2 - 1); black = bounded within 500 steps, unit circle red", fontsize=12)
fig.tight_layout(); fig.savefig(os.path.join(FIG, 'escape-k-gallery.png'), dpi=110)
print("figure escape-k-gallery.png written")
