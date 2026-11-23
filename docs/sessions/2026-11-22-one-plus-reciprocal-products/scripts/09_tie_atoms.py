"""Every multiset with sum <= S, grouped by product: exact list of products whose minimal sum
(<= S) is attained more than once, and the primitive tie pairs (no common element)."""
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
ties = []
for prod, L in groups.items():
    m = min(map(sum, L))
    best = [t for t in L if sum(t) == m]
    if len(best) > 1: ties.append((prod, m, best))
def primitive(a, b):
    return not (Counter(a) & Counter(b))
prim = sorted({(p, m, tuple(sorted(b))) for p, m, b in ties if any(primitive(x, y) for x in b for y in b if x != y)}, key=lambda x: x[1])
print(f"S={S}: multisets {sum(map(len, groups.values()))}, products {len(groups)}, tie products {len(ties)}")
print("products with a primitive tie (no common element):")
for p, m, b in prim: print("  ", p, "sum", m, b)
print("tie products with 3+ minimal lists:", [(str(p), b) for p, m, b in ties if len(b) > 2][:5])
# does (sum, length) already decide?
same_len = []
for p, m, b in ties:
    lmin = min(map(len, b))
    if sum(len(t) == lmin for t in b) > 1: same_len.append((str(p), m, b))
print("tie products where the shortest minimal-sum list is not unique:", len(same_len), same_len[:5])
