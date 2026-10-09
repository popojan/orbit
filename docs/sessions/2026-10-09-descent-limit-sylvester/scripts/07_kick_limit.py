"""Run 07: the min-h limit rule as a scan over terms T (no divisor list), for large moduli.
Remainder R - eps; term T reachable iff G = gcd(T, M) > T - 1/R; value (T R - 1)/G; ties: larger T/G."""
import math, sys
from fractions import Fraction as F
from sympy import prime, primerange, factorint

SYL = [2]
while len(SYL) < 12:
    SYL.append(SYL[-1] ** 2 - SYL[-1] + 1)

def limit_scan(M, steps, gens=None, cap=2_000_000):
    """Remainder u/v - eps. Term T = z d with d | M, z = ceil(v/(u d)) (+1 if exact), i.e. T > v/u and
    d >= T - v/u; normalised residue (T u - v)/(v d). If gens (the prime generators of M) are given and
    2^len <= 65536, enumerate divisors; otherwise scan T upward with G = gcd(T, M) as the best d."""
    u, v, out = 1, 1, []
    divs = None
    if gens is not None and len(gens) <= 16:
        divs = [1]
        for g in gens:
            divs += [d * g for d in divs]
    for _ in range(steps):
        if u == 1 and v % M == 0:
            T = v + 1                        # lock-in (proved): every d | M ties at 1/m, d = 1 wins
        elif divs is not None:
            best = None
            for d in divs:
                z = -(-v // (u * d))
                if z * u * d == v:
                    z += 1
                key = (F(z * d * u - v, d), -z, -d)
                if best is None or key < best[0]:
                    best = (key, z * d)
            T = best[1]
        else:
            T, best, scanned = v // u + 1, None, 0
            while True:
                # (T u - v)/G >= (T u - v)/min(T, M): stop once that exceeds the best value
                if best is not None and F(T * u - v, min(T, M)) > best[0][0]:
                    break
                scanned += 1
                if scanned > cap:
                    return out, None
                G = math.gcd(T, M)
                if G * u >= T * u - v:       # d = G satisfies d >= T - v/u
                    key = (F(T * u - v, G), -(T // G))
                    if best is None or key < best[0]:
                        best = (key, T)
                T += 1
            T = best[1]
        out.append(T)
        u, v = u * T - v, v * T
        g = math.gcd(u, v); u //= g; v //= g
    return out, (u, v)

def agree(seq):
    k = 0
    while k < len(seq) and seq[k] == SYL[k]:
        k += 1
    return k

def rate(seq):
    # D_N ~ E^(2^N) with 1-based N; E for Sylvester: 1.2640847353
    N = len(seq)
    return math.log(seq[-1]) / 2 ** N

if __name__ == "__main__":
    lnE = math.log(1.2640847353053011)
    # H11
    pk = lambda K: math.prod(int(prime(i)) for i in range(1, K + 1))
    ref = {"p8#": [2, 3, 7, 44, 935, 78546, 1028167141, 1057127668803946741, 1117518908150866910608262669560574341],
           "12!": [2, 3, 7, 44, 945, 41600, 87091200, 12454041601, 155103152186984601601],
           "53#": [2, 3, 7, 43, 1833, 122655, 315491000, 2546233327458184, 15103821525005386115267]}
    for name, M in [("p8#", pk(8)), ("12!", math.factorial(12)), ("53#", pk(16))]:
        print(f"H11 {name}: scan == exhaustive: {limit_scan(M, 9)[0] == ref[name]}", flush=True)
    print(f"H11 53# divisor path == exhaustive: {limit_scan(pk(16), 9, [int(prime(i)) for i in range(1, 17)])[0] == ref['53#']}", flush=True)
    # H12, H15
    for K in [4, 8, 13, 14, 16, 20, 33, 34, 50, 100, 1000]:
        M = pk(K)
        seq, R = limit_scan(M, 12, [int(prime(i)) for i in range(1, K + 1)])
        j = agree(seq)
        locked = R is not None and R[0] == 1 and R[1] % M == 0
        print(f"H12 K={K:5d} (p_K={int(prime(K))}): Sylvester prefix {j}, next {seq[j] if j < len(seq) else '-'} "
              f"vs s={SYL[j]}; terms computed {len(seq)}; locked: {locked}; ln E_M/ln E at N={len(seq)}: {rate(seq) / lnE:.3f}", flush=True)
    # H13
    for N in [50, 139, 10**4]:
        M = math.lcm(*range(1, N + 1))
        seq, R = limit_scan(M, 10)
        j = agree(seq)
        print(f"H13 lcm(1..{N}): Sylvester prefix {j}, next {seq[j] if j < len(seq) else '-'} vs s={SYL[j]}", flush=True)
    # H14
    for i, s in enumerate(SYL[:9]):
        f = factorint(s)
        print(f"H14 s_{i} = {s}: squarefree {all(e == 1 for e in f.values())}  {f}", flush=True)

# H15 at a common index N = 7 (large K can only be scanned while T <~ M)
if __name__ == "__main__":
    for K in [4, 8, 13, 14, 16, 20, 33, 34, 50, 100, 1000]:
        seq, _ = limit_scan(pk(K), 7, [int(prime(i)) for i in range(1, K + 1)])
        print(f"H15 K={K:5d}: ln D_7 / 2^7 / ln E = {math.log(seq[6]) / 2**7 / lnE:.3f}   (Sylvester: {math.log(SYL[6]) / 2**7 / lnE:.3f})", flush=True)
