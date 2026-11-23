import importlib.util as u, time
from fractions import Fraction as F
from math import gcd
spec = u.spec_from_file_location("ch", "49_divisor_chain_paths.py"); CH = u.module_from_spec(spec); spec.loader.exec_module(CH)
IL = CH.IL
rs = sorted({F(m, n) for n in range(1, 25) for m in range(n + 1, 4 * n) if gcd(m, n) == 1})
rs += [F(2 * k + 1, k + 1) for k in range(1, 41)] + [F(1) + F(a, b) for b in range(1, 31) for a in range(1, b + 1) if gcd(a, b) == 1]
rs = [r for r in dict.fromkeys(rs) if r.denominator > 1]
need = []
for r in rs:
    c1 = CH.shortest_chain(r.denominator, r.numerator, 1, 10**18)
    s = IL.ilp_min_sum(r, 60)[0]
    if c1 is None or c1[0] != s: need.append((str(r), s, c1, CH.chain_min(r)))
print("needing t > 1 {r, least, t=1 path, best}:"); [print("  ", x) for x in need]
for r in [F(1001, 997), F(10007, 9973), F(123457, 98765), F(83, 23), F(25, 22)]:
    t0 = time.time(); c = CH.chain_min(r, 3); tc = time.time() - t0
    t0 = time.time(); s = IL.ilp_min_sum(r, 120); ti = time.time() - t0
    print(f"{r}: chain (t<=3) {c[0] if c else None} {c[1] if c and len(c[1]) < 10 else ''} t={c[2] if c else None} in {tc:.2f} s | ILP {s[0]} in {ti:.2f} s", flush=True)
