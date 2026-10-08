# 32: escape-time pictures for the holomorphic relatives of result 26 (z^2, F_0, F_1, F_2, F_3, Jan's 2z^2 - z + 1); unit circle in cyan, z = 1 marked.
import numpy as np, sys
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
np.seterr(all='ignore')
maps = [("z²  (z̄ → 1/z, exact on the circle)", lambda z: z*z),
        ("F₀ = z² − z + 1  (≅ u² + 1/4, cauliflower)", lambda z: z*z + (1 - z)),
        ("F₁ = z² + (1−z)²  (≅ u², circle |z−½| = ½)", lambda z: z*z + (1 - z)**2),
        ("F₂ = z² + (1−z)³", lambda z: z*z + (1 - z)**3),
        ("F₃ = z² + (1−z)⁴", lambda z: z*z + (1 - z)**4),
        ("Jan: 2z² − z + 1  (≅ u² + 5/4, Cantor dust)", lambda z: 2*z*z - z + 1)]
res = 500; ys, xs = np.mgrid[-1.6:1.6:res*1j, -1.4:2.2:int(res*1.125)*1j]; z0 = xs + 1j*ys
fig, ax = plt.subplots(2, 3, figsize=(15, 9))
th = np.linspace(0, 2*np.pi, 400)
for k, (name, f) in enumerate(maps):
    z = z0.copy(); it = np.full(z.shape, 200.0)
    for i in range(200):
        z = f(z); esc = (np.abs(z) > 1e3) & (it == 200); it[esc] = i
        z[np.abs(z) > 1e3] = 1e3
    a = ax.flat[k]; a.imshow(np.log1p(it), extent=[-1.4, 2.2, -1.6, 1.6], origin='lower', cmap='magma')
    a.plot(np.cos(th), np.sin(th), 'c-', lw=0.6); a.plot([1], [0], 'w+', ms=8); a.set_title(name, fontsize=10)
    print(name, " bounded fraction", np.mean(it == 200).round(3))
plt.tight_layout(); plt.savefig(sys.argv[1], dpi=80)
