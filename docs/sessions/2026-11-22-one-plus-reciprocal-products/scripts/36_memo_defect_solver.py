"""Memoised defect solver (README §26): uniform-cost search over residual coordinate vectors.
State v = e(r) - sum c(a) (order-independent), cost = sum d(a) > 0 per step; expand the largest prime
with v_q < 0 (every completion must contain a factor raising it); the first popped state with v >= 0
is optimal. All multisets D of optimal cost are kept (ties). Candidates a <= A from 16_defect_solver."""
import heapq, itertools, importlib.util as u
from fractions import Fraction as F

spec = u.spec_from_file_location("ds", __file__.replace("36_memo_defect_solver.py", "16_defect_solver.py"))
ds = u.module_from_spec(spec); spec.loader.exec_module(ds)

def memo_min_sum(r, max_states=10**6):
    r = F(r)
    v0 = ds.e_vec(r)
    base = ds.f_vec(v0)
    if all(m >= 0 for m in v0.values()):
        return base, [ds.seeds(v0)]
    key = lambda v: tuple(sorted(v.items()))
    k0 = key(v0)
    best = {k0: 0}
    paths = {k0: {()}}
    tick = itertools.count()
    heap = [(0, next(tick), k0)]
    found, finals = None, []
    while heap:
        cost, _, k = heapq.heappop(heap)
        if cost > best[k]: continue
        if found is not None and cost > found: break
        v = dict(k)
        neg = [q for q, m in v.items() if m < 0]
        if not neg:
            found = cost; finals.append(k); continue
        q = max(neg)
        for d, a in ds.index.get(q, ()):
            nc = cost + d
            if found is not None and nc > found: break
            w = dict(v)
            for p, m in ds.cand_c[a].items():
                w[p] = w.get(p, 0) - m
                if w[p] == 0: del w[p]
            kw = key(w)
            ext = {tuple(sorted(D + (a,))) for D in paths[k]}
            if kw not in best or nc < best[kw]:
                best[kw] = nc; paths[kw] = ext; heapq.heappush(heap, (nc, next(tick), kw))
            elif nc == best[kw]:
                paths[kw] |= ext
        if len(best) > max_states: return None
    if found is None: return None
    lists = {tuple(sorted(D + tuple(ds.seeds(dict(k))))) for k in finals for D in paths[k]}
    return base + found, [list(t) for t in sorted(lists, key=lambda t: (len(t), t))]
