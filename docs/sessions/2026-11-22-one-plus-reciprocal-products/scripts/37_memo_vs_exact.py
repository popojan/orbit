"""S4-S6: memoised solver vs the exact search (07) and the first defect solver (16)."""
from fractions import Fraction as F
from math import gcd
import importlib.util as u, time, statistics, sys
def load(name, path):
    spec = u.spec_from_file_location(name, path); m = u.module_from_spec(spec); spec.loader.exec_module(m); return m
ms = load("ms", "36_memo_defect_solver.py"); ds = ms.ds
sys.argv = ["x", "1"]; ex = load("ex", "07_uniqueness.py")
rs = sorted({F(m, n) for n in range(1, 25) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
rs += [F(2 * k + 1, k + 1) for k in range(1, 41)]
fy = {F(a, b) + 1 for b in range(1, 15) for a in range(1, b + 1) if gcd(a, b) == 1}
rs = [r for r in dict.fromkeys(rs + sorted(fy)) if not all(m >= 0 for m in ds.e_vec(r).values())]
bad, tm, tdfs = [], [], []
for r in rs:
    t0 = time.time(); res = ms.memo_min_sum(r); tm.append(time.time() - t0)
    t0 = time.time(); old = ds.defect_min_sum(r); tdfs.append(time.time() - t0)
    s_ex, found = ex.all_min_sum(r)
    if res is None or res[0] != s_ex or sorted(map(tuple, res[1])) != sorted(found): bad.append((str(r), res, s_ex, found))
print(f"S4: {len(rs)} rationals, disagreements with the exact search: {len(bad)}"); [print("  ", b) for b in bad[:5]]
print(f"S6: median time memo {1000*statistics.median(tm):.2f} ms, first defect solver {1000*statistics.median(tdfs):.2f} ms; "
      f"max memo {1000*max(tm):.0f} ms, max first {1000*max(tdfs):.0f} ms")
for r in [F(1001, 997), F(83, 23), F(25, 22), F(10007, 9973), F(123457, 98765)]:
    t0 = time.time(); res = ms.memo_min_sum(r); t = time.time() - t0
    print(f"S5/extra {r}: {None if res is None else (res[0], res[1][0], len(res[1]))}  {t:.3f} s", flush=True)
