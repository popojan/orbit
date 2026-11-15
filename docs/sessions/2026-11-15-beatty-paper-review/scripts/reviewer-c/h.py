import numpy as np, math
from math import comb, lgamma, log, exp, sqrt, pi, floor
from scipy.special import betainc
from scipy.signal import lfilter
from scipy.optimize import brentq
def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
def r0f(a): return brentq(lambda r: r**(a+1)-2*r+1, 0.5, 1-0.3*(a-1)/(a*(a+1)), xtol=1e-16)
def sig(alpha,tol=1e-17):
    m=mu(alpha); N=int(math.log(tol)/math.log(m))+10
    n=np.arange(1,N+1,dtype=float); cap=np.floor(alpha*n+1e-13)
    return math.exp(-np.sum(betainc(cap+1,n,0.5)/n))
# 1. slack identity  U-C = 1/2 sum_x F_x (1-rho0^{frac(alpha x)})
print("1. slack identity")
for a in [1.1,1.25,2**.5,1.5,(1+5**.5)/2,2.0,2.5,math.pi]:
    r0=r0f(a); M=int(34/abs(log(mu(a))))+20
    old=np.array([1.0]); prev=1.0; s=0.0; EX=0.0
    for x in range(1,M+1):
        cap=int(floor(a*x+1e-12)); o=np.zeros(cap+1); m=min(cap+1,len(old)); o[:m]=old[:m]
        old=lfilter([0.5],[1,-0.5],o); cur=old.sum(); F=prev-cur; prev=cur
        fr=a*x-floor(a*x+1e-12); fr=max(fr,0.0)
        s+=F*(1-r0**fr)
    C=prev/2; U=1-r0
    print("  a=%.5f U-C=%.12f  half-sum=%.12f"%(a,U-C,s/2))
# 2. P(X>x) at slope 1 : survive x columns with cap n
print("2. slope-1 survival * sqrt(x), bound 3")
old=np.array([1.0]); mx=0
for x in range(1,3001):
    o=np.zeros(x+1); m=min(x+1,len(old)); o[:m]=old[:m]
    old=lfilter([0.5],[1,-0.5],o); v=old.sum()*sqrt(x); mx=max(mx,v)
    if x in (1,2,5,10,100,1000,3000): print("  x=%d  P*sqrt(x)=%.4f"%(x,v))
print("  max over x<=3000:",mx, " 2/sqrt(pi)=",2/sqrt(pi))
# 3. C >= U(1-6 sqrt(a-1)), U bounds
print("3. alpha->1")
for a in [1.001,1.003,1.01,1.02,1.05,1.1,1.25,1.5,2.0]:
    r0=r0f(a); U=1-r0; C=sig(a,1e-13)/2 if a>1.0025 else float('nan')
    lo=2*(a-1)/(a*(a+1)); hi=2**(a-1)*lo
    print("  a=%.3f U=%.8f in [%.8f,%.8f] %s  (U-C)/(U sqrt(a-1))=%.4f"%(a,U,lo,hi,lo<=U<=hi,(U-C)/(U*sqrt(a-1))))
# 4. eps = 2^{-3/2} mu^q (1+O(1/q)); 5. Robbins
print("4/5. eps and Robbins")
def lb(P,Q): return lgamma(P+Q)-lgamma(P+1)-lgamma(Q+1)-(P+Q)*log(2)
worst=0; worstR=(1,0)
import mpmath as mp
mp.mp.dps=40
for (p,q) in [(3,2),(5,3),(8,5),(13,8),(21,13),(55,34),(144,89),(7,5),(17,12),(41,29),(99,70),(239,169),(11,4),(30,11),(101,37),(6,5),(23,19),(121,100),(301,150),(5,1),(11,2),(111,20),(503,400)]:
    a=p/q; m=mu(a)
    b=mp.e**lb(p,q)
    Lam=sum(mp.e**lb(k*p,k*q) for k in range(1,400))
    eps=(mp.e**Lam-1-b)/b
    lead=mp.mpf(m)**q/mp.mpf(2)**1.5
    rob=float(b)*q**1.5*m**(-q)*sqrt(2*pi*a*(a+1)) if m**q>1e-300 else float('nan')
    print("  %d/%d q(eps/lead-1)=%.4f  eps=%.3e  robbins factor=%.8f in (%.8f,1): %s"%(p,q,float(q*(eps/lead-1)),float(eps),rob,exp(-1/(6*q)),exp(-1/(6*q))<rob<1))
# 8. inequalities
aa=np.linspace(1,60,600001)
print("8. max of 2^-a+2^-1/a:",np.max(2.0**(-aa)+2.0**(-1/aa)))
mn=1e9
for a in np.linspace(1.0001,60,6000):
    mn=min(mn, -log(r0f(a)) - 4*(a-1)/(a+1)**2)
print("   min ln(1/rho0) - 4(a-1)/(a+1)^2 :",mn)
