"""S1-S3: defect solver vs the exact branch-and-bound of 07_uniqueness.py."""
from fractions import Fraction as F
from math import gcd
import importlib.util as u, sys, time, statistics
def load(name, path):
    spec = u.spec_from_file_location(name, path); m = u.module_from_spec(spec); spec.loader.exec_module(m); return m
t0 = time.time(); ds = load("ds", "16_defect_solver.py"); print(f"candidate table: {len(ds.cand_c)} factors, {time.time()-t0:.1f} s", flush=True)
ex = load("ex", "07_uniqueness.py")
rs = sorted({F(m, n) for n in range(1, 25) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
rs += [F(2 * k + 1, k + 1) for k in range(1, 41)]
fy = {F(a, b) + 1 for b in range(1, 15) for a in range(1, b + 1) if gcd(a, b) == 1}
rs = list(dict.fromkeys(rs + sorted(fy)))
tlim = float(sys.argv[1]) if len(sys.argv) > 1 else 20
bad, speed, Dmax, skipped, nonprime = [], [], 0, [], 0
for r in rs:
    if all(m >= 0 for m in ds.e_vec(r).values()): continue
    nonprime += 1
    t1 = time.time(); res = ds.defect_min_sum(r); t_new = time.time() - t1
    t1 = time.time(); s_old, found = ex.all_min_sum(r); t_old = time.time() - t1
    if res is None or res[0] != s_old: bad.append((str(r), res, s_old)); continue
    speed.append(t_old / max(t_new, 1e-6))
    D = [a for a in res[1][0] if (a + 1) not in () and ds.spf[a + 1] != a + 1] if max(res[1][0]) <= ds.A else None
    if D is not None: Dmax = max(Dmax, len(D))
    if sorted(map(tuple, res[1])) != sorted(found): bad.append((str(r), "lists differ", res[1], found))
print(f"non-prime-only rationals tested: {nonprime}; disagreements: {len(bad)}"); [print("  ", b) for b in bad[:10]]
print(f"speed-up old/new: median {statistics.median(speed):.1f}x, min {min(speed):.2f}x, max {max(speed):.0f}x")
print("largest |D| (factors with a+1 composite) in an optimum:", Dmax)
for r in [F(83, 23), F(355, 113), F(1001, 997), F(123457, 98765), F(10**12 + 39, 999983)]:
    t1 = time.time(); res = ds.defect_min_sum(r); print(r, "->", None if res is None else (res[0], res[1][0], len(res[1])), f"{time.time()-t1:.3f} s", flush=True)
