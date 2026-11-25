# §6f E1: lists with a_{k+1} = a_{k-1} + c*a_k (c >= 1), virtual a_{-1} = 0, a_0 = 1; products m/n in (1,2), n <= 30.
from math import gcd
from collections import defaultdict
import sys
X = int(sys.argv[1]); NMAX = 30; reps = defaultdict(list); nodes = 0
def walk(prev, cur, num, den, lst):
    global nodes
    nodes += 1
    g = gcd(num, den); num //= g; den //= g
    if den <= NMAX and num < 2 * den: reps[(num, den)].append(tuple(lst))
    nxt = prev + cur
    while nxt <= X:
        walk(cur, nxt, num * (nxt + 1), den * nxt, lst + [nxt]); nxt += cur
sys.setrecursionlimit(10000)
for a1 in range(2, X + 1):
    walk(1, a1, a1 + 1, a1, [a1])
targets = [(m, n) for n in range(2, NMAX + 1) for m in range(n + 1, 2 * n) if gcd(m, n) == 1]
hit = [t for t in targets if t in reps]; multi = [t for t in hit if len(reps[t]) > 1]
print("lists:", nodes, " targets:", len(targets), " represented:", len(hit), " with >1 list:", len(multi))
print("missing (first 12):", [f"{m}/{n}" for m, n in targets if (m, n) not in reps][:12])
print("multiple (first 6):", [(f"{m}/{n}", reps[(m, n)][:3]) for m, n in multi][:6])
