"""A* variant of 36: admissible heuristic h(v) = max_q (-v_q) * mu_q, mu_q = min over candidates of
d(a) / (-c(a)_q); upper bound from the telescoping list m/n = prod_{i=n}^{m-1} (i+1)/i."""
import heapq, itertools, importlib.util as u
from fractions import Fraction as F
spec = u.spec_from_file_location("ds", __file__.replace("38_astar_defect_solver.py", "16_defect_solver.py"))
ds = u.module_from_spec(spec); spec.loader.exec_module(ds)
mu = {q: min(F(d, -ds.cand_c[a][q]) for d, a in lst) for q, lst in ds.index.items()}

def h(v):
    return max((-m * mu.get(q, F(10**18)) for q, m in v.items() if m < 0), default=0)

def astar_min_sum(r, max_states=10**6):
    r = F(r)
    v0 = ds.e_vec(r); base = ds.f_vec(v0)
    if all(m >= 0 for m in v0.values()):
        return base, [ds.seeds(v0)]
    m_, n_ = r.numerator, r.denominator
    ub = (sum(range(n_, m_)) - base) if m_ - n_ < 10**6 else float("inf")   # telescoping list, as a defect bound
    key = lambda v: tuple(sorted(v.items()))
    k0 = key(v0); best = {k0: 0}; paths = {k0: {()}}
    tick = itertools.count(); heap = [(h(v0), next(tick), k0)]
    found, finals = None, []
    while heap:
        fval, _, k = heapq.heappop(heap)
        cost = best[k]
        if fval - h(dict(k)) > cost: continue                      # stale entry
        if found is not None and fval > found: break
        v = dict(k)
        neg = [q for q, m in v.items() if m < 0]
        if not neg:
            found = cost; finals.append(k); continue
        q = max(neg)
        for d, a in ds.index.get(q, ()):
            nc = cost + d
            if nc > ub or (found is not None and nc > found): break
            w = dict(v)
            for p, m in ds.cand_c[a].items():
                w[p] = w.get(p, 0) - m
                if w[p] == 0: del w[p]
            hw = h(w)
            if nc + hw > ub or (found is not None and nc + hw > found): continue
            kw = key(w); ext = {tuple(sorted(D + (a,))) for D in paths[k]}
            if kw not in best or nc < best[kw]:
                best[kw] = nc; paths[kw] = ext; heapq.heappush(heap, (nc + hw, next(tick), kw))
            elif nc == best[kw]:
                paths[kw] |= ext
        if len(best) > max_states: return None
    if found is None: return None
    lists = {tuple(sorted(D + tuple(ds.seeds(dict(k))))) for k in finals for D in paths[k]}
    return base + found, [list(t) for t in sorted(lists, key=lambda t: (len(t), t))]

if __name__ == "__main__":
    import time
    for r in [F(1001, 997), F(83, 23), F(25, 22), F(10007, 9973), F(123457, 98765), F(20, 9), F(22, 7)]:
        t0 = time.time(); res = astar_min_sum(r); t = time.time() - t0
        print(f"{r}: {None if res is None else (res[0], res[1][0], len(res[1]))}  {t:.3f} s", flush=True)
