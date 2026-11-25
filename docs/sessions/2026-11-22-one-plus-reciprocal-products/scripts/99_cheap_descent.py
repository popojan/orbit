# §12 F1-F3: factoring-free least-height descent T_par over cheap candidates; vs T_h and vs ell.
import random, statistics, csv
from math import gcd, log2
from fractions import Fraction as F
from math import prod
here = __file__.rsplit('/', 1)[0]
src = open(here + '/87_height_descent.py').read().split("# sanity:")[0]; ns = {}; exec(src, ns)
depth_h = ns["depth_h"]
def lowbit(x): return x & -x
def T_par(m, n):
    e = m - n; amin = -(-n // e); cand = {m - 1, n, amin}
    d = 1 << min(lowbit(m).bit_length() - 1, e.bit_length() - 1); cand.add((m - d) // d)            # T2 step
    if lowbit(m) <= e: cand.add((m - lowbit(m)) // lowbit(m))                                      # numerator lowbit
    if m >= n + lowbit(n): cand.add(n // lowbit(n))                                                # denominator lowbit
    if n > 1:                                                                                      # Stern-Brocot left parent
        qq = pow(m, -1, n); pp = (m * qq - 1) // n; cand.add(pp * n)
    best = None
    for a in cand:
        if a < amin: continue
        num, den = m * a, n * (a + 1); g = gcd(num, den); num //= g; den //= g
        key = (max(num, den), a)
        if best is None or key < best[0]: best = (key, num, den, a)
    return best[1], best[2], best[3]
def orbit_par(m, n):
    r0, H0, digs = F(m, n), max(m, n), []
    while m != n: m, n, a = T_par(m, n); digs.append(a)
    assert prod(1 + F(1, a) for a in digs) == r0 and len(digs) <= 2 * log2(H0) and max(digs) <= H0 ** 3
    return len(digs)
random.seed(20261125)
for b in (8, 16, 24, 32, 40):
    DH, DP = [], []
    while len(DH) < 200:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        DH.append(depth_h(m, n)[0]); DP.append(orbit_par(m, n))
    print(f"b={b:2d}  T_h mean={statistics.mean(DH):5.2f} max={max(DH):3d}  T_par mean={statistics.mean(DP):5.2f} max={max(DP):3d}"
          f"  ratio={statistics.mean(DP)/statistics.mean(DH):.2f}  T_par/b={statistics.mean(DP)/b:.2f}", flush=True)
S = list(csv.reader(open(here + '/../data/96_samples.csv'))); L = list(csv.reader(open(here + '/../data/96_shortest.csv')))
for grp in ("all64", "b6", "b8", "b10", "b12"):
    X = [(int(l[2]), orbit_par(int(s[1]), int(s[2])), int(s[4]), int(s[3])) for s, l in zip(S, L) if s[0] == grp and int(l[2]) >= 0]
    e = statistics.mean(x[0] for x in X)
    print(f"{grp:6s} ell={e:.2f}  T_par/ell={statistics.mean(x[1] for x in X)/e:.2f}  T_h/ell={statistics.mean(x[2] for x in X)/e:.2f}"
          f"  T2/ell={statistics.mean(x[3] for x in X)/e:.2f}  T_par==ell: {100*sum(x[1]==x[0] for x in X)/len(X):.0f}%")
