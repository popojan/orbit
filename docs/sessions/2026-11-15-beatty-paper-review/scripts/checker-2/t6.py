from core import *
from math import comb, log10
mp.dps = 60
phi = (1 + sqrt(mpf(5))) / 2
s2 = sqrt(mpf(2))
Cphi = exp(logsigma(phi, 45)) / 2
Cs2 = exp(logsigma(s2, 45)) / 2
# errors at convergents of phi
for (p, q) in [(233, 144), (377, 233), (144, 89), (89, 55)]:
    r = Fraction(p, q)
    if mpf(p) / q > phi:
        dl, first = delta_log(phi, r, 30); err = Cphi * expm1(dl)
        lam = Lambda(r, 40); J = Cphi * exp(dl - lam) * expm1(lam)
        print(p, q, 'above: C(r)-C(phi)=%s first col %d  J(r)=%s ratio-1=%s' % (mp.nstr(err, 5), first, mp.nstr(J, 5), mp.nstr(err / J - 1, 3)), 'degree ~ 10^%.2f' % log10(comb(p + q - 1, q)))
    else:
        dl, first = delta_log(r, phi, 30); err = Cphi * (-expm1(-dl))
        qq = q + (p)  # q_k + q_{k+1} for Fibonacci
        pred = mpf(qq) ** -1.5 * mu(phi) ** qq
        print(p, q, 'below: C(phi)-C(r)=%s first col %d  err/((q+q\')^-1.5 mu^(q+q\'))=%s' % (mp.nstr(err, 5), first, mp.nstr(err / pred, 5)), 'degree ~ 10^%.2f' % log10(comb(p + q - 1, q)))
print('rates: log2 mu(phi)=%s, times phi^2 = %s' % (mp.nstr(log(mu(phi)) / log(2), 5), mp.nstr(log(mu(phi)) / log(2) * phi ** 2, 5)))
import math
print('degree growth exponent per q:', math.log2(comb(376,144))/144, math.log2(comb(609,233))/233)
# J/b along convergents
def Jb(r, alpha, Ca):
    lam = Lambda(r, 40)
    rv = mpf(r.numerator) / r.denominator
    if rv > alpha:
        dl, _ = delta_log(alpha, r, 30); Cm = Ca * exp(dl - lam)
    else:
        dl, _ = delta_log(r, alpha, 30); Cm = Ca * exp(-dl - lam)
    J = Cm * expm1(lam)
    return J / b(r), J
for (p, q) in [(8, 5), (55, 34), (144, 89)]:
    v, J = Jb(Fraction(p, q), phi, Cphi); print(p, q, 'J/b=%s  J/(b C(phi))=%s' % (mp.nstr(v, 6), mp.nstr(v / Cphi, 6)))
for (p, q) in [(17, 12), (99, 70), (239, 169)]:
    v, J = Jb(Fraction(p, q), s2, Cs2); print(p, q, 'J/b=%s  J/(b C(sqrt2))=%s' % (mp.nstr(v, 6), mp.nstr(v / Cs2, 6)))
for (p, q, a) in [(377, 233, phi), (3363, 2378, s2)]:
    r = Fraction(p, q)
    print(p, q, 'b q^1.5 mu(r)^-q = %s ; with mu(alpha): %s ; limit %s' % (mp.nstr(b(r) * mpf(q) ** 1.5 / mu(r) ** q, 6), mp.nstr(b(r) * mpf(q) ** 1.5 / mu(a) ** q, 6), mp.nstr(1 / sqrt(2 * pi * a * (a + 1)), 6)))
