"""Beatty staircase S(x) = floor(x/alpha), alpha > 1 (convention of beatty-ballot.tex).
Ballot hits = numerators p of convergents and semi-convergents of alpha (Theorem 1 there).
Compared with (i) record points of the fractional part {x/alpha} and (ii) the incremental
digital-straight-segment recogniser of Debled-Rennesson & Reveilles (1995) run on the points (x, S(x)).
Pre-registered: record minima = direct hits, record maxima = shadow hits; recogniser slope changes
are a proper subsequence of the hits.  Outcome: see README.md, R3."""
from decimal import Decimal, getcontext
from fractions import Fraction
getcontext().prec = 80

def cf(alpha, n):
    a, x = [], alpha
    for _ in range(n):
        q = int(x); a.append(q); f = x - q
        if f == 0: break
        x = 1 / f
    return a

def semiconvergents(a, pmax):
    p0, q0, p1, q1 = 1, 0, a[0], 1
    out = [(p1, q1)]
    for k in range(1, len(a)):
        for m in range(1, a[k]): out.append((p0 + m*p1, q0 + m*q1))
        p0, q0, p1, q1 = p1, q1, a[k]*p1 + p0, a[k]*q1 + q0
        out.append((p1, q1))
    return sorted(set((p, q) for p, q in out if 0 < p <= pmax))

def records(alpha, N):
    lo = hi = None; rmin, rmax = [], []
    for x in range(1, N + 1):
        f = x / alpha; f -= int(f)
        if lo is None or f < lo: lo = f; rmin.append(x)
        if hi is None or f > hi: hi = f; rmax.append(x)
    return rmin, rmax

def dr95(points):
    """First-octant naive DSS: mu <= a x - b y < mu + b.  Returns slope changes and the
    positions registered as upper / lower leaning points of the current characteristics."""
    (x0, y0), (x1, y1) = points[0], points[1]
    a, b = y1 - y0, x1 - x0; mu = a*x0 - b*y0
    Uf = Ul = (x0, y0); Lf = Ll = (x0, y0)
    upd, upreg, lowreg = [], [], []
    for (x, y) in points[2:]:
        r = a*x - b*y
        if mu <= r < mu + b:
            if r == mu: Ul = (x, y); upreg.append(x)
            if r == mu + b - 1: Ll = (x, y); lowreg.append(x)
        elif r == mu - 1:                      # weakly exterior above
            Ul = (x, y); Lf = Ll; a, b = y - Uf[1], x - Uf[0]; mu = a*x - b*y; upd.append((x, 'upper', a, b))
        elif r == mu + b:                      # weakly exterior below
            Ll = (x, y); Uf = Ul; a, b = y - Lf[1], x - Lf[0]; mu = a*x - b*y - b + 1; upd.append((x, 'lower', a, b))
        else:
            raise ValueError(f'not a DSS at {(x, y)}')
    for (x, y) in points: assert mu <= a*x - b*y < mu + b
    return upd, set(upreg), set(lowreg)

N = 3000
alphas = {'phi': (1 + Decimal(5).sqrt()) / 2, 'sqrt2': Decimal(2).sqrt(), 'e': Decimal(1).exp(),
          'sqrt3+1': Decimal(3).sqrt() + 1, 'e^2': Decimal(1).exp() ** 2,
          'pi': Decimal('3.14159265358979323846264338327950288419716939937510582097494459230781640628620899')}
print('alpha    a0 hits | recmin\\{1}==direct recmax\\{1..a0-1}==shadow | slope changes==direct kinds | shadow\\{init}==lower-reg\\{1..a0-1} | new slope = the hit')
for name, al in alphas.items():
    a = cf(al, 40); a0 = a[0]
    hits = semiconvergents(a, N); hit_p = {p for p, q in hits}
    direct = {p for p, q in hits if Fraction(p, q) > Fraction(al)}; shadow = hit_p - direct
    rmin, rmax = records(al, N)
    rmin = set(rmin) - {1}; rmax = set(rmax) - set(range(1, a0))
    pts = [(x, int(x / al)) for x in range(0, N + 1)]
    upd, upreg, lowreg = dr95(pts)
    updx = {x for x, *_ in upd}; kinds = {k for _, k, *_ in upd}
    slope_is_hit = all((b, a_) in set(hits) and b == x for x, _, a_, b in upd)
    print(f'{name:8} {a0:2} {len(hit_p):4} | {str(rmin == direct):5} {str(rmax == shadow):5} | '
          f'{str(updx == direct):5} {kinds} | {str(shadow - {1} == lowreg - set(range(1, a0))):5} | {slope_is_hit}')
