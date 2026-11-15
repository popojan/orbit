import mpmath as mp
from math import comb
mp.mp.dps=50
def boundary(p,q):
    poly=[mp.mpf(0)]*(p+q+1); poly[0]=1
    for k in range(q+1): poly[p+q-k]-=comb(q,k)*2**k*(-1)**(q-k)
    r=mp.polyroots(poly,maxsteps=4000,extraprec=600)
    ts=[t for t in r if abs(t)<1-mp.mpf(10)**(-15)]
    assert len(ts)==q,(len(ts),q)
    rise=[(p*(j+1))//q-(p*j)//q for j in range(q)]
    def A(t,j):
        v=mp.mpf(1)
        for m in range(j): v*=(2*t-1)/t**(rise[m]+1)
        return v
    M=mp.matrix(q,q)
    for j in range(q):
        for i,t in enumerate(ts): M[j,i]=A(t,j)/t
    c=mp.lu_solve(M,mp.matrix([1]*q))
    rho=sum(c[i]*A(ts[i],1%q)*ts[i]**(p//q) for i in range(q))
    return (1-rho)/2, sorted([abs(x) for x in c]), ts
def prodform(P,Q):
    co=[0]*(P+Q+1); co[0]=1; co[P]=-2; co[P+Q]+=1
    r=mp.polyroots(co,maxsteps=4000,extraprec=600)
    ins=[y for y in r if abs(y)<1-mp.mpf(10)**(-15)]
    return mp.fprod([1-y for y in ins]), len(ins)
def rho(k): return mp.findroot(lambda t:t**(k+1)-2*t+1, 0.6)
for (k,d) in [(2,2),(2,3),(3,2),(3,3),(4,2),(2,5)]:
    C,cs,ts=boundary(k*d,d)
    print(k,d,"boundary:",mp.nstr(C,30)," 1-rho_k:",mp.nstr(1-rho(k),30)," |c_i|:",[mp.nstr(x,6) for x in cs]," prod:",mp.nstr(prodform(k*d,d)[0],30))
for (p,q,d,ref) in [(3,2,2,'0.251848165836286462914558364468'),(3,2,3,'0.251848165836286462914558364468'),(5,3,2,'0.284123009122526828348446255719')]:
    v,n=prodform(p*d,q*d); print(p,q,d,"n inside",n,mp.nstr(v,30),ref)
