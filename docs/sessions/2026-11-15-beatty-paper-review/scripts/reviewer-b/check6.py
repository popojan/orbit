import mpmath as mp
from math import gcd
mp.mp.dps=40
def w(n,k): return mp.exp(mp.loggamma(n+k)-mp.loggamma(n+1)-mp.loggamma(k+1)-(n+k)*mp.log(2))
def euler(alpha,B,mode):
    s=mp.mpf(0)
    for qq in range(1,B+1):
        pp=int(mp.floor(alpha*qq))+1
        while True:
            if mode=='sum' and pp+qq>B: break
            if mode=='q' and pp>40*qq: break
            if mode=='sum1' and pp+qq>B: break
            if gcd(pp,qq)==1:
                m=1
                while True:
                    if mode=='sum1' and m>1: break
                    t=w(m*qq,m*pp); s+=t; m+=1
                    if t<mp.mpf(10)**(-38): break
            pp+=1
    return mp.exp(-s)/2
c=mp.mpf('0.456356687899475922448526144706')
for B,mode in [(150,'sum'),(150,'sum1'),(200,'sum'),(36,'q'),(48,'q'),(150,'q')]:
    print(B,mode,mp.nstr(euler(mp.pi,B,mode)-c,3))
