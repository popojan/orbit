import mpmath as mp, math, numpy as np
from scipy.special import betainc
mp.mp.dps=60
def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
def pmf_range(n, lo, hi):
    if hi<=lo: return mp.mpf(0)
    k=lo+1; t=mp.binomial(n+k-1,k)*mp.mpf(2)**(-(n+k)); s=t
    for k in range(lo+2,hi+1):
        t=t*(n+k-1)/k/2; s+=t
    return s
def logdiff(capA, capB, N):
    s=mp.mpf(0)
    for n in range(1,N+1):
        a=capA(n); b=capB(n)
        if b>a: s+=pmf_range(n,a,b)/n
    return s
def capreal(x): return lambda n: int(mp.floor(x*n))
def sigd(alpha):
    m=float(mu(alpha)); N=int(math.log(1e-17)/math.log(m))+10
    n=np.arange(1,N+1,dtype=float); cap=np.array([int(mp.floor(alpha*k)) for k in range(1,N+1)],dtype=float)
    return math.exp(-np.sum(betainc(cap+1,n,0.5)/n))
phi=(1+mp.sqrt(5))/2
print("differentiability test: alpha=[1;1^k,A,1,1,...]; quotient just beyond the convergent p_k/q_k vs Delta_k")
for (k,A) in [(8,10**4),(8,10**7),(9,10**7),(10,10**9),(11,10**9)]:
    # cf: a0=1, a1..ak = 1, a_{k+1}=A, then ones
    z=A+1/phi
    for _ in range(k): z=1+1/z
    al=1+1/z
    # convergents
    cf=[1]+[1]*k+[A]
    P=[1,cf[0]]; Q=[0,1]
    for a in cf[1:]:
        P.append(a*P[-1]+P[-2]); Q.append(a*Q[-1]+Q[-2])
    pk,qk=P[-2],Q[-2]; qk1=Q[-1]
    d=abs(al-mp.mpf(pk)/qk); side = -1 if mp.mpf(pk)/qk<al else 1
    C=sigd(al)/2; m=mu(al)
    N=qk+int(mp.log(mp.mpf(10)**(-14))/mp.log(m))
    eps=d*(1+mp.mpf(10)**(-6))
    if side<0: D=C*(1-mp.e**(-logdiff(capreal(al-eps),capreal(al),N)))
    else:      D=C*(mp.e**(logdiff(capreal(al),capreal(al+eps),N))-1)
    Delta=m**qk*qk1/mp.sqrt(qk)
    # quotient just before reaching the convergent (liminf sequence)
    eps2=d*(1-mp.mpf(10)**(-6))
    if side<0: D2=C*(1-mp.e**(-logdiff(capreal(al-eps2),capreal(al),N+2000)))
    else:      D2=C*(mp.e**(logdiff(capreal(al),capreal(al+eps2),N+2000))-1)
    print(" k=%d A=%g p/q=%d/%d side=%+d Delta=%s  (D/eps)/Delta=%s   C/sqrt(2pi a(a+1))=%s   quotient just short of convergent=%s"%(k,A,pk,qk,side,mp.nstr(Delta,5),mp.nstr(D/eps/Delta,6),mp.nstr(C/mp.sqrt(2*mp.pi*al*(al+1)),6),mp.nstr(D2/eps2,3)))
