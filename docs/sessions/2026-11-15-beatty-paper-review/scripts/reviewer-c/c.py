import mpmath as mp, math
mp.mp.dps=60
def mu(a): a=mp.mpf(a); return (a+1)**(a+1)/(2**(a+1)*a**a)
def pmf_range(n, lo, hi):
    # sum_{k=lo+1..hi} P(S_n=k), P(S_n=k)=C(n+k-1,k)2^{-(n+k)}
    if hi<=lo: return mp.mpf(0)
    k=lo+1
    t=mp.binomial(n+k-1,k)*mp.mpf(2)**(-(n+k))
    s=t
    for k in range(lo+2,hi+1):
        t=t*(n+k-1)/k/2
        s+=t
    return s
def logdiff(capA, capB, N):
    # log sigma_B - log sigma_A = sum_n P(capA(n) < S_n <= capB(n))/n, capA<=capB
    s=mp.mpf(0)
    for n in range(1,N+1):
        a=capA(n); b=capB(n)
        if b>a: s+=pmf_range(n,a,b)/n
    return s
def capreal(x): return lambda n: int(mp.floor(x*n))
def caprat(p,q,strict=False):
    return (lambda n: (p*n)//q - (1 if (strict and (p*n)%q==0) else 0))
def sigma_real(x, N):
    s=mp.mpf(0)
    for n in range(1,N+1):
        c=int(mp.floor(x*n))
        s+= mp.betainc(c+1,n,0,mp.mpf(1)/2,regularized=True)/n
    return mp.e**(-s)
def b(p,q): return mp.binomial(p+q,p)/(p+q)/mp.mpf(2)**(p+q)
def Lam(p,q):
    s=mp.mpf(0)
    for m in range(1,200):
        t=mp.binomial(m*(p+q),m*p)/(m*(p+q))/mp.mpf(2)**(m*(p+q)); s+=t
        if t<mp.mpf(10)**(-55): break
    return s

for name,al,low,up in [("sqrt2",mp.sqrt(2),[(41,29),(140,99),(239,169)],[(99,70),(338,239)]),
                       ("phi",(1+mp.sqrt(5))/2,[(55,34),(144,89)],[(89,55),(233,144)])]:
    m=mu(al); N=int(mp.log(mp.mpf(10)**(-40))/mp.log(m))+20
    C=sigma_real(al,N)/2
    print(name,"C=",mp.nstr(C,32),"mu=",mp.nstr(m,8),"N=",N)
    for side,lst in (("-",low),("+",up)):
        for (p,q) in lst:
            r=mp.mpf(p)/q; d=abs(al-r)
            for eps in (d*mp.mpf('1.05'), d*2):   # eps slightly above d and 2d (check same plateau)
                if side=="-":
                    D = C*(1-mp.e**(-logdiff(capreal(al-eps),capreal(al),N)))
                else:
                    D = C*(mp.e**(logdiff(capreal(al),capreal(al+eps),N))-1)
                # J(r): C^-(r), 
                if side=="-":
                    # C(r) = C(al)*exp(-logdiff(caprat, capreal(al))) ; C^-(r)=C(r)*exp(-Lam)
                    Cr=C*mp.e**(-logdiff(caprat(p,q),capreal(al),N))
                else:
                    Cr=C*mp.e**(logdiff(capreal(al),caprat(p,q),N))
                Cm=Cr*mp.e**(-Lam(p,q)); J=Cr-Cm
                asym=C*m**q/mp.sqrt(2*mp.pi*al*(al+1))/mp.mpf(q)**1.5
                print("  side",side,p,q,"eps/d=%.2f"%float(eps/d),"D=",mp.nstr(D,12),"D/J-1=",mp.nstr(D/J-1,4),"D/asym-1=",mp.nstr(D/asym-1,4),
                      " J/(C- b)-1=",mp.nstr(J/(Cm*b(p,q))-1,4)," mu^q/2^1.5=",mp.nstr(m**q/2**1.5,4),
                      " (log(1/D)-q log(1/mu))/log q=",mp.nstr((mp.log(1/D)-q*mp.log(1/m))/mp.log(q),5))
# convergent errors at phi
al=(1+mp.sqrt(5))/2; m=mu(al); N=int(mp.log(mp.mpf(10)**(-45))/mp.log(m))+20
C=sigma_real(al,N)/2
for (p,q) in [(8,5),(21,13),(55,34),(89,55),(144,89),(233,144),(377,233)]:
    if mp.mpf(p)/q<al:
        Cr=C*mp.e**(-logdiff(caprat(p,q),capreal(al),N))
    else:
        Cr=C*mp.e**(logdiff(capreal(al),caprat(p,q),N))
    print(p,q,"|C(r)-C(phi)|=",mp.nstr(abs(Cr-C),5)," q^-1.5 mu^q *C*0.1938=",mp.nstr(C*m**q/mp.sqrt(2*mp.pi*al*(al+1))/mp.mpf(q)**1.5,5))
