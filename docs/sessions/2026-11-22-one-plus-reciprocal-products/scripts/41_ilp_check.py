from fractions import Fraction as F
from math import gcd
import importlib.util as u, time, statistics
spec = u.spec_from_file_location("il", "40_ilp_min_sum.py"); IL = u.module_from_spec(spec); spec.loader.exec_module(IL)
ds = IL.ds
rs = sorted({F(m, n) for n in range(1, 25) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
rs += [F(2 * k + 1, k + 1) for k in range(1, 41)]
fy = {F(a, b) + 1 for b in range(1, 15) for a in range(1, b + 1) if gcd(a, b) == 1}
rs = [r for r in dict.fromkeys(rs + sorted(fy)) if not all(m >= 0 for m in ds.e_vec(r).values())]
bad, ts = [], []
for r in rs:
    t0 = time.time(); x = IL.ilp_min_sum(r, 120); ts.append(time.time() - t0)
    y = ds.defect_min_sum(r)          # matched the exact search on this set (§12)
    if x is None or x[0] != y[0] or x[1] not in y[1]: bad.append((str(r), x and x[:2], y))
print(f"S7: {len(rs)} rationals, disagreements with the exact least sum (or list not among the optima): {len(bad)}")
for b in bad[:5]: print("  ", b)
print(f"ILP time: median {1000*statistics.median(ts):.1f} ms, max {max(ts):.2f} s")
