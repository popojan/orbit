# 21: H21 — speckle inside the disk at c = 0: finite-precision sign flips of Delta, versus carrying Delta exactly.
import numpy as np, sys
def run(dtype, nmax, track_delta=False, n=360, bail=64.0):
    # interior grid points (r < 0.98 to stay clear of the boundary pixels)
    g = np.linspace(-0.98, 0.98, n, dtype=dtype)
    X, Y = np.meshgrid(g, g); mask = (X**2 + Y**2) < 0.98**2
    x = X[mask].astype(dtype); y = Y[mask].astype(dtype)
    one = dtype(1); two = dtype(2); four = dtype(4)
    dlt = (x*x + y*y - one).astype(dtype)
    trap = np.full(x.shape, np.inf, dtype=dtype)
    escaped = np.zeros(x.shape, bool); alive = np.ones(x.shape, bool)
    first_flip = np.full(x.shape, -1); 
    for k in range(nmax):
        yy = y[alive]; xx = x[alive]
        xn = one - two*yy*yy; yn = two*xx*yy
        x[alive] = xn; y[alive] = yn
        if track_delta:
            dlt[alive] = four*yy*yy*dlt[alive]
            r2 = one + dlt[alive]
            # project the computed point onto the radius dictated by the exactly carried Delta (angle keeps its own rounding)
            rr = np.sqrt(r2/(xn*xn + yn*yn)).astype(dtype)
            x[alive] = xn*rr; y[alive] = yn*rr
            tr = np.abs(dlt[alive])
        else:
            r2 = xn*xn + yn*yn
            tr = np.abs(r2 - one)
            flipped = (r2 > one) & (first_flip[alive] < 0)
            idx = np.where(alive)[0]
            first_flip[idx[flipped]] = k
        trap[alive] = np.minimum(trap[alive], tr)
        esc = r2 > bail*bail
        idx = np.where(alive)[0]
        escaped[idx[esc]] = True
        alive[idx[esc]] = False
    return escaped, trap, first_flip, mask.sum()
print("interior points per run:", run(np.float64, 1)[3])
for dtype, name in [(np.float32, "float32"), (np.float64, "float64")]:
    for nmax in [100, 300, 1000, 3000]:
        esc, trap, ff, tot = run(dtype, nmax)
        print(f"{name} nmax={nmax:5d}: spurious escapes {esc.sum():6d} / {tot} = {esc.mean()*100:5.1f} %;  sign flipped by step {nmax}: {(ff>=0).mean()*100:5.1f} %;  median first flip step {np.median(ff[ff>=0]) if (ff>=0).any() else 'none'};  trap of non-escaped: max {trap[~esc].max():.1e}")
for dtype, name in [(np.float32, "float32"), (np.float64, "float64")]:
    esc, trap, ff, tot = run(dtype, 3000, track_delta=True)
    tz = (trap == 0).mean()*100
    print(f"{name} nmax=3000 with Delta carried by Delta' = 4y^2 Delta and the point projected to radius sqrt(1+Delta): escapes {esc.sum()} / {tot};  trap exactly 0 (underflow) {tz:.1f} %;  max trap {trap.max():.1e};  max |x|,|y| {np.abs(x).max() if False else ''}")
