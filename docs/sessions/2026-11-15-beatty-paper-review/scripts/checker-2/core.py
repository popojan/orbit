from mpmath import mp, mpf, floor, exp, log, sqrt, pi, loggamma, expm1, findroot
from fractions import Fraction
import gmpy2
from gmpy2 import mpz

mp.dps = 70
LN2 = log(mpf(2))


def bfloor(a, n):
    if isinstance(a, Fraction):
        return (a.numerator * n) // a.denominator
    return int(floor(a * n))


def mu(a):
    a = mpf(a.numerator) / a.denominator if isinstance(a, Fraction) else mpf(a)
    return exp((a + 1) * log(a + 1) - (a + 1) * LN2 - a * log(a))


def tail(n, m):
    """P(S_n > m) exactly = P(Bin(n+m,1/2) has <= n-1 R's)."""
    N = n + m
    c = mpz(1)
    s = mpz(1)
    for j in range(1, n):
        c = c * (N - j + 1) // j
        s += c
    return mpf(int(s)) / mpf(2) ** N


def w(n, k):
    """P(S_n = k)/n = (n+k-1)!/(n! k!) 2^-(n+k)"""
    return exp(loggamma(n + k) - loggamma(n + 1) - loggamma(k + 1) - (n + k) * LN2)


def logsigma(a, digits=45, strict=False):
    """log sigma(a) by the Sparre Andersen series, truncated to given digits."""
    m_ = mu(a)
    N = int(digits * log(10) / abs(log(m_))) + 5
    s = mpf(0)
    for n in range(1, N + 1):
        fl = bfloor(a, n)
        if strict and isinstance(a, Fraction) and n % a.denominator == 0:
            fl -= 1
        s += tail(n, fl) / n
    return -s


def C(a, digits=45):
    return exp(logsigma(a, digits)) / 2


def Cminus(a, digits=45):
    return exp(logsigma(a, digits, strict=True)) / 2


def Lambda(r, digits=60):
    p, q = r.numerator, r.denominator
    s = mpf(0)
    m = 1
    tol = mpf(10) ** (-digits)
    while True:
        t = w(m * q, m * p)
        s += t
        if t < tol * s:
            break
        m += 1
    return s


def b(r):
    return w(r.denominator, r.numerator)


def delta_log(lo, hi, digits=25, floors_hi=None, floors_lo=None):
    """log sigma(hi) - log sigma(lo) >= 0 for lo < hi, as a sum of positive pmf terms."""
    m_ = mu(lo)
    lm = abs(log(m_))
    s = mpf(0)
    n = 0
    first = None
    while True:
        n += 1
        a = bfloor(lo, n)
        bb = bfloor(hi, n)
        if bb > a:
            if first is None:
                first = n
            for k in range(a + 1, bb + 1):
                s += w(n, k)
        if first is not None and (n - first) * lm > digits * log(10) + 5:
            break
        if first is None and n * lm > 460:
            return mpf(0), None   # below 1e-200: treated as zero
    return s, first


def cf_convergents(cf):
    p0, q0, p1, q1 = 1, 0, cf[0], 1
    out = [(p1, q1)]
    for a in cf[1:]:
        p0, q0, p1, q1 = p1, q1, a * p1 + p0, a * q1 + q0
        out.append((p1, q1))
    return out


def cf_of(x, n):
    out = []
    x = mpf(x)
    for _ in range(n):
        a = int(floor(x))
        out.append(a)
        x = 1 / (x - a)
    return out


def rho0(a):
    a = mpf(a.numerator) / a.denominator if isinstance(a, Fraction) else mpf(a)
    # root of rho^(a+1) = 2 rho - 1 in (1/2,1)
    f = lambda r: r ** (a + 1) - 2 * r + 1
    lo, hi = mpf(1) / 2, mpf(1) - mpf(10) ** (-60)
    # f(1/2)>0, f just below 1 <0
    for _ in range(260):
        mid = (lo + hi) / 2
        if f(mid) > 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2
