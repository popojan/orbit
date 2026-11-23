"""Every tie (two least-sum lists of one product, sum <= S) reduced by removing common elements:
is the reduced pair always one of the primitive pairs (or a power of the 20/9 one)?"""
from fractions import Fraction as F
from collections import defaultdict, Counter
import sys
S = int(sys.argv[1])
groups = defaultdict(list)
def gen(rem, amin, pre, prod):
    groups[prod].append(tuple(pre))
    for a in range(amin, rem + 1):
        gen(rem - a, a, pre + [a], prod * F(a + 1, a))
gen(S, 1, [], F(1))
reduced = Counter()
for prod, L in groups.items():
    m = min(map(sum, L)); best = [t for t in L if sum(t) == m]
    if len(best) < 2: continue
    for i in range(len(best)):
        for j in range(i + 1, len(best)):
            ca, cb = Counter(best[i]), Counter(best[j]); com = ca & cb
            a, b = tuple(sorted((ca - com).elements())), tuple(sorted((cb - com).elements()))
            reduced[tuple(sorted([a, b]))] += 1
print(f"S={S}: tie pairs {sum(reduced.values())}, distinct reduced pairs {len(reduced)}")
for (a, b), n in sorted(reduced.items(), key=lambda kv: sum(kv[0][0])):
    p = 1
    for x in a: p *= F(x + 1, x)
    print(f"  {str(p):>14}  sum {sum(a):3}  {a} ~ {b}   occurs {n}")
