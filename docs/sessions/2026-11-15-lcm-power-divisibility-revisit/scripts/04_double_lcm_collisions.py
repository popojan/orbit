#!/usr/bin/env python3
"""When is lcm(1..m) = lcm(1..prevprime(m))?  (the Psi∘Psi note of 2026-07-14)

It fails exactly when a proper prime power x = r^e (e >= 2) lies in (prevprime(m), m],
i.e. when there is no prime in (x, m].  Three families of m:

  m = p(p-1)   squares can only collide if there is no prime in (r^2, r^2 + r]
               (an Oppermann-type statement), so collisions come from odd e >= 3
  m = lcm(1..n), n# and n!   exponentially large, expectation sum ~ m^(-1/2)

Cramér-model expectation for a collision at x:  exp(-(m - x)/ln x).

Usage: python3 04_double_lcm_collisions.py [PMAX]     (default 10^9: p <= PMAX, x <= ~10^18)
"""
import sys
from math import exp, isqrt, log

from sympy import integer_nthroot, isprime, nextprime, prevprime, primerange

PMAX = int(float(sys.argv[1])) if len(sys.argv) > 1 else 10 ** 9
XMAX = PMAX * (PMAX - 1)
SKIP = 10 ** 5            # far above every prime gap below 10^18 (those are < 2000)


def m_of(x):
    """least m = p(p-1) >= x, with p."""
    p = (1 + isqrt(1 + 4 * x)) // 2
    while p * (p - 1) < x:
        p += 1
    while (p - 1) * (p - 2) >= x:
        p -= 1
    return p, p * (p - 1)


print("== m = p(p-1), 3 <= p <= %.0e" % PMAX)
hits, expect, tested = [], {}, 0
RMAX = integer_nthroot(XMAX, 3)[0]      # all odd exponents; squares only for r <= RMAX
for r in primerange(2, RMAX + 1):
    x, e = r * r, 2
    while x <= XMAX:
        p, m = m_of(x)
        d = m - x
        cls = "square" if e % 2 == 0 else "odd e"
        expect[cls] = expect.get(cls, 0.0) + exp(-d / log(x))
        if p >= 3 and d <= SKIP:
            tested += 1
            if nextprime(x) > m:
                hits.append((p, m, r, e, d))
        x *= r
        e += 1
print("   prime powers needing a real test (window <= %d): %d" % (SKIP, tested))
print("   collisions (p, m, r, e, m - r^e):")
for h in hits:
    print("    ", h)
print("   Cramér expectation: odd exponents %.3f, even exponents (r <= %d) %.3g"
      % (expect.get("odd e", 0), RMAX, expect.get("square", 0)))
print("   observed %d, of which base r > 100: %d" % (len(hits), sum(h[2] > 100 for h in hits)))

print("== Oppermann-type check behind the square case: prime in (r^2, r^2 + r] for prime r <= 10^6")
bad = [r for r in primerange(2, 10 ** 6) if nextprime(r * r) > r * r + r]
print("   exceptions:", bad)

print("== m = lcm(1..n), n a prime power: direct check and heuristic tail sum_{n} m^(-1/2)")
L, n, found, tail = 1, 1, [], {}
NMAX = 200
vals = []
for n in range(2, NMAX + 1):
    f = None
    for q in primerange(2, n + 1):
        if n % q == 0:
            t = n
            while t % q == 0:
                t //= q
            f = q if t == 1 else None
            break
    if f is None:
        continue
    L *= f
    vals.append((n, L))
for n, m in vals:
    if n < 3:
        continue
    q = prevprime(m)
    for e in range(2, m.bit_length() + 1):
        r, exact = integer_nthroot(m, e)
        if r < 2:
            break
        if r ** e > q and isprime(r):
            found.append((n, r, e))
print("   collisions for 3 <= n <= %d: %s" % (NMAX, found))
for n0 in (3, 10, 20, 50, 100):
    print("   expected number of collisions with n >= %3d (within n <= %d): %.3g"
          % (n0, NMAX, sum(m ** -0.5 for n, m in vals if n >= n0)))

# ---- added after the first run (not pre-registered): the other two families of the note
def collisions(ms):
    out = []
    for label, m in ms:
        q = prevprime(m)
        for e in range(2, m.bit_length() + 1):
            r, _ = integer_nthroot(m, e)
            if r < 2:
                break
            if r ** e > q and isprime(r):
                out.append((label, r, e))
    return out


prim, P = [], 1
for q in primerange(2, 200):
    P *= q
    if q >= 3:
        prim.append((q, P))
fact, F = [], 1
for n in range(2, 81):
    F *= n
    if n >= 4:
        fact.append((n, F))
for name, ms, cuts in (("p#, 3 <= p < 200", prim, (3, 11, 23)), ("n!, 4 <= n <= 80", fact, (4, 10, 15))):
    print("== m = %s: collisions %s" % (name, collisions(ms)))
    for c in cuts:
        print("   expected number of collisions from %d on: %.3g" % (c, sum(m ** -0.5 for l, m in ms if l >= c)))
