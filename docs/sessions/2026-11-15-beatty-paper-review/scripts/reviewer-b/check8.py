import gmpy2, mpmath as mp
from gmpy2 import mpfr
from math import comb
gmpy2.get_context().precision=200
mp.mp.dps=40
def c1(p,q,N):
    old=[mpfr(1)]; tot=mpfr(0)
    for x in range(1,N+1):
        m=(p*x)//q; L=len(old)
        pru=sum(old[k]/mpfr(2)**(m+1-k) for k in range(L))
        tau=x-1; u=m+1; R=tau+u; Dd=tau-u
        tot+=pru*(Dd+mpfr(Dd*Dd-R)/2)
        new=[None]*(m+1); prev=mpfr(0)
        for k in range(m+1):
            prev=((old[k] if k<L else 0)+prev)/2; new[k]=prev
        old=new
    return tot/2
for k,N in [(2,700),(3,300),(4,200),(5,200)]:
    print("c1(%d) DP = {0:.20f}".format(c1(k,1,N))%k)
print("c1(3/2) DP = {0:.20f}".format(c1(3,2,2500)))
# meanders: steps +p,-q ; m_l/2^l -> C ; (1-2z)M(z) = prod(1-u_i(z))
def meander(p,q,L):
    cur={0:1}; res=[1]
    for l in range(L):
        nx={}
        for h,c in cur.items():
            nx[h+p]=nx.get(h+p,0)+c
            if h-q>=0: nx[h-q]=nx.get(h-q,0)+c
        cur=nx; res.append(sum(cur.values()))
    return res
for (p,q,Cref) in [(3,2,'0.25184816583628646291'),(5,3,'0.28412300912252682835'),(2,1,'0.38196601125010515180')]:
    ms=meander(p,q,600)
    z=mp.mpf('0.3')
    lhs=(1-2*z)*mp.fsum(mp.mpf(m)*z**l for l,m in enumerate(ms))
    co=[0]*(p+q+1); co[0]=z; co[p]=-1; co[p+q]+=z   # z u^{p+q} - u^q + z
    rts=mp.polyroots(co,maxsteps=500,extraprec=200)
    ins=[u for u in rts if abs(u)<1]
    print(p,q,"small roots:",len(ins)," (1-2z)M(z)=",mp.nstr(lhs,25)," prod(1-u_i)=",mp.nstr(mp.fprod([1-u for u in ins]),25), " m_600/2^600=",mp.nstr(mp.mpf(ms[600])/mp.mpf(2)**600,15)," C=",Cref)
