from fractions import Fraction as Fr
from math import comb
import numpy as np

def count(p, q, n):
    S = lambda x: (p*x)//q
    col = np.array([1 if y <= min(S(1), n) else 0 for y in range(n+1)], dtype=object)
    for x in range(2, n+1):
        lim = min(S(x), n)
        new = np.cumsum(col[:lim+1])
        col = np.concatenate([new, np.zeros(n-lim, dtype=object)]) if lim < n else new
    return col[n]

def survival(p, q, N=3000, cap=300):
    S = lambda x: (p*x)//q
    dist = np.zeros(cap+1); dist[S(1)] = 1.0
    safe = 0.0
    for x in range(1, N):
        rise = S(x+1) - S(x)
        safe += dist[cap]; dist[cap] = 0.0
        new = np.zeros(cap+1)
        acc = 0.0
        for h in range(cap, -1, -1):
            acc = acc*0.5 + dist[h]*0.5
            new[h] = acc
        dist = np.zeros(cap+1)
        dist[rise:] = new[:cap+1-rise]
        safe += new[cap+1-rise:].sum()
    return safe + dist.sum()

ref = {(3,2):0.251848165836286, (5,3):0.284123009122527, (4,3):0.190858929273290, (5,2):0.412376117412400, (7,4):0.295424544707702, (2,1):0.381966011250105}
for (p,q),c in ref.items():
    sv = survival(p,q)
    line = f"{p}/{q}: closed {c:.12f}  survival/2 {sv/2:.12f}  counts:"
    for n in [250, 1000]:
        a = count(p,q,n)
        line += f"  n={n}: {float(Fr(int(a), comb(2*n-1,n-1)))/2:.6f}"
    print(line, flush=True)
import itertools
def brute(p,q,n):
    c=0
    for ups in itertools.combinations(range(2*n-1), n):
        x,y=1,0; ok=True; us=set(ups)
        for i in range(2*n-1):
            if i in us: y+=1
            else: x+=1
            if y > (p*x)//q: ok=False; break
        c+=ok
    return c
print("brute==DP:", all(brute(p,q,n)==count(p,q,n) for (p,q) in [(2,1),(3,1),(3,2),(5,3),(4,3)] for n in range(1,8)))
