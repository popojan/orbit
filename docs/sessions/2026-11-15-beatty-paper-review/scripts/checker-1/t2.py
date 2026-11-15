from math import comb
import mpmath as mp
mp.mp.dps = 40
for k in range(2,7):
    rho = mp.findroot(lambda r: r**(k+1)-2*r+1, 0.6)
    s0=s1=s2=mp.mpf(0)
    f = mp.mpf(1)/2**(k+1)   # j=1: F_1=1
    j=1
    while j<3000:
        s0+=f; s1+=j*f; s2+=j*j*f
        # ratio F_{j+1}/F_j computed exactly
        num = comb((k+1)*(j+1), j)//(j+1); den = comb((k+1)*j, j-1)//j
        f = f*mp.mpf(num)/den/2**(k+1); j+=1
    E1 = 2*rho*(2*rho-1)/(k+1-2*k*rho)
    E2 = 2*rho*(2*rho-1)*(4*(k+1)*rho-4*k*rho**2-(k+1))/(k+1-2*k*rho)**3
    c1 = ((k-1)**2*s2+(k-3)*s1)/4
    c1f = 2*(k+1)*rho*(1-rho)*(2*rho-1)*(k*rho-1)/(k+1-2*k*rho)**3
    print(k, mp.nstr(s0-(2*rho-1),5), mp.nstr(s1-E1,5), mp.nstr(s2-E2,5), mp.nstr(c1-c1f,5), mp.nstr(c1f,10))
n=10**6; m=2*n-1; kk=n-1
for T,r in [(10,3),(10,7),(21,10),(30,5)]:
    val = mp.mpf(2)**T*mp.mpf(comb(m-T,kk-r))/comb(m,kk)
    D=2*r-T
    print(T,r, mp.nstr((val-1)*m,10), T/2-D-D*D/2)
