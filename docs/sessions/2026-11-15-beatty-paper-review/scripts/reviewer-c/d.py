import mpmath as mp, numpy as np, math
mp.mp.dps=30
# 1. polynomials for 3/2
J=mp.mpf('0.027292283994')
# high precision J(3/2), ratio via series
def Lam(p,q):
    s=mp.mpf(0)
    for m in range(1,400):
        t=mp.binomial(m*(p+q),m*p)/(m*(p+q))/mp.mpf(2)**(m*(p+q)); s+=t
        if t<mp.mpf(10)**(-28): break
    return s
ratio=mp.e**Lam(3,2)
print("ratio",ratio,"poly:",ratio**6+2*ratio**5+16*ratio**3+32*ratio-64)
# C(3/2) via root product y^5-2y^2+1
r=mp.polyroots([1,0,0,-2,0,1],maxsteps=200,extraprec=200)
C=mp.mpf(1)
for y in r:
    if abs(y)<1-mp.mpf(10)**(-10): C*= (1-y)
C=C.real; Cm=C/ratio; J=C-Cm
print("C(3/2)",C,"J",J, "Jpoly:",64*J**6-896*J**5+4336*J**4-7688*J**3+2100*J**2-528*J+13)
# 2. floor-free series
def rho0(a): 
    return mp.findroot(lambda r: r**(a+1)-2*r+1, (mp.mpf('0.5'),mp.mpf(1)-mp.mpf(a-1)/10**6), solver='anderson') 
from scipy.special import betainc
from scipy.optimize import brentq
def r0f(a): return brentq(lambda r: r**(a+1)-2*r+1, 0.5+1e-15, 1-1e-9*(a-1))
for a in [1.3,2**.5,1.5,2.0,math.pi]:
    n=np.arange(1,6000,dtype=float)
    U=0.5*math.exp(-np.sum(betainc(a*n+1,n,0.5)/n)); L=0.5*math.exp(-np.sum(betainc(a*n,n,0.5)/n))
    r=r0f(a)
    print(a,"U series",U,"1-rho0",1-r,"  L series",L,"(1-rho0^a)/2",(1-r**a)/2)
# 3. integrals
I1=mp.quad(lambda a: mp.mpf(r0f(float(a)))**(a+1), [1,1.001,1.01,1.1,1.5,2,3,5,10,20,60])
I2=mp.quad(lambda a: mp.mpf(r0f(float(a)))**(a), [1,1.001,1.01,1.1,1.5,2,3,5,10,20,60])
print("1+int rho0^(a+1)=",1+I1," 1+int rho0^a=",1+I2)
# slack
def rootprod(p,q):
    c=np.zeros(p+q+1); c[0]=1; c[p]=-2; c[p+q]=1
    rr=np.roots(c)
    for _ in range(30):
        f=rr**(p+q)-2*rr**q+1; fp=(p+q)*rr**(p+q-1)-2*q*rr**(q-1); rr=rr-f/fp
    ins=rr[np.abs(rr)<1-1e-9]; return np.prod(1-ins).real
for (p,q) in [(8,7),(41,7)]:
    a=p/q; C=rootprod(p,q); rho=1-2*C; r=r0f(a); print(p,q,"slack",(rho-r**(a+1))/rho)
