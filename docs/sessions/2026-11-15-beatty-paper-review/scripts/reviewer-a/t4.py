import numpy as np
# Gamma_alpha inside unit disk: is it star-shaped loop around 1/2?  count sign changes of g along rays from 1/2
for al in [1.05, 1.2, 1.5, 2.5, 5, 12, 40]:
    worst = 0; 
    for phi in np.linspace(1e-3, 2*np.pi-1e-3, 4001):
        r = np.linspace(1e-6, 0.5, 20001)
        t = 0.5 + r*np.exp(1j*phi)
        g = 2*r - np.abs(t)**(1+al)
        sc = np.sum(np.sign(g[1:]) != np.sign(g[:-1]))
        worst = max(worst, sc)
    # any points of Gamma in unit disk outside disk |t-1/2|<1/2 ? impossible (|2t-1|<1); so loop count = worst
    print("alpha", al, "max sign changes along a ray from 1/2:", worst)
# real-axis points and whether r1 is a root
from math import comb
for (p,q) in [(3,2),(5,3),(7,4),(5,2),(9,5),(7,2),(11,6)]:
    c = np.zeros(p+q+1)
    for i in range(q+1): c[i] += comb(q,i)*2**i*(-1)**(q-i)
    c[p+q] -= 1
    rts = np.roots(c[::-1])
    sub = rts[np.abs(rts) < 1-1e-9]
    realsub = sorted(x.real for x in sub if abs(x.imag) < 1e-9)
    # multiplicity/simplicity check: min pairwise distance
    d = min(abs(a-b) for i,a in enumerate(rts) for b in rts[i+1:])
    psi = np.sort(np.mod(q*np.angle(2*sub-1) - (p+q)*np.angle(sub), 2*np.pi))
    print((p,q), "n sub-unit:", len(sub), "real sub-unit:", np.round(realsub,5), "min root sep %.3f"%d, "max |psi mod 2pi| dev:", float(np.max(np.minimum(psi, 2*np.pi-psi))))
