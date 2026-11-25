# representation-landscape.md §6e: binary-rule lists of m/n for odd t, peak exponents (j up, j' down), conditions P1-P5.
from fractions import Fraction
from math import gcd, prod
from collections import Counter
def lowbit(c): return c & -c
def chain(m, n, t):
    lo, hi = n * t, m * t
    s = (lo - 1).bit_length()            # 2^s = least power of 2 >= lo
    if (1 << s) > hi: return None
    a, c, j = [], lo, None
    while c < (1 << s):
        d = lowbit(c); a.append(c // d); j = d.bit_length() - 1; c += d
    down, c, jd = [], hi, None
    while c > (1 << s):
        d = lowbit(c); down.append((c - d) // d); c -= d
        jd = d.bit_length() - 1          # last one found is the first step out of 2^s
    a += down[::-1]
    assert prod(Fraction(x + 1, x) for x in a) == Fraction(m, n)
    return tuple(a), j, jd
P = {"P1 j'<j": lambda j, k: k < j, "P2 j'<=j": lambda j, k: k <= j, "P3 j'=j-1": lambda j, k: k == j - 1,
     "P4 j'>j": lambda j, k: k > j, "P5 j'=j": lambda j, k: k == j}
TMAX = 4001; rats = [(m, n) for n in range(2, 41) for m in range(n + 1, 2 * n) if gcd(m, n) == 1]
counts = {name: Counter() for name in P}; dup = 0; examples = {name: [] for name in P}
for m, n in rats:
    reps = [r for t in range(1, TMAX + 1, 2) if (r := chain(m, n, t))]
    lists = [r[0] for r in reps]; dup += len(lists) - len(set(lists))
    for name, f in P.items():
        ok = [r for r in reps if r[1] is None or r[2] is None or f(r[1], r[2])]
        c = len(ok); counts[name][min(c, 3)] += 1
        if c != 1 and len(examples[name]) < 2: examples[name].append((f"{m}/{n}", c, [r[0] for r in ok[:2]]))
print("rationals:", len(rats), " duplicate lists across t:", dup)
for name in P:
    print(f"{name}: #r with 0 / 1 / 2 / >=3 admissible t: {counts[name][0]} / {counts[name][1]} / {counts[name][2]} / {counts[name][3]}",
          " e.g.", examples[name])
