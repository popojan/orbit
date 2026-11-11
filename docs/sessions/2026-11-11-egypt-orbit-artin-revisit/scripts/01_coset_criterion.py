# Exact T_min for <sigma,kappa>-orbits via the coset criterion; H0-H3 of the session README.
from math import gcd, log
from itertools import combinations
import sys, random

def cf_tail_len(p, q):
    """number of partial quotients after a_0 in the canonical CF of p/q"""
    n = -1
    while q:
        p, q = q, p % q
        n += 1
    return n

def T(p, q):                      # tuple count of p/q in (0,1)
    return (cf_tail_len(p, q) + 1) // 2

def ord2(N):
    if N == 1: return 1
    k, x = 1, 2 % N
    while x != 1:
        x = x * 2 % N; k += 1
    return k

def tmin_coset(A, B, cap=4):
    """min tail length over the orbit, capped: returns (min tail, witness (p,q))"""
    best = (10**9, None)
    for X, Y in ((A, B), (B, A)):
        o = ord2(X)
        # alpha = 0: x = X/(X + 2^b Y), tail depends on b mod ord_X(2)
        t = Y
        for b in range(o + 1):
            p, q = X, X + t
            L = cf_tail_len(p, q)
            if L < best[0]: best = (L, (p, q))
            t *= 2
        # beta = 0, alpha >= 1: x = 2^a X/(2^a X + Y); periodic in a once 2^a X > Y
        oy = ord2(Y)
        t = 2 * X; a = 1
        lim = oy + max(0, (Y // X).bit_length()) + 2
        while a <= lim:
            p, q = t, t + Y
            L = cf_tail_len(p, q)
            if L < best[0]: best = (L, (p, q))
            t *= 2; a += 1
    return best

def tmin_brute(A, B, amax=40):
    best = 10**9
    for X, Y in ((A, B), (B, A)):
        for a in range(amax):
            for b in range(amax):
                if min(a, b): continue
                best = min(best, cf_tail_len(X << a, (X << a) + (Y << b)))
    return best

Tm = lambda A, B: (tmin_coset(A, B)[0] + 1) // 2

print("== H0: validation")
bad = 0
for A in range(1, 61, 2):
    for B in range(A + 2, 61, 2):
        if gcd(A, B) == 1 and tmin_coset(A, B)[0] != tmin_brute(A, B): bad += 1
print("mismatches coset vs brute (pairs <= 60, alpha,beta < 40):", bad)
for (p, q) in ((610, 987), (75025, 121393)):
    odd = lambda n: n // (n & -n)
    A, B = odd(p), odd(q - p)
    L, w = tmin_coset(A, B)
    print(f"  {p}/{q}: signature {{{A},{B}}}  canonical T={T(p,q)}  min tail={L} T_min={(L+1)//2} witness {w[0]}/{w[1]}")

def hard_fraction(N, include_one):
    lo = 1 if include_one else 3
    tot = hard = h3 = 0
    for A in range(lo, N + 1, 2):
        for B in range(A + 2, N + 1, 2):
            if gcd(A, B) != 1: continue
            tot += 1
            t = Tm(A, B)
            hard += t >= 2; h3 += t >= 3
    return tot, hard, h3

print("== H0/H1: hard fraction (T_min >= 2) among coprime odd A < B <= N")
for N in (30, 50, 100, 300, 1000, 3000):
    for inc in (True, False):
        tot, hard, h3 = hard_fraction(N, inc)
        print(f"  N={N:5d} include A=1: {inc!s:5}  pairs={tot:8d}  hard={100*hard/tot:6.2f}%  T_min>=3: {h3}")
    sys.stdout.flush()

print("== H3: |S_3(N)| = #{r coprime to N, 0<r<N, len(r/N) <= 3}")
random.seed(304)
for lo in (10**3, 10**4, 10**5, 10**6):
    rs = []
    for _ in range(12):
        N = random.randrange(lo, 2 * lo) | 1
        s = sum(1 for r in range(1, N) if gcd(r, N) == 1 and cf_tail_len(r, N) <= 3)
        rs.append(s / log(N) ** 2)
    print(f"  N~{lo:8d}: |S3|/log^2 N  min {min(rs):.2f}  mean {sum(rs)/len(rs):.2f}  max {max(rs):.2f}")
    sys.stdout.flush()
