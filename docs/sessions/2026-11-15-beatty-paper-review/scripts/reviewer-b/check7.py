import gmpy2, mpmath as mp, math
from gmpy2 import mpfr
gmpy2.get_context().precision=200
mp.mp.dps=50
def refl(below, N):
    # exp(-sum_n P(S_n <= below(n))/n), below(n) = largest integer k counted
    s=mpfr(0)
    for n in range(1,N+1):
        m=below(n)
        if m<0: continue
        T=n+m  # P(S_n<=m)= P(Bin(T,1/2)>=n) = sum_{j=0}^{m} C(T,j)/2^T
        c=1; tot=0
        for j in range(0,m+1):
            tot+=c; c=c*(T-j)//(j+1)
        s+=mpfr(tot)/(mpfr(2)**T)/n
    return gmpy2.exp(-s)
# alpha=3/2: S_n < 2n/3  -> S_n <= ceil(2n/3)-1 ; S_n <= 2n/3 -> floor(2n/3)
print("C(3/2)  {0:.30f}".format(refl(lambda n:-(-2*n//3)-1,2500)), " ref 0.251848165836286462914558364468")
print("C-(3/2) {0:.30f}".format(refl(lambda n:(2*n)//3,2500)), " ref 0.224555881841896844275449608728")
r2=mp.sqrt(2)
print("C(sqrt2) {0:.30f}".format(refl(lambda n:int(mp.ceil(n/r2))-1,2500)), " ref 0.210868174592091049628512311019")
# inf-form by DP: P(S_n >= n/alpha for all n<=N): complement barrier from below
def infDP(lowfn,N):
    old={0:mpfr(1)}
    # keep distribution of S_n restricted to S_n>=low(n); S unbounded above -> track mass up to cap and lump the rest? use cap
    cap=3*N
    arr=[mpfr(0)]*(cap+1); arr[0]=mpfr(1)
    for n in range(1,N+1):
        new=[mpfr(0)]*(cap+1); prev=mpfr(0)
        for k in range(cap+1):
            prev=(arr[k]+prev)/2; new[k]=prev
        lo=lowfn(n)
        for k in range(min(lo,cap+1)): new[k]=mpfr(0)
        arr=new
    return sum(arr)
print("P(inf S_n/n>=2/3), N=300: {0:.12f}".format(infDP(lambda n:-(-2*n//3),300)))
