# 33: Julia sets of Jan's class T_h(z) = h(-z/2)(h(z/2) - h(-z/2)) + 1: T_Identity, h_2 = T_(1+z), h_3, h_4, h_6, sin + cos = T_(sin+cos).
import numpy as np, sys
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
np.seterr(all='ignore')
def hm(m):
    def f(z):
        s, c = z/2**(m-1), np.ones_like(z)
        for _ in range(m-1): s, c = 2*s*c, 1 - 2*s*s
        return s + c
    return f
maps = [("T_Identity = 1 − z²/2   (≅ u² − 1/2)", lambda z: 1 - z*z/2),
        ("h₂ = T_(1+z) = 1 + z − z²/2   (≅ u² − 1/4)", hm(2)),
        ("h₃ = T_(h₂), degree 3", hm(3)),
        ("h₄ = T_(h₃), degree 6", hm(4)),
        ("h₆ = T_(h₅), degree 22", hm(6)),
        ("sin z + cos z = T_(sin+cos)", lambda z: np.sin(z) + np.cos(z))]
res = 420; ys, xs = np.mgrid[-3:3:res*1j, -5:5:int(res*5/3)*1j]; z0 = xs + 1j*ys
fig, ax = plt.subplots(2, 3, figsize=(16, 7))
for k, (name, f) in enumerate(maps):
    z = z0.copy(); conv = np.full(z.shape, np.nan); esc = np.full(z.shape, np.nan)
    zf = 1.2587281774926764 if k == 5 else None
    for i in range(300):
        z = f(z)
        bad = (~np.isfinite(z)) | (np.abs(z.imag) > 40) | (np.abs(z) > 1e6)
        esc[bad & np.isnan(esc) & np.isnan(conv)] = i; z[bad] = 1e6
        if i > 0:
            close = np.abs(z - zprev) < 1e-9
            conv[close & np.isnan(conv) & np.isnan(esc)] = i
        zprev = z.copy()
    img = np.zeros(z.shape + (3,))
    a = np.angle(z - np.nanmedian(z[np.isfinite(conv)]) if np.isfinite(conv).any() else z)
    cc = np.isfinite(conv); ee = np.isfinite(esc)
    t = np.log1p(np.nan_to_num(conv)) / np.log(300)
    img[cc] = np.stack([0.15 + 0.85*t[cc], 0.35 + 0.5*(1 - t[cc]), 0.75 - 0.5*t[cc]], -1)
    u = np.log1p(np.nan_to_num(esc)) / np.log(300)
    img[ee] = np.stack([0.05 + 0.6*u[ee], 0.05 + 0.25*u[ee], 0.1 + 0.2*u[ee]], -1)
    a_ = ax.flat[k]; a_.imshow(np.clip(img, 0, 1), extent=[-5, 5, -3, 3], origin='lower'); a_.set_title(name, fontsize=10)
    print(f"{name}: converged {cc.mean():.3f}, escaped {ee.mean():.3f}, undecided {(~cc & ~ee).mean():.3f}")
plt.tight_layout(); plt.savefig(sys.argv[1], dpi=80)
