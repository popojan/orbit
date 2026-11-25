# §6h post hoc: descent with candidates from B-smooth divisors + left parent, B in {1, 2, 3, 10, 100}; mean/max depth.
import random, statistics
from math import gcd
src = open(__file__.replace("90_smooth_bound_scan", "89_smooth_descent")).read().split("random.seed")[0]; ns = {"__file__": __file__.replace("90_smooth_bound_scan", "89_smooth_descent")}; exec(src, ns)
for B in (1, 2, 3, 10, 100):
    ns["SMALL"] = [p for p in range(2, B + 1) if all(p % d for d in range(2, p))]
    random.seed(20261125); row = []
    for b in (8, 16, 24, 32, 40):
        D = []
        while len(D) < 200:
            n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
            if gcd(m, n) == 1: D.append(ns["depth_B"](m, n))
        row.append(f"b={b}: {statistics.mean(D)/b:.2f}/{max(D)}")
    print(f"B={B:3d}  mean depth/b / max depth:  " + "  ".join(row), flush=True)
