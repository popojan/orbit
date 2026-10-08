# 30: H23 -- break-even between the recurrence and a single Chebyshev polynomial on [-a, a] at precision 2^-b,
#     cost = number of multiplications. Chebyshev: smallest degree d with tail sum sqrt2 |J_k(a)| < 2^-b (Clenshaw,
#     d multiplications); linear seed: (8/3) a^3 4^-m <= 2^-b, 2(m-1) multiplications; optimised seed: Taylor of
#     degree n at a/2^s, error 2^s t^(n+1)/(n+1)!, n + 2s multiplications. Then the Debye asymptotics of J_d(a).
import mpmath as mp, math
mp.mp.dps = 60
def cheb_deg(a, b):
    eps = mp.mpf(2)**(-b); a = mp.mpf(a)
    d = int(a) + 2*int(b) + 50                     # start high, walk the tail down
    tail = mp.mpf(0); k = d + 60
    while k > d: tail += mp.sqrt(2)*abs(mp.besselj(k, a)); k -= 1
    while d > 0 and tail + mp.sqrt(2)*abs(mp.besselj(d, a)) < eps:
        tail += mp.sqrt(2)*abs(mp.besselj(d, a)); d -= 1
    return d
def rec_cost(a, b):                                 # linear seed: (8/3) a^3 4^-m <= 2^-b, cost 2(m-1)
    m = math.ceil((math.log2(8/3) + 3*math.log2(a) + b)/2); return 2*(m - 1)
def hyb_cost(a, b):                                 # Taylor seed degree n at t = a/2^s, error 2^s t^(n+1)/(n+1)!
    best = None
    for n in range(1, 200):
        for s in range(0, 400):
            t = a/2**s
            if s*1.0 + (n+1)*math.log2(t) - math.lgamma(n+2)/math.log(2) <= -b:
                c = n + 2*s; best = c if best is None or c < best else best; break
    return best
for b in [24, 53, 113, 256]:
    rows = []
    for a in [1, 4, 16, 32, 64, 128, 256, 512, 1024]:
        rows.append((a, cheb_deg(a, b), rec_cost(a, b), hyb_cost(a, b)))
    def cross(cost):
        lo, hi = 1.0, 4096.0
        if cost(hi, b) >= cheb_deg(hi, b): return None
        for _ in range(25):
            mid = (lo*hi)**0.5
            lo, hi = (mid, hi) if cost(mid, b) >= cheb_deg(mid, b) else (lo, mid)
        return hi
    cl, ch = cross(rec_cost), cross(hyb_cost)
    print(f"b={b}: " + "  ".join(f"a={a}: C{d}/R{r}/H{h}" for a, d, r, h in rows))
    print(f"   crossover linear seed a*={cl:.1f} rad ({cl/(2*math.pi):.1f} periods), predicted b+3log2 b = {b+3*math.log2(b):.1f};  optimised seed a*={ch:.1f} rad ({ch/(2*math.pi):.1f} periods)")

print("=== Debye asymptotics: d F(d/a) = b ln2, F(r) = arccosh r - sqrt(1 - 1/r^2) ===")
from scipy.optimize import brentq
F = lambda r: math.acosh(r) - math.sqrt(1 - 1/r**2)
r0 = brentq(lambda r: F(r) - math.log(2), 1.0001, 10); print(f"F(r)=ln2: r0={r0:.5f}, kappa=1/r0={1/r0:.5f}")
def d_debye(a, b):                       # smallest d = a r with d F(d/a) >= b ln2 (leading Debye exponent only)
    return a*brentq(lambda r: a*r*F(r) - b*math.log(2), 1.0000001, 1e6)
for b, a, dex in [(53, 32, 68), (53, 128, 184), (256, 32, 144), (256, 128, 297), (256, 1024, 1354)]:
    print(f"b={b} a={a}: exact {dex}, Debye leading {d_debye(a,b):.1f}")
rec = lambda a, b: b + 3*math.log2(a) + math.log2(8/3) - 2
for b in [53, 256, 1024, 4096, 65536]:
    a = brentq(lambda a: d_debye(a, b) - rec(a, b), 0.5, 10*b); print(f"b={b}: crossover (Debye) a*={a:.1f}, a*/b={a/b:.3f}")
