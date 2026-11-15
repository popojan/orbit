import numpy as np, math
from scipy.optimize import brentq
from scipy.integrate import quad
from scipy.special import betainc
def r0f(a): return brentq(lambda r: r**(a+1)-2*r+1, 0.5, 1-0.3*(a-1)/(a*(a+1)), xtol=1e-16)
I1=sum(quad(lambda a: r0f(a)**(a+1), lo,hi,epsabs=1e-12)[0] for lo,hi in [(1+1e-10,1.01),(1.01,1.5),(1.5,3),(3,8),(8,60)])
I2=sum(quad(lambda a: r0f(a)**(a), lo,hi,epsabs=1e-12)[0] for lo,hi in [(1+1e-10,1.01),(1.01,1.5),(1.5,3),(3,8),(8,60)])
print(1+I1,1+I2)
def rootprod(p,q):
    c=np.zeros(p+q+1); c[0]=1; c[p]=-2; c[p+q]=1
    rr=np.roots(c)
    for _ in range(30):
        f=rr**(p+q)-2*rr**q+1; fp=(p+q)*rr**(p+q-1)-2*q*rr**(q-1); rr=rr-f/fp
    ins=rr[np.abs(rr)<1-1e-9]; return np.prod(1-ins).real
for (p,q) in [(8,7),(41,7)]:
    a=p/q; C=rootprod(p,q); rho=1-2*C; r=r0f(a); print(p,q,"slack",(rho-r**(a+1))/rho)
# E[alpha*] = 1 + int (1-2C) ; crude numeric with SA series
def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
def sig(alpha):
    m=mu(alpha); N=min(int(math.log(1e-13)/math.log(m))+10, 4_000_000)
    n=np.arange(1,N+1,dtype=float); cap=np.floor(alpha*n)
    return math.exp(-np.sum(betainc(cap+1,n,0.5)/n))
xs=np.concatenate([np.linspace(1.003,1.2,400),np.linspace(1.2,3,1800)[1:],np.linspace(3,12,1800)[1:]])
ys=np.array([1-sig(x) for x in xs])
est=np.trapezoid(ys,xs)+ (1.003-1)*1.0
print("E[alpha*] approx (trapezoid, pure-jump integrand so crude):",1+est)
