from mpmath import mp, mpf, pi, log, floor
mp.dps = 60
a=[]; x=+pi
for _ in range(12):
    k=int(floor(x)); a.append(k); x=1/(x-k)
print("cf", a)
p=[1,a[0]]; q=[0,1]          # index shift: p[n+1]=p_n
for k in a[1:]:
    p.append(k*p[-1]+p[-2]); q.append(k*q[-1]+q[-2])
P=lambda n:p[n+1]; Q=lambda n:q[n+1]
print("conv", [(P(n),Q(n)) for n in range(6)])
al=float(pi); mu=(al+1)**(al+1)/(2**(al+1)*al**al)
print("mu(pi)=",mu, "mu^113=",mu**113, "mu^7=",mu**7)
tau=[(n, a[n+1], float(log(a[n+1])/log(Q(n)))) for n in range(1,8)]
print("tau_n = log a_{n+1}/log q_n:", tau)
# best one-sided approximations with distances
def fam(n):
    out=[]
    for m in range(1,a[n+1]+1):
        pp=P(n-1)+m*P(n); qq=Q(n-1)+m*Q(n)
        out.append((qq,pp,abs(pi-mpf(pp)/qq)))
    return out
for side,par in (("lower",1),("upper",0)):
    L=[] if par else [(1,3,pi-3)]
    for n in range(par,6,2): L+=fam(n)
    print(side)
    prev=None
    for (qq,pp,d) in L:
        if qq in (1,7,106,113,219,332,33102,33215,66317) or qq in (106+113*146,):
            hi = prev if prev else None
            th_lo=float(log(qq)/log(1/d)); th_hi=float(log(qq)/log(1/hi)) if hi and hi<1 else None
            print(f"  q={qq} p={pp} plateau eps in ({float(d):.3e}, {float(hi) if hi else None}]  theta from {th_hi} down to {th_lo}")
        prev=d
# asymmetry at eps = 1e-6
eps=mpf(10)**-6
def qside(L):
    for (qq,pp,d) in L:
        if d<eps: return qq,pp
low=[(1,3,pi-3)]+fam(1)+fam(3); up=fam(0)+fam(2)+fam(4)
ql,qu=qside(low),qside(up)
print("eps=1e-6: q_-",ql,"q_+",qu, "ratio log(1/D) ~", ql[0]/qu[0], "D+~mu^q:",mu**qu[0],"log10 D- ~",ql[0]*float(log(mu))/2.302585)
