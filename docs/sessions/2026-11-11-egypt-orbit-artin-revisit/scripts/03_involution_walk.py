# Independent of the parametrization lemma: walk the orbit with sigma(x)=(1-x)/(1+x), kappa(x)=1-x.
# <sigma,kappa> is infinite dihedral, so the orbit is the two alternating words from x.
from fractions import Fraction as F
def tail(p, q):
    n = -1
    while q: p, q = q, p % q; n += 1
    return n
odd = lambda n: n // (n & -n)
sig = lambda x: (1 - x) / (1 + x)
kap = lambda x: 1 - x
def walk(x, steps=400):
    seen = {x}
    for first in (0, 1):
        y = x
        for i in range(steps):
            y = sig(y) if (i + first) % 2 == 0 else kap(y)
            seen.add(y)
    return seen
cases = [(73,205),(105,127),(127,205),(127,219),(165,257),(165,259),(205,241),(219,257),
         (305,377),(75025,1449),(7,19),(3,5)]
for A, B in cases:
    x = F(A, A + B)
    orb = walk(x)
    sigs = {frozenset((odd(y.numerator), odd(y.denominator - y.numerator))) for y in orb}
    best = min(orb, key=lambda y: (tail(y.numerator, y.denominator), y.denominator))
    L = tail(best.numerator, best.denominator)
    print(f"{{{A},{B}}}: {len(orb)} orbit elements, signatures {[sorted(s) for s in sigs]}, "
          f"min tail {L}, T_min {(L+1)//2}, at {best}")
