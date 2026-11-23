from fractions import Fraction as F
from math import gcd
import importlib.util as u, time, statistics
spec = u.spec_from_file_location("a", "38_astar_defect_solver.py"); A = u.module_from_spec(spec); spec.loader.exec_module(A)
ds = A.ds
rs = sorted({F(m, n) for n in range(1, 25) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
rs += [F(2 * k + 1, k + 1) for k in range(1, 41)]
fy = {F(a, b) + 1 for b in range(1, 15) for a in range(1, b + 1) if gcd(a, b) == 1}
rs = [r for r in dict.fromkeys(rs + sorted(fy)) if not all(m >= 0 for m in ds.e_vec(r).values())]
bad, ta, tdf = [], [], []
for r in rs:
    t0 = time.time(); x = A.astar_min_sum(r); ta.append(time.time() - t0)
    t0 = time.time(); y = ds.defect_min_sum(r); tdf.append(time.time() - t0)
    if x is None or y is None or x[0] != y[0] or sorted(map(tuple, x[1])) != sorted(map(tuple, y[1])): bad.append((str(r), x, y))
print(f"A* vs first defect solver (which matched the exact search): {len(rs)} rationals, disagreements {len(bad)}")
print(f"median ms: A* {1000*statistics.median(ta):.2f}, first {1000*statistics.median(tdf):.2f}; max ms: A* {1000*max(ta):.0f}, first {1000*max(tdf):.0f}")
