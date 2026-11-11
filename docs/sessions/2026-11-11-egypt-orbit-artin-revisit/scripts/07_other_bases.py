# The rotated-block lemma for repunits in base g: R(n) = (g^n - 1)/(g - 1), rho_j = g^j R(c) mod R(a).
from math import gcd
def tail(p, q):
    n = -1
    while q: p, q = q, p % q; n += 1
    return n
for g in (2, 3, 5, 10):
    R = lambda n: (g**n - 1) // (g - 1)
    n = 0
    for a in range(2, 48):
        for c in range(1, a):
            if gcd(a, c) != 1: continue
            l = tail(c, a)
            for j in range(a):
                f = tail(g**j * R(c) % R(a), R(a))
                assert f >= l and (j or f == l), (g, a, c, j)
                n += 1
    print(f"base {g}: len >= l(c/a) on all {n} states with a < 48, equality at j = 0")
