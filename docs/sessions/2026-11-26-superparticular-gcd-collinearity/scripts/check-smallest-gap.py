import math
from collections import Counter
import numpy as np
X = 4*10**6
sv = np.ones(X+1, dtype=bool); sv[:2] = False
for p in range(2, int(X**0.5)+1):
    if sv[p]: sv[p*p::p] = False
pr = np.nonzero(sv)[0]
lo, hi = 10**6, 4*10**6
P = pr[(pr >= lo) & (pr < hi)]
gaps = np.diff(P)
tal = Counter(gaps.tolist())
def S(d):                      # singular series factor for the pair (m, m+d)
    if d % 2: return 0.0
    s = 1.0; m = d
    for q in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        if m % q == 0: s *= (q-1)/(q-2)
    return s
tot = len(gaps)
print("gaps between consecutive primes in [10^6, 4*10^6): most frequent d (count, share, S(d)):")
for d, c in tal.most_common(10):
    print(f"   d={d:3d}  {c:6d}  {c/tot:.4f}  S={S(d):.3f}")
print("mean gap:", round(float(gaps.mean()), 3), " log of midpoint:", round(math.log(2.5e6), 3))
# pairs at distance d, both prime (not necessarily consecutive): Hardy-Littlewood test
C2 = 0.6601618158
L = math.log(2.5e6)
print("pairs (m, m+d) both prime in the range: observed / 2*C2*S(d)*x/log^2 x")
x = hi - lo
for d in (2,4,6,8,10,12,30,210):
    Q = P[P + d <= X]; obs = int(np.count_nonzero(sv[Q + d]))
    pred = 2*C2*S(d)*x/L**2
    print(f"   d={d:4d}  observed {obs:6d}  predicted {pred:8.1f}  ratio {obs/pred:.3f}")
# ranking value: how many candidates must be tested if we only try d with the largest S
adm = [d for d in range(2, 200, 2)]
adm.sort(key=lambda d: -S(d))
print("d ordered by S(d) (first 12):", adm[:12])
first = []
for p in P[:20000]:
    d = 2
    while not sv[p+d]: d += 2
    first.append(d)
cnt = Counter(first)
print("smallest d: mean", round(sum(first)/len(first), 2), " champion", cnt.most_common(4))
