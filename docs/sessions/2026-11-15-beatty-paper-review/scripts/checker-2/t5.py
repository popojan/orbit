import numpy as np
from scipy.special import betainc
from scipy.signal import lfilter
from fractions import Fraction
from math import sqrt as fsqrt, pi as fpi, log as flog, comb
import mpmath as M
from core import rho0, mu, C, Cminus, Lambda, b, delta_log, logsigma, mp, mpf, expm1, exp, sqrt, pi, log

mp.dps = 50


def fmu(a):
    return np.exp((a + 1) * np.log(a + 1) - (a + 1) * np.log(2) - a * np.log(a))


def C_float(a, tol=1e-15):
    """C(a) by the series in float64; a Fraction (exact floors) or float."""
    af = float(a)
    lm = -flog(fmu(af))
    N = int(-flog(tol) / lm) + 10
    tot = 0.0
    step = 2_000_000
    for s in range(1, N + 1, step):
        n = np.arange(s, min(N, s + step - 1) + 1, dtype=np.int64)
        if isinstance(a, Fraction):
            m = (n * a.numerator) // a.denominator
        else:
            m = np.floor(np.longdouble(a) * n).astype(np.int64)
        tot += np.sum(betainc(m + 1.0, n.astype(float), 0.5) / n)
    return 0.5 * np.exp(-tot)


def U_of(a):
    return 1 - rho0(a)


print('--- prop:slack bounds on (1,2]')
hs = [Fraction(1), Fraction(9, 10), Fraction(3, 4), Fraction(3, 5), Fraction(1, 2), Fraction(2, 5), Fraction(3, 10), Fraction(1, 4), Fraction(1, 5),
      Fraction(3, 20), Fraction(1, 10), Fraction(7, 100), Fraction(1, 20), Fraction(3, 100), Fraction(1, 50), Fraction(1, 100), Fraction(1, 200), Fraction(3, 1000),
      float(M.sqrt(2) - 1), float((M.sqrt(5) - 1) / 2), 1 / fpi, 0.999, 0.9999999, 0.123456789, 0.0123456789]
ok = True
for h in hs:
    a = 1 + h
    hf = float(h)
    Cv = C_float(a)
    U = float(U_of(a))
    rel = (U - Cv) / U
    lo = 0.25 * (fsqrt(hf) - hf)
    hi = 4 / fsqrt(fpi) * fsqrt(hf)
    ulo = 2 * hf / ((1 + hf) * (2 + hf))
    uhi = 2 ** hf * ulo
    good = (lo <= rel + 1e-11 and rel <= hi) and (ulo <= U <= uhi)
    ok &= good
    print('h=%-12.9g C=%.10f U=%.10f (U-C)/U=%.6f in [%.6f, %.6f] ; /sqrt(h)=%.4f ; U in [%.8f, %.8f] %s' % (hf, Cv, U, rel, lo, hi, rel / fsqrt(hf), ulo, uhi, 'ok' if good else 'VIOLATION'))
print('all slack bounds ok:', ok)

print('--- q C((q+1)/q)')
for q in [1, 2, 5, 10, 50, 80, 120, 200, 300]:
    Cv = C_float(Fraction(q + 1, q))
    print('q=%d qC=%.8f (1-qC) sqrt q = %.5f' % (q, q * Cv, (1 - q * Cv) * fsqrt(q)))

print('--- slack identity via DP law of X')


def slack_dp(a, ncols):
    af = float(a)
    fl = (lambda n: (a.numerator * n) // a.denominator) if isinstance(a, Fraction) else (lambda n: int(M.floor(M.mpf(a) * n)))
    Mx = fl(ncols) + 3
    old = np.zeros(Mx)
    old[0] = 1.0
    r0 = float(rho0(a))
    acc = 0.0
    ruin = 0.0
    alive = 1.0
    for n in range(1, ncols + 1):
        cap = fl(n)
        new = lfilter([0.5], [1, -0.5], old[:cap + 1])
        s = new.sum()
        F = alive - s
        alive = s
        frac = (a * n - cap) if isinstance(a, Fraction) else float(M.mpf(a) * n - cap)
        acc += F * (1 - r0 ** float(frac))
        ruin += F
        old = np.zeros(Mx)
        old[:cap + 1] = new
    return 0.5 * acc, 0.5 * alive


for a in [Fraction(3, 2), Fraction(13, 10), Fraction(17, 10), Fraction(5, 2), Fraction(11, 10), M.sqrt(2), M.pi, (1 + M.sqrt(5)) / 2, Fraction(22, 7)]:
    af = float(a)
    N = int(34 / -flog(fmu(af))) + 10
    rhs, Cdp = slack_dp(a, N)
    Cv = C_float(a if isinstance(a, Fraction) else float(a))
    U = float(U_of(a))
    print('alpha=%.6f  U-C=%.13f  (1/2)E[1-rho0^frac; ruin]=%.13f  diff=%.1e   (C series - C DP = %.1e)' % (af, U - Cv, rhs, U - Cv - rhs, Cv - Cdp))

print('--- prop:lower-bound on grid (1,40], and sandwich L < C <= U')
viol = 0
mn1 = mn2 = 1e9
grid = [1 + 10.0 ** (-k) for k in range(1, 9)] + list(np.linspace(1.01, 40, 800))
for a in grid:
    r = rho0(mpf(a))
    ra = r ** mpf(a)
    b1 = mpf(2) ** (1 - mpf(a))
    b2 = exp(-4 * mpf(a) * (mpf(a) - 1) / (mpf(a) + 1) ** 2)
    if not (ra <= b1 and ra <= b2):
        viol += 1
    mn1 = min(mn1, float(b1 / ra))
    mn2 = min(mn2, float(b2 / ra))
print('violations:', viol, ' min 2^(1-a)/rho0^a = %.12f  min Lundberg/rho0^a = %.12f' % (mn1, mn2))
# limits claimed in rem:lundberg
for a in [1.0001, 1.001]:
    r = rho0(mpf(a)); L = (1 - r ** mpf(a)) / 2
    print('a=%g  (1/2-2^-a)/L=%.5f (log2=%.5f)  Lundberg/L=%.5f  L/(a-1)=%.5f U/(a-1)=%.5f' % (a, (0.5 - 2 ** -a) / L, flog(2), 0.5 * (1 - M.exp(-4 * a * (a - 1) / (a + 1) ** 2)) / L, L / (a - 1), (1 - r) / (a - 1)))
for a in [20, 40]:
    r = rho0(mpf(a)); L = (1 - r ** mpf(a)) / 2
    print('a=%g  2^-a/(1/2-L)=%.6f' % (a, 2.0 ** -a / (0.5 - L)))
# sandwich with C on a grid
bad = 0
for a in list(np.linspace(1.05, 6, 60)) + [2, 3, 4, 5, 1.5, 2.5, 3.5]:
    fa = Fraction(a).limit_denominator(1000)
    Cv = C_float(fa)
    r = rho0(fa); af = mpf(fa.numerator) / fa.denominator
    L = float((1 - r ** af) / 2); U = float(1 - r)
    if not (L < Cv <= U + 1e-13):
        bad += 1
        print('sandwich violation', fa, L, Cv, U)
print('sandwich violations:', bad)
for a in [Fraction(3, 2), Fraction(5, 2), Fraction(7, 2), Fraction(19, 10), Fraction(11, 5)]:
    Cv = C_float(a); U = float(U_of(a))
    print('alpha=%s C=%.4f U=%.4f gap=%.1f%% U-C=%.4f' % (a, Cv, U, 100 * (U - Cv) / U, U - Cv))
