import math
import numpy as np
N = 2*10**6
sieve = np.ones(N+1, dtype=bool); sieve[:2] = False
for p in range(2, int(N**0.5)+1):
    if sieve[p]: sieve[p*p::p] = False
for n in (10**6, 10**6 + 2, 1299708):          # n+1 prime?  (1299709 = the 100000th prime)
    print("n =", n, " n+1 prime:", bool(sieve[n+1]))
n = 1299708
ds = [d for d in range(1, 400) if sieve[n+d+1]]
print("n =", n, ": first solutions d =", ds[:12])
D = 10000
cnt = sum(1 for d in range(1, D+1) if sieve[n+d+1])
print(f"solutions d <= {D}: {cnt}; prediction D/log n = {D/math.log(n):.1f}")
# smallest solution: distribution of the first d over many admissible n
starts = [m for m in range(10**6, 10**6+20000) if sieve[m+1]]
firsts = []
for m in starts:
    d = 1
    while not sieve[m+d+1]: d += 1
    firsts.append(d)
print("admissible n in [10^6, 10^6+2*10^4):", len(starts), " mean smallest d:", round(sum(firsts)/len(firsts), 2),
      " max:", max(firsts), " predicted mean (gap) ~ log n =", round(math.log(10**6), 2))
