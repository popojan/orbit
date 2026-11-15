from core import *
from math import gcd
mp.dps = 50
def eps_exact(r):
    p, q = r.numerator, r.denominator
    bb = w(q, p)
    terms = []
    m = 2
    while True:
        t = w(m*q, m*p)
        terms.append(t)
        if t < mpf(10)**(-40) * terms[0] or t == 0: break
        m += 1
    rest = sum(terms)
    lam = bb + rest
    # e^lam - 1 - lam without cancellation
    e2 = sum(lam**k / mp.factorial(k) for k in range(2, 40))
    return rest / bb + e2 / bb
for lo, hi in [(1.3, 2.0), (2, 5), (5, 40)]:
    mx = 0; arg = None
    for q in list(range(1, 80)) + [100, 150, 200, 300, 400, 800]:
        ps = set()
        for xx in [lo, (lo + hi) / 2, hi * 0.999]:
            p = int(xx * q)
            for pp in (p, p + 1):
                if pp > q and gcd(pp, q) == 1 and lo <= pp / q <= hi: ps.add(pp)
        for p in ps:
            r = Fraction(p, q)
            eps = eps_exact(r)
            ratio = eps / (2 ** mpf(-1.5) * mu(r) ** q) - 1
            if abs(ratio * q) > mx:
                mx = abs(ratio * q); arg = (p, q, float(ratio))
    print('slopes in [%g,%g]: max |ratio-1|*q = %.4f at %s' % (lo, hi, mx, arg), flush=True)
for (p,q) in [(1999,400),(2001,400),(355,113),(1393,985),(3363,2378)]:
    r=Fraction(p,q); eps=eps_exact(r); ratio = eps / (2 ** mpf(-1.5) * mu(r) ** q) - 1
    print(p,q,'eps=%.5e (ratio-1)*q=%.5f'%(eps, ratio*q))
