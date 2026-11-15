import gmpy2, mpmath as mp, sys
from gmpy2 import mpfr
gmpy2.get_context().precision=260
mp.mp.dps=60
sys.path.insert(0,'.')
from math import comb

def survDP(fl,N):
    old=[mpfr(1)]
    for n in range(1,N+1):
        m=fl(n)
        new=[None]*(m+1); prev=mpfr(0); L=len(old)
        for k in range(m+1):
            prev=((old[k] if k<L else 0)+prev)/2
            new[k]=prev
        old=new
    return sum(old)

def spitzer(fl,N):
    s=mpfr(0)
    for n in range(1,N+1):
        m=fl(n)
        # P(S_n<=m) = sum_{j>=n} C(n+m,j)/2^(n+m) ; P(S_n>m)= sum_{j<n} C(n+m,j)/2^(n+m) = sum_{j=0}^{n-1}
        T=n+m
        c=1; tot=0
        for j in range(0,n):
            tot+=c
            c=c*(T-j)//(j+1)
        s+=mpfr(tot)/(mpfr(2)**T)/n
    return gmpy2.exp(-s)

def closed(p,q):
    coeffs=[0]*(p+q+1); coeffs[0]=1; coeffs[p]=-2; coeffs[p+q]+=1
    r=mp.polyroots(coeffs,maxsteps=4000,extraprec=600)
    ins=[y for y in r if abs(y)<1-mp.mpf(10)**(-20)]
    assert len(ins)==q
    return mp.fprod([1-y for y in ins]), mp.fprod(ins)

def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
import math
for (p,q) in [(4,3),(5,3),(7,4),(7,3),(7,2)]:
    a=p/q; N=min(int(32*math.log(10)/abs(math.log(mu(a))))+5,3200)
    fl=lambda n:(p*n)//q
    fls=lambda n:(p*n)//q-(1 if (p*n)%q==0 else 0)
    C,py=closed(p,q)
    sig=survDP(fl,N); sigs=survDP(fls,N)
    Nsp=min(N,1200)
    sp=spitzer(fl,Nsp)
    print(p,q,"N=",N,"tail bound",mu(a)**N/(1-mu(a)))
    print("  closed  ",mp.nstr(C,32))
    print("  DP sig/2","{0:.32f}".format(sig/2))
    print("  Spitzer(N=%d)"%Nsp,"{0:.32f}".format(sp/2)," tail bd",mu(a)**Nsp/(1-mu(a)))
    print("  prod y",mp.nstr(py,25)," (-1)^(q-1)C/(2C-)","{0:.25f}".format((-1)**(q-1)*sig/(2*sigs)))
    sys.stdout.flush()
