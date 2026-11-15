import sys, numpy as np
from scipy.special import betainc
from math import log as flog, sqrt as fsqrt, pi as fpi
from fractions import Fraction
from core import rho0
def fmu(a): return np.exp((a + 1) * np.log(a + 1) - (a + 1) * np.log(2) - a * np.log(a))
def C_float(a, tol=1e-11):
    af = float(a); lm = -flog(fmu(af)); N = int(-flog(tol) / lm) + 10
    tot = 0.0; step = 4_000_000
    for s in range(1, N + 1, step):
        n = np.arange(s, min(N, s + step - 1) + 1, dtype=np.int64)
        m = (n * a.numerator) // a.denominator
        tot += np.sum(betainc(m + 1.0, n.astype(float), 0.5) / n)
    return 0.5 * np.exp(-tot)
q = int(sys.argv[1]); a = Fraction(q + 1, q); h = 1 / q
Cv = C_float(a); U = float(1 - rho0(a))
print('q=%d h=%g  (U-C)/(U sqrt h)=%.6f   (1-qC)sqrt q=%.6f' % (q, h, (U - Cv) / U / fsqrt(h), (1 - q * Cv) * fsqrt(q)), flush=True)
