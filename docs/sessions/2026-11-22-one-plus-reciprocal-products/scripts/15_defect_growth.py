# f via smallest-prime-factor sieve; d(a) = a - f(a+1) + f(a) for composite a+1
import numpy as np
M = 2**21
spf = np.zeros(M + 2, dtype=np.int64)
for i in range(2, M + 2):
    if spf[i] == 0:
        spf[i::i][spf[i::i] == 0] = i
f = np.zeros(M + 2, dtype=np.int64)
for n in range(2, M + 2):
    p = spf[n]
    f[n] = (f[p - 1] + p - 1) if p == n else f[p] + f[n // p]
k = 1
while 2**(k + 1) <= M:
    lo, hi = 2**k, 2**(k + 1)
    a = np.arange(lo, hi)
    comp = spf[a + 1] != a + 1
    d = a - f[a + 1] + f[a]
    dm = d[comp].min(); am = a[comp][d[comp].argmin()]
    print(f"a in [2^{k},2^{k+1}): min defect {dm} at a={am}")
    k += 1
