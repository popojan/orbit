# §8: sample rationals, lengths of T2 and T_h -> data/96_samples.csv (group, m, n, T2, Th)
import random, csv
from math import gcd
here = __file__.rsplit('/', 1)[0]
src = open(here + '/87_height_descent.py').read().split("# sanity:")[0]; ns = {}; exec(src, ns)
def T2len(m, n):
    k = 0
    while m != n:
        e = m - n; J = e.bit_length() - 1; v = (m & -m).bit_length() - 1
        m2 = m - (1 << min(v, J)); g = gcd(m2, n); m, n = m2 // g, n // g; k += 1
    return k
rows = [("all64", m, n) for n in range(2, 65) for m in range(n + 1, 2 * n) if gcd(m, n) == 1]
random.seed(20261125)
for b in (6, 8, 10, 12):
    c = 0
    while c < 100:
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, 2 * n)
        if gcd(m, n) == 1: rows.append((f"b{b}", m, n)); c += 1
with open(here + '/../data/96_samples.csv', 'w', newline='') as f:
    w = csv.writer(f)
    for g, m, n in rows: w.writerow([g, m, n, T2len(m, n), ns["depth_h"](m, n)[0]])
print(len(rows), "rows")
