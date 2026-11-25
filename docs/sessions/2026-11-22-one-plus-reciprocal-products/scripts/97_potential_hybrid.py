# §9 P1/P2: does the T2 potential drop along T_h? Hybrid T_h* = least height among Psi-decreasing predecessors.
import random, statistics
from math import gcd
src = open(__file__.replace("97_potential_hybrid", "87_height_descent")).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
T_h, divisors, depth_h = ns["T_h"], ns["divisors"], ns["depth_h"]
def psi(m, n):
    if m == n: return 0
    J = (m - n).bit_length() - 1; v = (m & -m).bit_length() - 1
    return 2 * J + 1 - min(v, J)
def candidates(m, n):
    amin = -(-n // (m - n)); out = []
    for g1 in divisors(m):
        for g2 in divisors(n):
            M = g1 * g2; a0 = ((-pow(g1, -1, g2) % g2) * g1 - 1 if g2 > 1 else g1 - 1) % M
            a = a0 + M * max(0, -(-(amin - a0) // M))
            if a == 0: a = M
            out.append(a)
    e = m - n; d = 1 << min((m & -m).bit_length() - 1, e.bit_length() - 1); out.append((m - d) // d)   # the T2 step
    res = []
    for a in out:
        num, den = m * a, n * (a + 1); g = gcd(num, den); num //= g; den //= g
        if num >= den: res.append((max(num, den), a, num, den))
    return res
def T_star(m, n):
    p0 = psi(m, n); c = [x for x in candidates(m, n) if psi(x[2], x[3]) < p0]
    best = min(c); return best[2], best[3]
def depth_star(m, n):
    k = 0
    while m != n: m, n = T_star(m, n); k += 1
    return k
# P1: exhaustive n <= 300, every T_h step along every orbit
steps = bad = 0; ex = None
for n in range(2, 301):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        x, y = m, n
        while x != y:
            x2, y2, _ = T_h(x, y); steps += 1
            if psi(x2, y2) >= psi(x, y):
                bad += 1
                if ex is None: ex = (x, y, x2, y2, psi(x, y), psi(x2, y2))
            x, y = x2, y2
print(f"P1: T_h steps {steps}, with Psi not dropping: {bad} ({100*bad/steps:.1f}%), first {ex}")
random.seed(20261125)
for b in (8, 16, 24, 32, 40):
    DH, DS, L = [], [], []
    while len(DH) < 200:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        DH.append(depth_h(m, n)[0]); d = depth_star(m, n); DS.append(d)
        assert d <= 2 * ((m - n).bit_length() - 1) + 1
    print(f"b={b:2d}  T_h mean={statistics.mean(DH):5.2f} max={max(DH)}  T_h* mean={statistics.mean(DS):5.2f} max={max(DS)}"
          f"  ratio={statistics.mean(DS)/statistics.mean(DH):.3f}", flush=True)
