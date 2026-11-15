import gmpy2, mpmath as mp, math
from gmpy2 import mpfr
from math import gcd
gmpy2.get_context().precision=200
# c1(3/2) from the ruin formula
def c1(p,q,N):
    old=[mpfr(1)]; tot=mpfr(0); pr=mpfr(0)
    for x in range(1,N+1):
        m=(p*x)//q
        # ruin in column x: from S_{x-1}=k, need m+1-k consecutive ups
        L=len(old)
        pru=sum(old[k]/mpfr(2)**(m+1-k) for k in range(L))
        tau=x-1; u=m+1; R=tau+u; Dd=tau-u
        tot+=pru*(Dd+mpfr(Dd*Dd-R)/2); pr+=pru
        new=[None]*(m+1); prev=mpfr(0)
        for k in range(m+1):
            prev=((old[k] if k<L else 0)+prev)/2
            new[k]=prev
        old=new
    return tot/2, pr
v,pr=c1(3,2,1500); print("c1(3/2)= {0:.12f}  ruin prob {1:.15f}".format(v,pr))
v,pr=c1(2,1,600); print("c1(2)= {0:.12f}  ruin prob {1:.15f}".format(v,pr))
# Euler product truncated at p+q<=150
mp.mp.dps=40
def w(n,k): return mp.exp(mp.loggamma(n+k)-mp.loggamma(n+1)-mp.loggamma(k+1)-(n+k)*mp.log(2))
def euler(alpha,B):
    s=mp.mpf(0)
    for qq in range(1,B):
        for pp in range(qq+1,B-qq+1):
            if gcd(pp,qq)!=1 or mp.mpf(pp)/qq<=alpha: continue
            m=1
            while True:
                t=w(m*qq,m*pp); s+=t; m+=1
                if t<mp.mpf(10)**(-38): break
    return mp.exp(-s)/2
ref={'pi':(mp.pi,mp.mpf('0.456356687899475922448526144706')),'sqrt3':(mp.sqrt(3),mp.mpf('0.289006102306664587538303450346')),'sqrt2':(mp.sqrt(2),mp.mpf('0.210868174592091049628512311019'))}
for nm,(a,c) in ref.items():
    e=euler(a,150); print(nm, mp.nstr(e,20), "diff", mp.nstr(e-c,3))
