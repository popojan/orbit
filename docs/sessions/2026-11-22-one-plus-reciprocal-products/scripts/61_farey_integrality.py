"""farey-rep-valuations.md §2: H1 (P(n) integer, n <= 3000) and H2 (W(n, m) >= 0, n <= 400; extended run to 2000 reported separately)."""
import sys
from sympy import primerange, factorint, divisors

N1 = int(sys.argv[1]) if len(sys.argv) > 1 else 3000

def carries(j, p):
    c = carry = 0
    while j or carry:
        d = 2 * (j % p) + carry
        carry = 1 if d >= p else 0
        c += carry
        j //= p
    return c

def sqfree_divs_mu(k):
    ps = list(factorint(k))
    out = [(1, 1)]
    for p in ps:
        out += [(d * p, -m) for d, m in out]
    return out

# H1: v_p(P(n)) = sum_{k<=n} sum_{d|k} mu(d) kappa_p(k/d)
primes = list(primerange(2, 2 * N1 + 1))
v = {p: 0 for p in primes}
worst = (10**9, None, None)
first_neg = None
for k in range(1, N1 + 1):
    dm = sqfree_divs_mu(k)
    for p in primes:
        if p > 2 * k:
            break
        if k % p == 0:
            continue
        s = sum(m * carries(k // d, p) for d, m in dm if 2 * (k // d) >= p)
        if s:
            v[p] += s
            if v[p] < worst[0]:
                worst = (v[p], p, k)
            if v[p] < 0 and first_neg is None:
                first_neg = (k, p, v[p])
    if k in (10, 30):
        print(f"check n={k}: " + str({p: v[p] for p in primes if p <= 2 * k and v[p]}))
print(f"H1 n <= {N1}: first negative valuation: {first_neg}; minimum over all (n, p) of changed v_p: {worst}")

# H2: W(n, m) = #{coprime h<=k<=n: m | h+k} - #{...: m | h}
from math import gcd
def run_w(N2):
    W = [0] * (2 * N2 + 1)
    mn = (10**9, None, None)
    neg = None
    for k in range(1, N2 + 1):
        for h in range(1, k + 1):
            if gcd(h, k) != 1:
                continue
            for m in divisors(h + k):
                if m >= 2:
                    W[m] += 1
            for m in divisors(h):
                if m >= 2:
                    W[m] -= 1
        cur = min((W[m], m) for m in range(2, 2 * k + 1))
        if cur[0] < mn[0]:
            mn = (cur[0], cur[1], k)
        if cur[0] < 0 and neg is None:
            neg = (k, cur[1], cur[0])
    return neg, mn, W
neg, mn, W = run_w(400)
print(f"H2 n <= 400: first negative W: {neg}; minimum (W, m, n): {mn}")
print("W(400, m) for m = 2..20:", W[2:21])
neg, mn, _ = run_w(2000)
print(f"H2 extended (not pre-registered) n <= 2000: first negative W: {neg}; minimum (W, m, n): {mn}")
