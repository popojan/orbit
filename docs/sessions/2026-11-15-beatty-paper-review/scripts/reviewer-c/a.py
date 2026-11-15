import numpy as np, math
from fractions import Fraction
from math import comb, floor, ceil, log, exp, sqrt, pi

# --- independent DP: column chain; survival prob after M columns
def dp_sigma(alpha_floor, M, sharp=None):
    # alpha_floor(n) -> max allowed S_n ; returns survival prob after M columns (double)
    old = np.zeros(1); old[0]=1.0  # distribution of S_0 = 0
    for n in range(1, M+1):
        cap = alpha_floor(n)
        L = cap+1
        o = np.zeros(L); m=min(L,len(old)); o[:m]=old[:m]
        new = np.zeros(L)
        # new[k] = sum_{j<=k} old[j] 2^{-(k-j+1)}
        acc=0.0
        for k in range(L):
            acc = (acc + o[k])/2
            new[k]=acc
        old=new
    return old.sum()

def cap_weak(p,q):
    return lambda n: (p*n)//q
def cap_strict(p,q):
    return lambda n: (p*n)//q - (1 if (p*n)%q==0 else 0)

def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)

def Lambda(p,q,M=400):
    s=0.0
    for m in range(1,M):
        N=m*(p+q)
        t = math.exp(math.lgamma(N+1)-math.lgamma(m*p+1)-math.lgamma(m*q+1)-N*math.log(2))/N
        s+=t
        if t<1e-18: break
    return s

# Bizley Phi_k by direct count of paths (0,0)->(kq,kp) weakly below y = p x/q
def Phi_series(p,q,K):
    # count paths with unit steps right/up staying y <= p x / q
    res=[]
    X=K*q
    cnt={ (0,0):1 }
    # DP over x columns
    col=[0]*(K*p+1); col[0]=1
    # col[y] = number of paths reaching (x,y); at x: allowed y<=floor(p x/q)
    # at x=0 only y=0
    vals=[1]
    for x in range(1,X+1):
        cap=(p*x)//q
        new=[0]*(K*p+1)
        run=0
        for y in range(0,cap+1):
            run+=col[y]   # arrive at (x,y') from (x-1,y') then go up
            new[y]=run
        col=new
        if x%q==0:
            vals.append(col[(p*x)//q])
    return vals

for (p,q) in [(3,2),(2,1),(5,3),(7,4),(8,5),(3,1),(4,3)]:
    a=p/q; m=mu(a); M=int(34/abs(math.log(m)))+50
    sig=dp_sigma(cap_weak(p,q),M); sigt=dp_sigma(cap_strict(p,q),M)
    C=sig/2; Cm=sigt/2; J=C-Cm
    Lam=Lambda(p,q)
    b=comb(p+q,p)/(p+q)/2**(p+q)
    K=40 if q<4 else 25
    ph=Phi_series(p,q,K)
    PhiDirect=sum(Fraction(v, 2**(k*(p+q))) for k,v in enumerate(ph))
    eps=J/(Cm*b)-1
    print(p,q,"C=%.12f C-=%.12f J=%.12f"%(C,Cm,J),"ratio=%.12f expLam=%.12f PhiDirect=%.12f"%(C/Cm,math.exp(Lam),float(PhiDirect)),
          "eps=%.5f mu^q/2^1.5=%.5f sqrt(q)mu^q=%.4f"%(eps,m**q/2**1.5,sqrt(q)*m**q), "Phi_k:",ph[:5])
