# H1 at larger N by sampling, H3 (size of S_3), and T_min on pairs with small ord(2) (H2, growth).
import random, sys
from math import gcd, log
src = open("01_coset_criterion.py").read().split('Tm = lambda')[0]
exec(src)
random.seed(304)
print("== H1 (sampled, 4000 random coprime odd pairs A < B <= N): distribution of T_min")
for N in (100, 300, 1000, 3000, 10000, 30000):
    cnt = {}
    n = 0
    while n < 4000:
        A, B = random.randrange(1, N + 1) | 1, random.randrange(1, N + 1) | 1
        if A >= B or B > N or gcd(A, B) != 1: continue
        t = (tmin_coset(A, B)[0] + 1) // 2
        cnt[t] = cnt.get(t, 0) + 1; n += 1
    print(f"  N={N:6d}: " + "  ".join(f"T_min={t}: {100*c/n:5.1f}%" for t, c in sorted(cnt.items())))
    sys.stdout.flush()
print("== H3: |S_3(N)| / log^2 N, 12 random odd N per decade")
for lo in (10**3, 10**4, 10**5):
    rs = []
    for _ in range(12):
        N = random.randrange(lo, 2 * lo) | 1
        s = sum(1 for r in range(1, N) if gcd(r, N) == 1 and cf_tail_len(r, N) <= 3)
        rs.append(s / log(N) ** 2)
    print(f"  N~{lo:7d}: min {min(rs):.2f}  mean {sum(rs)/len(rs):.2f}  max {max(rs):.2f}")
    sys.stdout.flush()
print("== Mersenne pairs {2^a-1, 2^b-1}, gcd(a,b)=1: exact T_min")
row = {}
for a in range(3, 62):
    for b in range(a + 1, 62):
        if gcd(a, b) != 1: continue
        t = (tmin_coset(2**a - 1, 2**b - 1)[0] + 1) // 2
        row.setdefault(t, []).append((a, b))
for t in sorted(row):
    print(f"  T_min={t}: {len(row[t])} pairs, first {row[t][:6]}")
mx = max(row); print("  largest:", mx, row[mx][:10])
