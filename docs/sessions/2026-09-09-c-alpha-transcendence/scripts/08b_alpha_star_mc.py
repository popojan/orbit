#!/usr/bin/env python3
"""Monte Carlo of alpha* = max_t u_t/(tau_t+1) for fair random walks (E1-E3 of README).
Writes 08_mc_counts.json. Run: python3 08b_alpha_star_mc.py"""
import numpy as np, json, math
from collections import Counter
rng = np.random.default_rng(20260909)
import sys
N_CHUNK, N_CHUNKS, T = (50_000, 20, 600) if len(sys.argv) < 2 else (10_000, 20, int(sys.argv[1]))
counts = Counter(); dens = Counter(); tstar_hist = Counter(); sum_alpha = 0.0; n = 0
steps = np.arange(1, T + 1, dtype=np.int32)
for _ in range(N_CHUNKS):
    ups = rng.integers(0, 2, size=(N_CHUNK, T), dtype=np.int8)
    u = np.cumsum(ups, axis=1, dtype=np.int32)
    tau = steps[None, :] - u
    ratio = u / (tau + 1)
    idx = np.argmax(ratio, axis=1)                    # first attainment of the max
    rows = np.arange(N_CHUNK)
    us = u[rows, idx].astype(np.int64); qs = (tau[rows, idx] + 1).astype(np.int64)
    g = np.gcd(us, qs); ps = us // g; qs = qs // g
    for p, q in zip(ps.tolist(), qs.tolist()):
        counts[(p, q)] += 1; dens[q] += 1
    for t in (idx + 1).tolist():
        tstar_hist[t] += 1
    sum_alpha += float(np.sum(ps / (qs * 1.0))); n += N_CHUNK
out = {"N": n, "horizon": T, "mean_alpha_star": sum_alpha / n,
       "counts": {f"{p}/{q}": c for (p, q), c in counts.items()},
       "den_tail": {str(Q): sum(c for q, c in dens.items() if q >= Q) / n for Q in [2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048]},
       "tstar_tail": {str(m): sum(c for t, c in tstar_hist.items() if t > m) / n for m in [2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096]}}
json.dump(out, open(f"08_mc_counts_T{T}.json", "w"), indent=1)
print("N =", n, "horizon =", T, "mean alpha* =", round(out["mean_alpha_star"], 5))
print("den tail:", out["den_tail"]); print("T* tail:", out["tstar_tail"])
