import mpmath as mp
mp.mp.dps=90
def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
def pmf_range(n, lo, hi):
    if hi<=lo: return mp.mpf(0)
    k=lo+1; t=mp.binomial(n+k-1,k)*mp.mpf(2)**(-(n+k)); s=t
    for k in range(lo+2,hi+1):
        t=t*(n+k-1)/k/2; s+=t
    return s
def logdiff(capA, capB, N, n0=1):
    s=mp.mpf(0)
    for n in range(n0,N+1):
        a=capA(n); b=capB(n)
        if b>a: s+=pmf_range(n,a,b)/n
    return s
def capreal(x): return lambda n: int(mp.floor(x*n))
def caprat(p,q,strict=False): return (lambda n: (p*n)//q - (1 if (strict and (p*n)%q==0) else 0))
def Lam(p,q):
    s=mp.mpf(0)
    for m in range(1,60):
        t=mp.binomial(m*(p+q),m*p)/(m*(p+q))/mp.mpf(2)**(m*(p+q)); s+=t
    return s
phi=(1+mp.sqrt(5))/2
z=534361+1/phi
for a in (81,4,2,1): z=a+1/z
al=z
print("alpha=",mp.nstr(al,20),"mu=",mp.nstr(mu(al),8))
N=7000
for m in (1,3):
    p,q=13+1056*m, 9+731*m
    r=mp.mpf(p)/q; d=al-r
    for f in ('1.05','2.5'):
        eps=d*mp.mpf(f)
        Delta=logdiff(capreal(al-eps),capreal(al),N)      # log C(al) - log C(al-eps)
        # C^-(r)/C(al) = exp(-logdiff(strict r, al)) ; J/C(al) = that*(e^Lam -1)
        Jrel=mp.e**(-logdiff(caprat(p,q,True),capreal(al),N))*(mp.e**Lam(p,q)-1)
        Drel=1-mp.e**(-Delta)
        print("m=",m,"q=",q,"eps/d=",f,"D/J-1=",mp.nstr(Drel/Jrel-1,5), " mu^731=",mp.nstr(mu(al)**731,3)," mu^9=",mp.nstr(mu(al)**9,3))
