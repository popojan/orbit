import sys
from math import gcd, log2
src = open(__file__.replace('91_creep_anatomy', '87_height_descent')).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
T_h, factor = ns["T_h"], ns["factor"]
def orbit(m, n):
    out = [(m, n, None)]
    while m != n:
        m2, n2, a = T_h(m, n); out.append((m2, n2, a)); m, n = m2, n2
    return out
def kind(m, n, m2, n2, a):
    # classify: numerator move m -> m-d (n fixed), denominator move, or mixed
    if n2 == n: return f"num-{m-m2}"
    if m2 == m: return f"den+{n2-n}"
    return "mixed"
for m, n in [(563, 283), (59, 31), (593, 297), (1999, 1001), (12345, 9877)]:
    o = orbit(m, n); print(f"{m}/{n}:")
    for (x, y, _), (x2, y2, a) in zip(o, o[1:]):
        print(f"   {x}/{y} -> {x2}/{y2}  a={a}  H ratio={max(x2,y2)/max(x,y):.3f}  {kind(x,y,x2,y2,a)}  excess {x-y}->{x2-y2}")
# step type statistics over all n <= 200
from collections import Counter
C = Counter(); creepC = Counter()
for n in range(2, 201):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        m2, n2, a = T_h(m, n); k = kind(m, n, m2, n2, a); k = k.split('-')[0].split('+')[0]
        C[k] += 1
        if max(m2, n2) / max(m, n) > 0.9: creepC[k] += 1
print("step kinds (first step, n<=200):", dict(C), " creep (ratio>0.9):", dict(creepC))
