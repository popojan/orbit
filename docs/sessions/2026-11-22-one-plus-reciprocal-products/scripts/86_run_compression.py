# §6f R1: binary compression of the runs of the Stern-Brocot chain; step k -> k' superparticular iff (k'-k) | (P+kp)(Q+k'q).
import random
from math import gcd
from fractions import Fraction as F
def chain(p, q):
    xs = [(p, q)]
    while (p, q) != (1, 1):
        qq = pow(p, -1, q) if q > 1 else 1
        if qq == 0: qq = q
        p, q = (p * qq - 1) // q, qq; xs.append((p, q))
    return xs[::-1]
def runs(xs):
    out, i = [], 0
    while i < len(xs) - 1:
        d = (xs[i+1][0] - xs[i][0], xs[i+1][1] - xs[i][1]); j = i + 1
        while j < len(xs) - 1 and (xs[j+1][0] - xs[j][0], xs[j+1][1] - xs[j][1]) == d: j += 1
        out.append((xs[i], d, j - i)); i = j
    return out
def compress_ok(P, Q, p, q, c, order):
    bits = [1 << i for i in range(c.bit_length()) if c >> i & 1]
    if order == "H": bits = bits[::-1]
    k = 0; ratio = F(1)
    for dlt in bits:
        k2 = k + dlt
        if ((P + k*p) * (Q + k2*q)) % dlt: return False
        ratio *= 1 + F(dlt, (P + k*p) * (Q + k2*q)); k = k2
    assert ratio == F(P + c*p, Q + c*q) / F(P, Q)
    return True
random.seed(20261125)
for b in (16, 32):
    tot = okH = okL = integerlike = intok = 0
    for _ in range(400):
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) != 1: continue
        for (P, Q), (p, q), c in runs(chain(m, n)):
            if c < 4: continue
            tot += 1; h = compress_ok(P, Q, p, q, c, "H"); l = compress_ok(P, Q, p, q, c, "L")
            okH += h; okL += l
            if q == 0: integerlike += 1; intok += h or l
    print(f"b={b}: runs with c>=4: {tot}  H ok: {okH} ({100*okH/max(tot,1):.1f}%)  L ok: {okL} ({100*okL/max(tot,1):.1f}%)  integer-like: {integerlike}, ok {intok}")
# integer runs directly: 1/1 -> N/1 (P=Q=1, p=1, q=0)
print("integers N=5..2000, H ok:", sum(compress_ok(1, 1, 1, 0, N - 1, "H") for N in range(5, 2001)), "L ok:", sum(compress_ok(1, 1, 1, 0, N - 1, "L") for N in range(5, 2001)), "of", 1996)
