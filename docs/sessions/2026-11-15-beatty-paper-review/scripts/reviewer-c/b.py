import numpy as np, math
from scipy.special import betainc
from scipy.optimize import brentq
from scipy.signal import lfilter

def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
def sa_sigma(alpha, strict=False, tol=1e-17):
    m=mu(alpha); N=int(math.log(tol)/math.log(m))+10
    n=np.arange(1,N+1,dtype=np.float64)
    an = alpha*n
    if strict:
        cap=np.ceil(an-1e-12)-1   # S_n >= alpha n  <=> S_n > ceil(alpha n)-1
    else:
        cap=np.floor(an+1e-12)
    # P(S_n > cap) = 1 - I_{1/2}(n, cap+1) = I_{1/2}(cap+1, n)
    t = betainc(cap+1, n, 0.5)
    return math.exp(-np.sum(t/n))
def sa_sigma_frac(p,q,strict=False,tol=1e-17):
    a=p/q; m=mu(a); N=int(math.log(tol)/math.log(m))+10
    n=np.arange(1,N+1)
    fl=(p*n)//q
    cap = fl - ((p*n)%q==0) if strict else fl
    t=betainc(cap+1.0, n.astype(float), 0.5)
    return math.exp(-np.sum(t/n))
def rho0(a):
    return brentq(lambda r: r**(a+1)-2*r+1, 0.5+1e-15, 1-1e-9*(a-1)) if a>1.0000001 else None
def rootprod(p,q):
    c=np.zeros(p+q+1); c[0]=1; c[p]=-2; c[p+q]=1   # y^{p+q} - 2 y^q + 1 (highest first)
    r=np.roots(c)
    # polish
    for _ in range(30):
        f=r**(p+q)-2*r**q+1; fp=(p+q)*r**(p+q-1)-2*q*r**(q-1)
        r=r-f/fp
    ins=r[np.abs(r)<1-1e-9]
    return np.prod(1-ins).real, len(ins)

print("check SA vs known: C(3/2)",sa_sigma_frac(3,2)/2, "C-(3/2)", sa_sigma_frac(3,2,True)/2, rootprod(3,2))
print("C(2)",sa_sigma_frac(2,1)/2, 1-1/((1+5**.5)/2), rootprod(2,1))
print("C(sqrt2)",sa_sigma(2**.5)/2,"C(phi)",sa_sigma((1+5**.5)/2)/2, "C(e)",sa_sigma(math.e)/2,"C(pi)",sa_sigma(math.pi)/2)

print("\n grid: alpha, Lund, half-2^-a, Lband, C-, C, U ; flags")
grid=[1.02,1.05,1.1,1.2,4/3,2**.5,1.5,(1+5**.5)/2,3**.5,1.9,2.0,2.2,math.e,3.0,math.pi,3.5,4.0,5.3,7.5]
for a in grid:
    r0=rho0(a)
    C=sa_sigma(a)/2; Cm=sa_sigma(a,True)/2
    Lb=(1-r0**a)/2; U=1-r0; lund=(1-math.exp(-4*a*(a-1)/(a+1)**2))/2; el=0.5-2**(-a)
    ok = (Lb<=Cm+1e-13) and (C<=U+1e-13) and lund<=C and el<=C
    print("%.5f lund=%.6f el=%.6f Lb=%.6f C-=%.9f C=%.9f U=%.9f"%(a,lund,el,Lb,Cm,C,U), ok, "Lb>=el:",Lb>=el,"Lb>=lund:",Lb>=lund, "U-C=%.2e"%(U-C))
# is Lband always >= max(el,lund)?
aa=np.linspace(1.0005,40,200000)
worst=1e9; worst2=1e9
for a in aa[::50]:
    r0=brentq(lambda r: r**(a+1)-2*r+1, 0.5, 1-1e-7*(a-1))
    Lb=(1-r0**a)/2
    worst=min(worst,Lb-(0.5-2**(-a))); worst2=min(worst2,Lb-(1-math.exp(-4*a*(a-1)/(a+1)**2))/2)
print("min(Lband - elementary)=",worst," min(Lband - Lundberg)=",worst2)

print("\n q*C((q+1)/q):")
for q in [2,3,5,7,10,15,20,30,50,80,120,200,300]:
    val,k=rootprod(q+1,q)
    s = sa_sigma_frac(q+1,q)/2 if q<=30 else float('nan')
    a=(q+1)/q; r0=rho0(a)
    print(q, "roots:",q*val, k, " SA:",q*s, " q*U=",q*(1-r0)," q*L=",q*(1-r0**a)/2)
