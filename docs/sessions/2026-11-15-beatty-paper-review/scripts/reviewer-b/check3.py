import gmpy2, mpmath as mp, sys, math
from gmpy2 import mpfr
gmpy2.get_context().precision=260
mp.mp.dps=80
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
def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
alph={'sqrt2':mp.sqrt(2),'phi':(1+mp.sqrt(5))/2,'sqrt3':mp.sqrt(3),'I0/I1':mp.besseli(0,2)/mp.besseli(1,2),'e':mp.e,'pi':mp.pi}
for nm,a in alph.items():
    af=float(a); N=min(int(33*math.log(10)/abs(math.log(mu(af))))+5,2400)
    fl=lambda n:int(mp.floor(a*n))
    sig=survDP(fl,N)
    print(nm,"N=",N,"mu=%.4f"%mu(af),"C= {0:.31f}".format(sig/2)," tail bd %.2e"%(mu(af)**N/(1-mu(af))))
