from fractions import Fraction as Fr
from math import comb
import mpmath as mp
import numpy as np
mp.mp.dps = 40
from t1 import count

def roots_master(p,q):
    # (2t-1)^q - t^(p+q)
    c = [mp.mpf(0)]*(p+q+1)   # coefficients ascending
    for i in range(q+1):
        c[i] += comb(q,i)*(2**i)*((-1)**(q-i))
    c[p+q] -= 1
    return mp.polyroots(list(reversed(c)), maxsteps=500, extraprec=200)

def Cboundary(p,q):
    rts = roots_master(p,q)
    sub = [t for t in rts if abs(t) < 1 - mp.mpf(10)**-15]
    assert len(sub)==q, (len(sub), q)
    r = [(p*(j+1))//q - (p*j)//q for j in range(q)]
    def A(t,j):
        a = mp.mpf(1)
        for m in range(j):
            a *= (2*t-1)/t**(r[m]+1)
        return a
    M = mp.matrix(q,q)
    for j in range(q):
        for i,t in enumerate(sub):
            M[j,i] = A(t,j)/t
    c = mp.lu_solve(M, mp.matrix([1]*q))
    s0 = p//q; j0 = 1 % q
    rho = sum(c[i]*A(t,j0)*t**s0 for i,t in enumerate(sub))
    return (1-rho)/2, sub, rts

def Cprod(p,q):
    c = [0]*(p+q+1); c[p+q]=1; c[q]-=2; c[0]+=1
    rts = mp.polyroots(list(reversed(c)), maxsteps=500, extraprec=200)
    ins = [y for y in rts if abs(y) < 1 - mp.mpf(10)**-15]
    assert len(ins)==q
    pr = mp.mpf(1)
    for y in ins: pr *= (1-y)
    return pr

def survival(p,q,N=4000):
    # free fair-coin gap walk, s = floor(p(tau+1)/q) - u ; survival prob via truncated DP in float
    # process by column: state = gap distribution upon arriving at column x (after right-step)
    import numpy as np
    S=lambda x:(p*x)//q
    cap = 400
    dist = np.zeros(cap+1); dist[min(S(1),cap)] = 1.0   # gap at x=1
    safe = 0.0
    for x in range(1, N):
        # at column x with gap g: number of ups before next right ~ Geometric; ruin if ups > g
        # after j ups (prob 2^-(j+1)), gap g-j, then right adds rise
        rise = S(x+1)-S(x)
        new = np.zeros(cap+1)
        for g in range(cap+1):
            w = dist[g]
            if w == 0: continue
            if g == cap:
                safe += w; continue
            for j in range(g+1):
                ng = min(g-j+rise, cap)
                new[ng] += w*0.5**(j+1)
        dist = new
    return safe + dist.sum()

for (p,q) in [(2,1),(3,1),(3,2),(5,3),(4,3),(5,2),(7,3),(7,4),(5,4)]:
    Cb, sub, rts = Cboundary(p,q)
    Cp = Cprod(p,q)
    sv = survival(p,q, N=1500)
    print(p,q, "boundary", mp.nstr(Cb,15), "prod", mp.nstr(Cp,15), "surv/2", sv/2)
    for n in [400,1600]:
        a = count(p,q,n)
        print("    n",n, float(Fr(a, comb(2*n-1,n-1)))/2)
    print("    sub-unit roots:", [mp.nstr(t,8) for t in sub], " others |t|:", [mp.nstr(abs(t),6) for t in rts if abs(t)>=1-1e-12])
