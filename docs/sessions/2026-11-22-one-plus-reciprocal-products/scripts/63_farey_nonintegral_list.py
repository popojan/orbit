"""post hoc after H1 failed: all n <= N with some v_p(P(n)) < 0, via the step valuations of script 61."""
import sys
from sympy import primerange, factorint
N = int(sys.argv[1]) if len(sys.argv) > 1 else 3000
def carries(j, p):
    c = carry = 0
    while j or carry:
        d = 2 * (j % p) + carry
        carry = 1 if d >= p else 0
        c += carry
        j //= p
    return c
def sqfree_divs_mu(k):
    out = [(1, 1)]
    for p in factorint(k):
        out += [(d * p, -m) for d, m in out]
    return out
primes = list(primerange(2, 2 * N + 1))
v = {p: 0 for p in primes}
neg = set()
bad = []
for k in range(1, N + 1):
    dm = sqfree_divs_mu(k)
    for p in primes:
        if p > 2 * k:
            break
        if k % p:
            s = sum(m * carries(k // d, p) for d, m in dm if 2 * (k // d) >= p)
            if s:
                v[p] += s
                (neg.add if v[p] < 0 else neg.discard)(p)
    if neg:
        bad.append((k, sorted((p, v[p]) for p in neg)))
print(f"non-integral n <= {N}: {len(bad)}")
print("first 12:", bad[:12])
print("primes ever in a denominator:", sorted({p for _, l in bad for p, _ in l}))
print("ratio p/n over all cases: min %.4f max %.4f" % (min(p / n for n, l in bad for p, _ in l), max(p / n for n, l in bad for p, _ in l)))
print("most negative:", min(((e, p, n) for n, l in bad for p, e in l)))
for lo, hi in [(1, 500), (501, 1000), (1001, 1500), (1501, 2000), (2001, 2500), (2501, 3000)]:
    print(f"share non-integral in [{lo},{hi}]: {sum(lo <= n <= hi for n, _ in bad) / (hi - lo + 1):.3f}")
