import mpmath as mp
mp.mp.dps=40
def sig(p,q,strict):
    a=mp.mpf(p)/q; m=(a+1)**(a+1)/(2**(a+1)*a**a); N=int(mp.log(mp.mpf(10)**(-22))/mp.log(m))+5
    s=mp.mpf(0)
    for n in range(1,N+1):
        cap=(p*n)//q-(1 if (strict and (p*n)%q==0) else 0)
        s+=mp.betainc(cap+1,n,0,mp.mpf(1)/2,regularized=True)/n
    return mp.e**(-s)
for (p,q) in [(3,2),(4,3),(5,3),(6,5),(7,5),(8,5),(10,7)]:
    C=sig(p,q,False)/2; Cm=sig(p,q,True)/2
    print(p,q,mp.nstr(Cm,9),mp.nstr(C,9),mp.nstr(C-Cm,7),mp.nstr(q*q*(C-Cm),6))
