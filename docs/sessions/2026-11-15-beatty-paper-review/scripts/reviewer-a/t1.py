from fractions import Fraction as Fr
from math import comb, floor, sqrt, pi
import mpmath as mp
mp.mp.dps = 30

def count(p, q, n):
    # paths (1,0)->(n,n), y <= floor(p x / q) at every lattice point
    S = lambda x: (p*x)//q
    col = [1 if y <= S(1) else 0 for y in range(n+1)]  # x=1: go up from (1,0)
    # at x=1: path reaches (1,y) only by ups
    col = [1 if y <= min(S(1), n) else 0 for y in range(n+1)]
    for x in range(2, n+1):
        new = [0]*(n+1)
        lim = min(S(x), n)
        for y in range(lim+1):
            new[y] = col[y] + (new[y-1] if y > 0 else 0)
        col = new
    return col[n]

print("table")
for k in [1,2,3,4,50]:
    print(k, [count(k,1,n) for n in range(1,9)])

# Fuss-Catalan explicit sum for integer k
def explicit(k, n):
    tot = comb(2*n-1, n-1)
    m = 0
    while True:
        L = (k+1)*(m+1)
        ups = k+1+k*m
        if ups > n or m > n-1: break
        tot -= comb(L, m)//(m+1) * comb(2*n-1-L, n-1-m)
        m += 1
    return tot
ok = all(explicit(k,n)==count(k,1,n) for k in range(1,7) for n in range(1,40))
print("explicit Fuss-Catalan sum matches DP:", ok)

# asymptotic constants
def rho0(k):
    return mp.findroot(lambda r: r**(k+1)-2*r+1, 0.6)
for k in [2,3,4]:
    r = rho0(k)
    tau = mp.findroot(lambda v: v**k - sum(v**j for j in range(k)), 1.9)
    print(k, "1-rho0", 1-r, "1-1/tau", 1-1/tau, "tau", tau, "2-tau", 2-tau, 2.0**-k)
    for n in [200, 800, 3200]:
        a = count(k,1,n)
        print("   n", n, float(Fr(a, comb(2*n-1,n-1)))/2)
