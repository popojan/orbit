import mpmath as mp, itertools, sys
from math import gcd, floor, comb
from fractions import Fraction
mp.mp.dps = 60

def yroots(p,q):
    coeffs=[0]*(p+q+1); coeffs[0]=1; coeffs[p]=-2; coeffs[p+q]+=1  # y^{p+q} -2 y^q +1, highest first
    r=mp.polyroots(coeffs,maxsteps=2000,extraprec=400)
    return r

def closed(p,q):
    r=yroots(p,q)
    ins=[y for y in r if abs(y)<1-mp.mpf(10)**(-20)]
    assert len(ins)==q,(p,q,len(ins))
    pr=mp.mpf(1)
    for y in ins: pr*= (1-y)
    return pr, ins, r

def boundary(p,q):
    # literal boundary system in t
    coeffs=[0]*(p+q+1)
    # t^{p+q} - (2t-1)^q
    poly=[mp.mpf(0)]*(p+q+1)
    poly[0]=1
    for k in range(q+1):
        # (2t-1)^q coefficient of t^k
        c=comb(q,k)*2**k*(-1)**(q-k)
        poly[p+q-k]-=c
    r=mp.polyroots(poly,maxsteps=2000,extraprec=400)
    ts=[t for t in r if abs(t)<1-mp.mpf(10)**(-20)]
    assert len(ts)==q
    rise=[(p*(j+1))//q-(p*j)//q for j in range(q)]
    def A(t,j):
        v=mp.mpf(1)
        for m in range(j): v*= (2*t-1)/t**(rise[m]+1)
        return v
    M=mp.matrix(q,q)
    for j in range(q):
        for i,t in enumerate(ts): M[j,i]=A(t,j)/t
    c=mp.lu_solve(M,mp.matrix([1]*q))
    s0=p//q; j0=1%q
    rho=sum(c[i]*A(ts[i],j0)*ts[i]**s0 for i in range(q))
    return (1-rho)/2

def survDP(p,q,N,strict=False):
    # P(S_n <= floor(alpha n) (or < alpha n) for n<=N)
    old=[mp.mpf(1)]  # distribution of S_0
    for n in range(1,N+1):
        m=(p*n)//q
        if strict and (p*n)%q==0: m-=1
        new=[mp.mpf(0)]*(m+1)
        prev=mp.mpf(0)
        for k in range(m+1):
            o=old[k] if k<len(old) else 0
            prev=(o+prev)/2
            new[k]=prev
        old=new
    return mp.fsum(old)

def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)

def spitzer(alpha_floor, a, N, strict=False):
    # exp(-sum_{n<=N} P(S_n > floor(alpha n))/n); alpha_floor(n) returns threshold m: P(S_n > m)
    s=mp.mpf(0)
    for n in range(1,N+1):
        m=alpha_floor(n)
        # P(S_n<=m)=I_{1/2}(n,m+1)
        Pm=mp.betainc(n,m+1,0,mp.mpf(1)/2,regularized=True)
        s+=(1-Pm)/n
    return mp.exp(-s)

for (p,q) in [(3,2),(2,1),(3,1),(5,2),(4,3),(5,3),(7,4),(7,3),(7,2),(5,4)]:
    a=mp.mpf(p)/q
    m_=mu(a)
    N=int(40*mp.log(10)/abs(mp.log(m_)))+5
    N=min(N,3000)
    C1,ins,allr=closed(p,q)
    C2=boundary(p,q)
    sig=survDP(p,q,N)
    sigs=survDP(p,q,N,strict=True)
    sp=spitzer(lambda n:(p*n)//q,a,N)
    sps=spitzer(lambda n:(p*n)//q-(1 if (p*n)%q==0 else 0),a,N)
    prod_y=mp.mpf(1)
    for y in ins: prod_y*=y
    print(p,q,"N=",N)
    print("  closed  ",mp.nstr(C1,35))
    print("  boundary",mp.nstr(C2,35))
    print("  DP sig/2",mp.nstr(sig/2,35), " err bound",mp.nstr(m_**N/(1-m_),3))
    print("  Spitzer ",mp.nstr(sp/2,35))
    print("  C^- DP  ",mp.nstr(sigs/2,35)," Spitzer strict",mp.nstr(sps/2,35))
    print("  prod y  ",mp.nstr(prod_y,30)," (-1)^(q-1) C/(2C^-)=",mp.nstr((-1)**(q-1)*sig/(2*sigs),30))
    print("  N+(1)*C =",mp.nstr(mp.fprod([1-y for y in allr if abs(y)>1+mp.mpf(10)**(-20)])*C1,20), " p-q=",p-q)
