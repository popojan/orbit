#!/usr/bin/env python3
"""The binomial face of S_2 (Guo et al., arXiv:2606.22997; OEIS A080170 = A051283 - 1).

D_Q(n) = gcd_{2 <= q <= Q} C(q(n-1), n-1).   Guo et al.:  D_n(n) = 1  <=>  ppart(n)^2 < n,
and p | D_n(n)  <=>  p^a || n with p^(2a) >= n.

For a prime p let tau_p(n) = least q >= 2 with p not dividing C(q(n-1), n-1)
(Kummer: no carry when adding (n-1) and (q-1)(n-1) in base p).  Then p | D_Q(n) <=> tau_p(n) > Q.

 (a) sanity: reproduce the theorem for 3 <= n <= N1
 (b) the truncated family q <= floor(n^(2/3)) + 1 does not characterise n^3 | lcm(1..n):
     hand-derived counterexample n = 420 (prime 421 = n + 1 survives until q = 211)
 (c) exploratory: tau_p(n) for p | n, as a function of A = p^a and b = n/A

Usage: python3 03_binomial_gcd.py [N1]      (default 600)
"""
import sys
from math import comb, gcd, isqrt

N1 = int(sys.argv[1]) if len(sys.argv) > 1 else 600


def primes_upto(m):
    s = bytearray([1]) * (m + 1)
    s[0:2] = b"\0\0"
    for i in range(2, isqrt(m) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(2, m + 1) if s[i]]


def no_carry(x, y, p):
    while x and y:
        if x % p + y % p >= p:
            return False
        x //= p
        y //= p
    return True


def tau(p, n, cap):
    """least q in [2, cap] with p not dividing C(q(n-1), n-1); cap+1 if none."""
    K = n - 1
    y = K
    for q in range(2, cap + 1):
        if no_carry(K, y, p):
            return q
        y += K
    return cap + 1


def components(n):
    out, m, p = [], n, 2
    while p * p <= m:
        if m % p == 0:
            A = 1
            while m % p == 0:
                m //= p
                A *= p
            out.append((p, A))
        p += 1
    if m > 1:
        out.append((m, m))
    return out


def main():
    # direct check of the Kummer test against true binomials
    for n in range(3, 60):
        for p in (2, 3, 5, 7, 11, 61):
            for q in range(2, 12):
                assert (comb(q * (n - 1), n - 1) % p != 0) == no_carry(n - 1, (q - 1) * (n - 1), p)

    PR = primes_upto(2 * N1)
    print("== (a) Guo et al. for 3 <= n <= %d" % N1)
    bad_thm = bad_l4 = bad_l9 = 0
    for n in range(3, N1 + 1):
        comp = dict(components(n))
        ppart = max(comp.values())
        surv = []
        for p in PR:
            if p > 2 * (n - 1):
                break                      # C(2K, K) has no prime factor above 2K
            t = tau(p, n, n)
            if t > n:
                surv.append(p)
            if p not in comp and t > n:
                bad_l4 += 1
            if p in comp and (t > n) != (comp[p] ** 2 >= n):
                bad_l9 += 1
        if (not surv) != (ppart * ppart < n):
            bad_thm += 1
    print("   violations: theorem %d, Lemma 4 (p not dividing n) %d, Lemma 9 (p | n) %d"
          % (bad_thm, bad_l4, bad_l9))

    print("== (b) truncation to q <= floor(n^(2/3)) + 1 at n = 420 (420^3 | lcm(1..420))")
    n = 420
    Q3 = 2
    while Q3 ** 3 <= n * n:
        Q3 += 1                            # Q3 = floor(n^(2/3)) + 1
    g = 0
    for q in range(2, Q3 + 1):
        g = gcd(g, comb(q * (n - 1), n - 1))
    print("   Q3 = %d,  gcd_{2<=q<=Q3} C(419q, 419) = %d,  tau_421(420) = %d"
          % (Q3, g, tau(421, 420, 10 ** 4)))
    for m in (840, 1260, 1386, 1540):
        Qm = 2
        while Qm ** 3 <= m * m:
            Qm += 1
        s = [p for p in primes_upto(2 * m) if tau(p, m, Qm) > Qm]
        print("   n = %d: primes dividing the truncated gcd (q <= %d): %s" % (m, Qm, s[:12]))

    print("== (c) tau_p(n) for p^a || n:  n  p  A  b  tau   (tau-1)/A   [only b > A, n <= 400]")
    seen = {}
    rows = []
    for n in range(6, 401):
        for p, A in components(n):
            b = n // A
            if b > A:
                t = tau(p, n, n)
                rows.append((n, p, A, b, t, (t - 1) // A))
                seen.setdefault((p, A), set()).add((t - 1) // A)
    for r in rows[:40]:
        print("   %4d %3d %4d %4d %5d %4d" % r)
    multi = {key: sorted(v) for key, v in seen.items() if len(v) > 1}
    print("   components A = p^a whose first witness t = (tau-1)/A takes several values:")
    for key in sorted(multi)[:12]:
        print("     p^a = %d: t in %s" % (key[1], multi[key][:15]))
    # is t = first witness a function of (A, b mod something)?  print for A = 4, 8, 9
    for A, p in ((4, 2), (8, 2), (9, 3), (5, 5), (7, 7)):
        ts = [(b, (tau(p, A * b, A * b) - 1) // A) for b in range(A + 1, A + 40) if b % p]
        print("   A = %d:  (b, t):" % A, ts[:22])

    post_hoc()


def post_hoc():
    """(d) Added after the first run (not pre-registered): the canonical witness.
    For p^a || n, A = p^a, b = n/A:  q = 1 + A t with t = b (mod A) makes q(n-1) = -1 (mod A^2).
    If b < A the least such q is n + 1, one step outside Guo's range 2 <= q <= n."""
    print("== (d) post hoc: canonical witness q = 1 + A*(b mod A)")
    bad1 = bad2 = cnt_b_small = 0
    stat = [0, 0]
    for n in range(3, 1201):
        for p, A in components(n):
            b = n // A
            if b < A:
                cnt_b_small += 1
                if tau(p, n, n + 1) != n + 1:
                    bad1 += 1
            else:
                t = tau(p, n, n)
                stat[0] += 1
                stat[1] += (t == 1 + A * (b % A))
                if t > 1 + A * (b % A) and no_carry(n - 1, A * (b % A) * (n - 1), p):
                    bad2 += 1
    print("   components with b < A: %d, tau != n+1 in %d of them" % (cnt_b_small, bad1))
    print("   components with b > A: %d, first witness is the canonical one in %d (%.1f%%)"
          % (stat[0], stat[1], 100 * stat[1] / stat[0]))
    # direct gcds with true binomials: range q <= n (Guo) and q <= n+1 (one more)
    worst = 0
    for n in range(3, 161):
        g = 0
        for q in range(2, n + 1):
            g = gcd(g, comb(q * (n - 1), n - 1))
        g1 = gcd(g, comb((n + 1) * (n - 1), n - 1))
        comp = components(n)
        rad = 1
        for p, A in comp:
            if A * A >= n:
                rad *= p
        assert all(g % p == 0 for p, A in comp if A * A >= n) and g1 == 1, n
        x = g
        for p, A in comp:
            while x % p == 0:
                x //= p
        assert x == 1                       # Lemma 4
        worst = max(worst, g // rad)
    print("   direct binomials, 3 <= n <= 160: gcd over q <= n has exactly the binding primes;")
    print("   gcd over q <= n+1 is 1 for every n; max of D/rad(D): %d" % worst)
    ex = []
    for n in (4, 8, 9, 12, 16, 18, 24, 25, 27, 36, 48, 72, 100, 144):
        g = 0
        for q in range(2, n + 1):
            g = gcd(g, comb(q * (n - 1), n - 1))
        ex.append((n, g))
    print("   D(n-1) for some n:", ex)


if __name__ == "__main__":
    main()
