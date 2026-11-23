"""Least-sum representation as an ILP (README §27), candidates and coordinates from 16_defect_solver."""
import importlib.util as u, numpy as np, time
from fractions import Fraction as F
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import coo_matrix
spec = u.spec_from_file_location("ds", __file__.replace("40_ilp_min_sum.py", "16_defect_solver.py"))
ds = u.module_from_spec(spec); spec.loader.exec_module(ds)
cands = sorted(ds.cand_c)
cand_d = np.array([ds.cand_d[a] for a in cands], dtype=float)

def ilp_min_sum(r, time_limit=600):
    r = F(r); v0 = ds.e_vec(r); base = ds.f_vec(v0)
    if all(m >= 0 for m in v0.values()):
        return base, ds.seeds(v0), {"vars": 0}
    m_, n_ = r.numerator, r.denominator
    U = (n_ + m_ - 1) * (m_ - n_) // 2 - base            # defect of the telescoping list
    sel = [i for i in range(len(cands)) if cand_d[i] <= U]
    primes = sorted({p for i in sel for p in ds.cand_c[cands[i]]} | set(v0))
    row = {p: k for k, p in enumerate(primes)}
    rr, cc, vv = [], [], []
    for j, i in enumerate(sel):
        for p, m in ds.cand_c[cands[i]].items():
            rr.append(row[p]); cc.append(j); vv.append(m)
    Amat = coo_matrix((vv, (rr, cc)), shape=(len(primes), len(sel))).tocsr()
    ub = np.array([v0.get(p, 0) for p in primes], dtype=float)
    res = milp(c=cand_d[sel], constraints=LinearConstraint(Amat, -np.inf, ub), integrality=np.ones(len(sel)),
               bounds=Bounds(0, np.inf), options={"time_limit": time_limit, "mip_rel_gap": 0})
    if res.x is None: return None
    x = np.rint(res.x).astype(int)
    D = [cands[sel[j]] for j in np.nonzero(x)[0] for _ in range(x[j])]
    w = dict(v0)
    for a in D:
        for p, m in ds.cand_c[a].items(): w[p] = w.get(p, 0) - m
    w = {p: m for p, m in w.items() if m}
    if any(m < 0 for m in w.values()): return None
    lst = sorted(D + ds.seeds(w))
    prod = F(1)
    for a in lst: prod *= F(a + 1, a)
    assert prod == r, "product check failed"
    return sum(lst), lst, {"vars": len(sel), "rows": len(primes), "status": res.status, "U": U + base}

if __name__ == "__main__":
    for r in [F(20, 9), F(22, 7), F(83, 23), F(25, 22), F(1001, 997), F(10007, 9973), F(123457, 98765)]:
        t0 = time.time(); out = ilp_min_sum(r, 120); t = time.time() - t0
        print(f"{r}: {None if out is None else (out[0], out[1] if len(out[1]) < 14 else str(out[1][:6]) + '...', out[2])}  {t:.2f} s", flush=True)
