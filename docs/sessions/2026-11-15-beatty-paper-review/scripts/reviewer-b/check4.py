# path counts a_alpha(n) vs binom(2n-1,n-1); c1 constant for 3/2; prefix-weight expansion
from math import comb
from fractions import Fraction
import mpmath as mp
mp.mp.dps=30
def count(p,q,n):
    # paths from (1,0) to (n,n), y<=floor(p x/q); column DP
    col=[1]+[0]*n  # at x=1 before going up: only y=0
    # col[y] = number of ways to arrive at (x,y) by ... do standard: ways[x][y] = ways[x-1][y] + ways[x][y-1], y<=min(n,floor(px/q))
    prev=None
    for x in range(1,n+1):
        cap=min(n,(p*x)//q)
        cur=[0]*(n+1)
        for y in range(0,cap+1):
            v=0
            if x==1 and y==0: v=1
            if prev is not None: v+=prev[y]
            if y>0: v+=cur[y-1]
            cur[y]=v
        prev=cur
    return prev[n]
sig=2*mp.mpf('0.25184816583628646291455836446820019')
for n in [250,500,1000,2000]:
    a=count(3,2,n); r=mp.mpf(a)/comb(2*n-1,n-1)
    print(n, mp.nstr(r,15), "n*(ratio-sigma)=",mp.nstr(n*(r-sig),10), " n*(a*sqrt(pi n)/4^n - C)=", mp.nstr(n*(mp.mpf(a)*mp.sqrt(mp.pi*n)/mp.mpf(4)**n-sig/2),10))
# sanity small counts
print([count(1,1,n) for n in range(1,8)], [count(2,1,n) for n in range(1,10)])
# prefix-weight expansion check
n=10**6; m=2*n-1; k=n-1
for T,r in [(20,10),(20,6),(30,22)]:
    ratio=Fraction(2**T*comb(m-T,k-r),comb(m,k)); Dd=2*r-T
    print(T,r,float((ratio-1)*m), T/2-Dd-Dd*Dd/2)
