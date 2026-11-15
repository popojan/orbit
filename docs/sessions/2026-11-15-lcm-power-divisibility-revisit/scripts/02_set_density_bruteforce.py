#!/usr/bin/env python3
"""Brute-force side of the session: the set S_k = {n : n^k | lcm(1..n)} = {n : ppart(n)^k < n}.

 - H1: brute-force b(k) and s(k) (squarefree) for k <= 5 from a sieve of ppart(n) up to X
 - H5: counting function of S_k against the Dickman value rho(k), and against plain
       n^(1/k)-smooth numbers (largest prime factor instead of largest prime-power component)
 - records of K(n) = max{k : n^k | lcm(1..n)} (OEIS A346418)

Usage: python3 02_set_density_bruteforce.py [X]     (default 10^7)
"""
import sys
from math import log

import numpy as np
from scipy.integrate import quad

X = int(float(sys.argv[1])) if len(sys.argv) > 1 else 10 ** 7

is_p = np.ones(X + 1, dtype=bool)
is_p[:2] = False
for i in range(2, int(X ** 0.5) + 1):
    if is_p[i]:
        is_p[i * i::i] = False
primes = np.nonzero(is_p)[0]

ppart = np.ones(X + 1, dtype=np.int64)     # largest prime-power component (A034699)
gpf = np.ones(X + 1, dtype=np.int64)       # largest prime factor
sqfree = np.ones(X + 1, dtype=bool)
for q in primes.tolist():
    gpf[q::q] = q                           # ascending q, so the last write is the largest
    Q = q
    while Q <= X:
        np.maximum(ppart[Q::Q], Q, out=ppart[Q::Q])
        Q *= q
    if q * q <= X:
        sqfree[q * q::q * q] = False

n = np.arange(X + 1, dtype=np.int64)
K = np.zeros(X + 1, dtype=np.int64)        # K(n) = max k with ppart(n)^k <= n
pw = ppart.copy()
alive = n >= 2
while True:
    alive = alive & (pw <= n)
    if not alive.any():
        break
    K[alive] += 1
    pw = np.where(alive, pw * ppart, pw)
# n = ppart^k only for prime powers with k = 1, so K >= k <=> ppart^k < n for k >= 2

print("== K(n) records (first n with K(n) >= k), all n / squarefree n, n <= %d" % X)
for k in range(2, 8):
    hit = np.nonzero(K >= k)[0]
    hs = np.nonzero((K >= k) & sqfree)[0]
    print("   k=%d   b(k) = %s   s(k) = %s" % (k, hit[0] if len(hit) else "> X",
                                             hs[0] if len(hs) else "> X"))
print("   first terms of S_2:", np.nonzero(K >= 2)[0][:20].tolist())


def rho(u):
    """Dickman function on [1, 3]."""
    if u <= 2:
        return 1 - log(u)
    return 1 - log(u) + quad(lambda t: log(t - 1) / t, 2, u)[0]


print("== H5: counting function.  x   #S_k/x   #{gpf^k <= n}/x   difference/x^(1-1/(2k))")
for k in (2, 3):
    print("   k = %d,  Dickman rho(%d) = %.6f" % (k, k, rho(k)))
    inS = K >= k
    smooth = np.zeros(X + 1, dtype=bool)
    smooth[2:] = gpf[2:].astype(np.float64) ** k <= n[2:]   # float: no int64 overflow
    cS = np.cumsum(inS)
    cs = np.cumsum(smooth)
    e = 3
    while 10 ** e <= X:
        x = 10 ** e
        print("   %9d  %.5f  %.5f  %.4f" % (x, cS[x] / x, cs[x] / x,
                                           (cs[x] - cS[x]) / x ** (1 - 1 / (2 * k))))
        e += 1
    assert not (inS & ~smooth).any()        # S_k is contained in the smooth numbers
