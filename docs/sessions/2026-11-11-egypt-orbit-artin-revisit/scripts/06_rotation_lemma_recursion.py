# Checks for the proof of the Mersenne law (README section 5).
#   F(a,c,j) = number of partial quotients of rot_j([c]) / [a],  [n] = 2^n - 1,
#   rot_j([c]) = 2^j [c] mod [a]  (a block of c ones rotated by j in a cyclic word of a bits).
# (i)   first remainder of an unwrapped state: [a] mod 2^j[c] = [h], h = a - c*floor((a-j)/c)
# (ii)  unwrapped: F(a,c,j) = 2 + F(h, c mod h, j mod h)  (h >= 2),  F = 2 if h = 1 (c >= 2)
# (iii) wrapped:   F(a,c,j) = 1 + F(a, a-c, j+c-a)
# (iv)  F(a,c,j) >= l(c/a), with equality at j = 0
# (v)   min tail over the orbit of {[a],[b]} equals l(a/b), all coprime 2 <= a < b <= BMAX
from math import gcd
import sys
def tail(p, q):
    n = -1
    while q: p, q = q, p % q; n += 1
    return n
B = lambda n: (1 << n) - 1
def F(a, c, j): return tail((B(c) << j) % B(a), B(a))
AMAX = 90
n1 = n2 = n3 = n4 = 0
for a in range(2, AMAX):
    for c in range(1, a):
        if gcd(a, c) != 1: continue
        l = tail(c, a)
        assert F(a, c, 0) == l
        for j in range(a):
            f = F(a, c, j)
            assert f >= l; n4 += 1
            if j + c <= a:                       # unwrapped
                h = a - c * ((a - j) // c)
                assert B(a) % (B(c) << j) == B(h); n1 += 1
                if c >= 2:
                    if h == 1: assert f == 2
                    else: assert f == 2 + F(h, c % h, j % h), (a, c, j)
                    n2 += 1
            else:                                # wrapped
                assert f == 1 + F(a, a - c, j + c - a); n3 += 1
print(f"(i) {n1} first remainders, (ii) {n2} unwrapped recursions, (iii) {n3} wrapped recursions, "
      f"(iv) {n4} states F >= l(c/a): all hold for a < {AMAX}")
src = open("01_coset_criterion.py").read().split('Tm = lambda')[0]
exec(src)
BMAX = 64; n5 = 0
for a in range(2, BMAX + 1):
    for b in range(a + 1, BMAX + 1):
        if gcd(a, b) != 1: continue
        L, w = tmin_coset(B(a), B(b))
        assert L == tail(a, b), (a, b, L)
        assert w == (B(a), B(a) + B(b)) or tail(*w) == L
        n5 += 1
print(f"(v) min tail over the orbit = l(a/b) for all {n5} coprime pairs 2 <= a < b <= {BMAX}")
