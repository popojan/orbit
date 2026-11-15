import numpy as np, math
from scipy.special import betainc
from scipy.signal import lfilter
def mu(a): return (a+1)**(a+1)/(2**(a+1)*a**a)
def sa(p,q,strict=False,tol=1e-17):
    a=p/q; m=mu(a); N=int(math.log(tol)/math.log(m))+10
    n=np.arange(1,N+1); fl=(p*n)//q
    cap = fl - ((p*n)%q==0) if strict else fl
    return math.exp(-np.sum(betainc(cap+1.0, n.astype(float), 0.5)/n))/2
def dp(p,q,strict,M):
    old=np.array([1.0])
    for n in range(1,M+1):
        cap=(p*n)//q - (1 if (strict and (p*n)%q==0) else 0)
        o=np.zeros(cap+1); m=min(cap+1,len(old)); o[:m]=old[:m]
        old=lfilter([0.5],[1,-0.5],o)
    return old.sum()/2
for (p,q) in [(3,2),(4,3),(5,3),(6,5),(7,5),(8,5),(10,7),(5,2),(7,2)]:
    C=sa(p,q); Cm=sa(p,q,True)
    M=int(30/abs(math.log(mu(p/q))))
    if M<6000:
        Cd=dp(p,q,False,M); Cmd=dp(p,q,True,M)
    else: Cd=Cmd=float('nan')
    print(p,q,"C-=%.6f C=%.6f J=%.5f q2J=%.4f | DP: C-=%.6f C=%.6f"%(Cm,C,C-Cm,q*q*(C-Cm),Cmd,Cd))
