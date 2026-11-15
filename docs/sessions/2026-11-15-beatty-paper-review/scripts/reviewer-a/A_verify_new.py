import itertools, random
from math import comb, e, sqrt
from fractions import Fraction as Fr
import numpy as np

def C(m, r): return comb(m, r) if 0 <= r <= m else 0

# (a) first-passage counts F_j = (1/j) C((k+1)j, j-1): walks from k, steps +k / -1, first at -1 at time (k+1)j
def fp_brute(k, j):
    L = (k+1)*j; cnt = 0
    for Rs in itertools.combinations(range(L), j-1):
        s = k; Rs = set(Rs); ok = True
        for i in range(L):
            s += k if i in Rs else -1
            if s < 0 and i < L-1: ok = False; break
        cnt += ok and s == -1
    return cnt
okF = all(fp_brute(k, j)*j == comb((k+1)*j, j-1) for k in (1,2,3,4) for j in range(1, 6 if k<3 else 5))
print("(a) first-passage count F_j brute force:", okF)

# (b) exact formula vs DP, k=1..7, n<60 ; and corollaries
def dp(k, n):
    col = [1 if y <= min(k, n) else 0 for y in range(n+1)]
    for x in range(2, n+1):
        lim = min(k*x, n); new = [0]*(n+1); acc = 0
        for y in range(lim+1):
            acc += col[y]; new[y] = acc
        col = new
    return col[n]
def exact(k, n):
    return C(2*n-1, n-1) - sum(comb((k+1)*j, j-1)//j * C(2*n-1-(k+1)*j, n-j) for j in range(1, n+1))
print("(b) exact formula == DP (k<=7, n<60):", all(exact(k,n)==dp(k,n) for k in range(1,8) for n in range(1,60)))
print("    range of nonzero terms is j <= (n-1)/k:", all(C(2*n-1-(k+1)*j, n-j)==0 for k in range(1,6) for n in range(1,40) for j in range((n-1)//k+1, n+2)))
print("    a_k(n)=a_inf(n) for n<=k, a_k(k+1)=a_inf(k+1)-1:", all(dp(k,n)==C(2*n-1,n-1) for k in range(1,9) for n in range(1,k+1)) and all(dp(k,k+1)==C(2*k+1,k)-1 for k in range(1,9)))
print("    k=1 Catalan:", all(exact(1,n)==comb(2*n,n)//(n+1) for n in range(1,40)))

# (c) cycle lemma: integers x_i <= 1, sum r>0 => exactly r cyclic shifts with all partial sums positive
random.seed(1); okc = True
for _ in range(20000):
    L = random.randint(1, 12)
    x = [random.choice([1,1,1,0,-1,-2,-3]) for _ in range(L)]
    r = sum(x)
    if r <= 0: continue
    good = 0
    for i in range(L):
        y = x[i:]+x[:i]; s = 0; g = True
        for v in y:
            s += v
            if s <= 0: g = False; break
        good += g
    okc &= (good == r)
print("(c) cycle lemma random test:", okc)

# (d) limit
for k in (2,3,5):
    th = Fr((k+1)**(k+1), 2**(k+1)*k**k)
    rho = np.roots([1]+[0]*(k-1)+[-2,1]); rho = [z.real for z in rho if abs(z.imag)<1e-12 and 0<z.real<1-1e-9][0]
    f = [Fr(comb((k+1)*j, j-1), j*2**((k+1)*j)) for j in range(1, 400)]
    print(f"(d) k={k}: theta={float(th):.4f}<1; f_j<=theta^j: {all(f[j-1] <= th**j for j in range(1,400))}; sum f_j={float(sum(f)):.12f} rho0^(k+1)={rho**(k+1):.12f} 2rho0-1={2*rho-1:.12f}")
    okr1 = okr2 = True
    for n in (5, 30, 200, 1000):
        N = 2*n-1
        for j in range(1, (n-1)//k+1):
            L = (k+1)*j
            ratio = Fr(C(N-L, n-j), comb(N, n-1))
            if L*L <= n: okr1 &= ratio <= Fr(27183,10000)/2**L
            okr2 &= ratio <= Fr(2*n+1, 2**L)
    print("    ratio <= e 2^-L for L^2<=n:", okr1, "; ratio <= (2n+1) 2^-L:", okr2)
    for n in (100, 1000, 10000):
        N = 2*n-1; tot = comb(N, n-1)
        pbad = sum(Fr(comb((k+1)*j, j-1)//j * C(N-(k+1)*j, n-j), tot) for j in range(1, (n-1)//k+1))
        print(f"    n={n}: P_n(ruin)={float(pbad):.8f}   limit {rho**(k+1):.8f}")
print("    central bound C(2n-1,n-1) >= 2^(2n-1)/(2n+1):", all(comb(2*n-1,n-1)*(2*n+1) >= 2**(2*n-1) for n in range(1,300)))

# (e) sub-unit roots of (2t-1)^q = t^(p+q): exactly q, all |t|<=rho0(p/q), equality only at rho0
from math import gcd
okq = okm = True; cnt = 0
for q in range(1, 9):
    for p in range(q+1, 26):
        if gcd(p,q) != 1: continue
        c = np.zeros(p+q+1)
        for i in range(q+1): c[i] += comb(q,i)*2**i*(-1)**(q-i)
        c[p+q] -= 1
        rts = np.roots(c[::-1]); sub = rts[np.abs(rts) < 1-1e-7]
        al = p/q; lo, hi = 0.5, 1-1e-9
        g = lambda r: r**(1+al)-2*r+1
        # root of g in (1/2,1): g(1/2)>0, g<0 just left of 1
        hi = 1-1e-6
        while g(hi) > 0: hi = 1-(1-hi)*10   # move left until negative
        for _ in range(200):
            mid = (lo+hi)/2
            if g(mid) > 0: lo = mid
            else: hi = mid
        r0 = lo
        okq &= (len(sub) == q)
        mods = np.sort(np.abs(sub))[::-1]
        okm &= abs(mods[0]-r0) < 1e-6 and (len(mods)==1 or mods[1] < r0-1e-9)
        cnt += 1
print(f"(e) {cnt} slopes (q<=8, p<=25): exactly q sub-unit roots: {okq}; max modulus = rho0, attained once: {okm}")
