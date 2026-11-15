#!/usr/bin/env python3
"""Post hoc (not pre-registered): the exact value of the Guo et al. gcd.

Observation from script 03(d):   D(n-1) := gcd_{2 <= q <= n} C(q(n-1), n-1)  =  n^2 / gcd(n^2, lcm(1..n)),
i.e. v_p(D(n-1)) = max(0, 2a - floor(log_p n)) for p^a || n: the gcd is the denominator of
lcm(1..n)/n^2.   Tested here (a) with true binomials, (b) with Kummer carry counts.

Usage: python3 05_binomial_gcd_value.py [N_direct] [N_kummer]     (defaults 200, 3000)
"""
import sys
from math import comb, gcd, lcm

ND = int(sys.argv[1]) if len(sys.argv) > 1 else 200
NK = int(sys.argv[2]) if len(sys.argv) > 2 else 3000


def components(n):
    out, m, p = [], n, 2
    while p * p <= m:
        if m % p == 0:
            a = 0
            while m % p == 0:
                m //= p
                a += 1
            out.append((p, a))
        p += 1
    if m > 1:
        out.append((m, 1))
    return out


def carries(x, y, p):
    """number of carries when adding x and y in base p = v_p(C(x+y, x))  (Kummer)."""
    c = cnt = 0
    while x or y or c:
        c = 1 if x % p + y % p + c >= p else 0
        cnt += c
        x //= p
        y //= p
    return cnt


def v_lcm(n, p):
    e, P = 0, p
    while P <= n:
        e += 1
        P *= p
    return e


bad, seq, Ln = 0, [], 2
for n in range(3, ND + 1):
    Ln = lcm(Ln, n)
    g = 0
    for q in range(2, n + 1):
        g = gcd(g, comb(q * (n - 1), n - 1))
    bad += g != n * n // gcd(n * n, Ln)
    seq.append(g)
print("true binomials, 3 <= n <= %d: mismatches with n^2/gcd(n^2, lcm(1..n)): %d" % (ND, bad))
print("D(k), k = 2..61:", seq[:60])

bad = tot = 0
for n in range(3, NK + 1):
    K = n - 1
    for p, a in components(n):
        pred = max(0, 2 * a - v_lcm(n, p))
        if pred == 0:
            continue                         # Guo et al.: p does not divide D
        tot += 1
        v = min(carries(K, (q - 1) * K, p) for q in range(2, n + 1))
        if v != pred:
            bad += 1
            print("   MISMATCH n=%d p=%d a=%d: min carries %d, predicted %d" % (n, p, a, v, pred))
print("Kummer, 3 <= n <= %d: %d binding components, mismatches: %d" % (NK, tot, bad))
