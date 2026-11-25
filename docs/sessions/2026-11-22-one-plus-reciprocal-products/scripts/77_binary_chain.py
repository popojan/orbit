# Check: m/n > 1 -> chain n*t -> 2^s -> m*t, steps c -> c + 2^v2(c) (up) and reversed "clear lowest bit" (down).
from fractions import Fraction
from math import gcd, prod
import random
def v2(c): return (c & -c).bit_length() - 1
def rep(m, n):
    s = 0
    while True:                      # smallest s whose window [2^s/m, 2^s/n] holds an integer t >= 1
        t = max(1, -(-(1 << s) // m))
        if n * t <= (1 << s) <= m * t: break
        s += 1
    a, c = [], n * t
    while c < (1 << s):              # up: add the lowest set bit, factor 1 + 1/odd(c)
        a.append(c >> v2(c)); c += 1 << v2(c)
    down, c = [], m * t
    while c > (1 << s):              # down from m*t: c - lowbit(c) -> c, factor c/(c - lowbit)
        d = 1 << v2(c)
        if d == c: d = c // 2         # power of two: halve, factor 2
        down.append((c - d) // d); c -= d
    return a + down[::-1], t
random.seed(1); worst = 0
for _ in range(20000):
    n = random.randint(1, 10**12); m = random.randint(n + 1, 3 * 10**12)
    g = gcd(m, n); m //= g; n //= g
    a, t = rep(m, n)
    assert prod(Fraction(x + 1, x) for x in a) == Fraction(m, n)
    b = m.bit_length()
    worst = max(worst, len(a) / b)
    assert max(a) <= m * m
print("all 20000 ok; max len/bits(m) =", round(worst, 2))
print("example 5/3:", rep(5, 3), " 13/10:", rep(13, 10))
