# 23: the branched texture inside the disk = backward orbit of the real axis (the critical line).
# (a) degree of the algebraic curve Im F^N = 0 (y_N as a polynomial in x0, y0): deg y_{N+1} = deg x_N + deg y_N, deg x_{N+1} = 2 deg y_N.
# (b) coverage: fraction of interior points whose orbit passes within delta of the real axis at some step <= N,
#     i.e. the web of preimage curves thickened by delta; if it tends to 1 geometrically, the closure of the web is the disk.
import numpy as np
dx, dy = 1, 1            # degrees of x_1 = 1 - 2y^2 ... start from the seed (x0, y0): degrees (1, 1)
degs = []
for N in range(1, 13):
    dx, dy = 2*dy, dx + dy
    degs.append(dy)
print("(a) degree of Im F^N in (x0, y0), N=1..12:", degs, "  (ratios", [round(degs[i+1]/degs[i], 3) for i in range(len(degs)-1)], ")")
n = 700
g = np.linspace(-0.98, 0.98, n)
X, Y = np.meshgrid(g, g); mask = (X**2 + Y**2) < 0.98**2
x = X[mask].copy(); y = Y[mask].copy(); dlt = x*x + y*y - 1.0
print(f"(b) {len(x)} interior points; fraction whose orbit came within delta of the real axis by step N")
for delta in [0.02, 0.005, 0.001]:
    x = X[mask].copy(); y = Y[mask].copy(); dlt = x*x + y*y - 1.0
    hit = np.abs(y) < delta
    row = []
    for N in range(1, 15):
        xn = 1.0 - 2.0*y*y; yn = 2.0*x*y; dlt = 4.0*y*y*dlt
        rr = np.sqrt((1.0 + dlt)/(xn*xn + yn*yn)); x = xn*rr; y = yn*rr
        hit |= np.abs(y) < delta
        row.append(hit.mean())
    print(f"    delta={delta}: " + " ".join(f"{v:.3f}" for v in row))
