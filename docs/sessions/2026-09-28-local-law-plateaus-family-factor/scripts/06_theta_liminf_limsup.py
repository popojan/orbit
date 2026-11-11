# liminf/limsup of theta = log q_-/+(eps) / log(1/eps) per side, per level, exact arithmetic
from fractions import Fraction as F
from math import log
def lg(x):  # log of a positive Fraction, safe for huge ints
    return log(x.numerator) - log(x.denominator) if isinstance(x,F) else log(x)
def run(name, rule, N=13, tail=6):
    a=[1]; p=[1,1]; q=[0,1]
    for n in range(N+tail):
        k = rule(n, q[-1]) if n < N else 1
        a.append(k); p.append(k*p[-1]+p[-2]); q.append(k*q[-1]+q[-2])
    al=F(p[-1],q[-1]); P=lambda n:p[n+1]; Q=lambda n:q[n+1]
    print(name)
    for n in range(4, N-1):
        side = "lower" if n%2 else "upper"          # side of s_{n,m} and of p_{n+1}/q_{n+1}
        an=a[n+1]
        d=lambda m: abs(al-F(P(n-1)+m*P(n), Q(n-1)+m*Q(n)))
        ms = sorted(set([1,2,an] + [max(1,an*j//64) for j in range(1,65)]))
        ths=[]
        for m in ms:
            qq=Q(n-1)+m*Q(n)
            ths.append((lg(qq)/-lg(d(m-1)), lg(qq)/-lg(d(m))))   # plateau top, bottom
        kap = lambda j: -lg(abs(al-F(P(j),Q(j))))/lg(Q(j))        # quality of p_j/q_j
        print(f"  n={n:2d} {side} a={an:.3g}  max theta={max(t for t,_ in ths):.4f}"
              f"  [1-1/k(n-1)={1-1/kap(n-1):.4f}, 1-1/k(n)={1-1/kap(n):.4f}]"
              f"  min theta={min(b for _,b in ths):.4f}  [1/k(n+1)={1/kap(n+1):.4f}]")
run("all a_{n+1}=q_n  (kappa=3 both sides): expect min->1/3, max->2/3", lambda n,q: max(1,q))
run("big quotient only for even n+1: convergents p_n/q_n, n odd (above alpha) are the good ones",
    lambda n,q: max(1,q) if n%2==0 else 2, N=17)
