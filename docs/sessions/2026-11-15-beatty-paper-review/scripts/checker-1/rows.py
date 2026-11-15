import mpmath as mp
mp.mp.dps = 20
def Cprod(p,q):
    r = mp.polyroots([1]+[0]*(p-1)+[-2]+[0]*(q-1)+[1], maxsteps=500, extraprec=300)
    ins=[z for z in r if abs(z)<1-mp.mpf(10)**-12]
    C=mp.re(mp.fprod(1-z for z in ins)); g=mp.fprod(abs(z) for z in ins)
    return C, C/(2*g)
def rows(p,q,M,strict):
    # T_m = sum of m geometrics (P(g)=2^-(g+1)); need T_m >= m q/p (or > if strict) for m=1..M
    cap = 2*M+200
    dist=[mp.mpf(0)]*(cap+1); dist[0]=mp.mpf(1)
    for m in range(1,M+1):
        new=[mp.mpf(0)]*(cap+1); run=mp.mpf(0)
        for t in range(cap+1):
            run = run/2 + dist[t]/2      # new[t] = sum_{s<=t} dist[s] 2^-(t-s+1)
            new[t]=run
        for t in range(cap+1):
            if (p*t < q*m) or (strict and p*t == q*m): new[t]=0
        dist=new
    return mp.fsum(dist)
for (p,q) in [(3,2),(5,2),(2,1),(5,3)]:
    C,Cm=Cprod(p,q)
    print(p,q,"C",mp.nstr(C,12),"rows",mp.nstr(rows(p,q,400,False),12),"| C^-",mp.nstr(Cm,12),"rows strict",mp.nstr(rows(p,q,400,True),12))
