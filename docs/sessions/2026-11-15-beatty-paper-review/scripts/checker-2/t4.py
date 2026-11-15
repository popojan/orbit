import sys
from core import *
from t3 import from_cf, families
from multiprocessing import Pool

mp.dps = 90
DIG = 22


def get(name):
    if name == 'phi':
        return (1 + sqrt(mpf(5))) / 2, [1] * 60, 700
    if name == 'sqrt2':
        return sqrt(mpf(2)), cf_of(sqrt(mpf(2)), 50), 1000
    if name == 'e':
        return mp.e, cf_of(mp.e, 30), 500
    if name == 'pi':
        return mp.pi, cf_of(mp.pi, 22), 400
    if name == 'L':
        L = [1, 2, 4, 81, 534361]
        q4 = cf_convergents(L)[-1][1]
        L = L + [q4 * q4]
        return from_cf(L), L + [1] * 10, 800
    if name.startswith('A'):
        # A<k>_<exp>: k ones then 10^exp
        k, ex = name[1:].split('_')
        cf = [1] * int(k) + [10 ** int(ex)]
        return from_cf(cf), cf + [1] * 20, 400
    if name == 'nd':
        cf = [1, 1, 1, 1, 1, 10, 40715]
        return from_cf(cf), cf + [1] * 20, 60


def run(name):
    alpha, cf, qmax = get(name)
    lower, upper, conv = families(cf, qmax)
    m_ = mu(alpha)
    Ca = exp(logsigma(alpha, 40)) / 2
    pref = Ca / sqrt(2 * pi * alpha * (alpha + 1))
    out = ['== %s alpha=%s mu=%s C=%s pref=%s cf=%s' % (name, mp.nstr(alpha, 18), mp.nstr(m_, 8), mp.nstr(Ca, 10), mp.nstr(pref, 6), cf[:12])]

    def Delta(n):
        return m_ ** conv[n + 1][1] * conv[n + 2][1] / sqrt(mpf(conv[n + 1][1]))

    def Dminus(x):
        dl, first = delta_log(x, alpha, DIG)
        return Ca * (-expm1(-dl)), first

    def Dplus(x):
        dl, first = delta_log(alpha, x, DIG)
        return Ca * expm1(dl), first

    for side, lst in (('-', lower), ('+', upper)):
        for i in range(1, len(lst)):
            s, n, m = lst[i]
            sp = lst[i - 1][0]
            q = s.denominator
            sv = mpf(s.numerator) / q
            d = abs(alpha - sv)
            if d > mpf('0.05'):
                continue
            a_next = cf[n + 1]
            isconv = (m == a_next)
            if a_next > 12 and not (m <= 2 or m >= a_next - 1 or m % max(1, a_next // 4) == 0):
                continue
            # Q at the bottom of the plateau (its maximum on the plateau, D being ~constant)
            if side == '-':
                D, first = Dminus(alpha - d * (1 + mpf(10) ** -9))
                Qbot = D / d
            else:
                D, first = Dplus(s)
                Qbot = D / d
            assert first == q, (first, q)
            if isconv:
                bound = Delta(n + 1)
                lab = 'conv  Q/Delta_%d' % (n + 1)
            else:
                bound = sqrt(mpf(q)) * m_ ** q
                lab = 'semi  Q/(sqrt q mu^q)'
            line = '%s q=%d d=%s Qbot=%s %s = %s' % (side, q, mp.nstr(d, 4), mp.nstr(Qbot, 5), lab, mp.nstr(Qbot / bound, 5))
            if isconv:
                # the small values: at the convergent on the lower side, just short of it on the upper side
                if side == '-':
                    D2, f2 = Dminus(s)
                    Qlow = D2 / d
                else:
                    D2, f2 = Dplus(alpha + d * (1 - mpf(10) ** -9))
                    Qlow = D2 / (d * (1 - mpf(10) ** -9))
                    D3, f3 = Dplus(alpha + d / 2)
                    Qlow = max(Qlow, D3 / (d / 2))
                qq = conv[n + 2][1] + conv[n + 3][1] if len(conv) > n + 3 else None
                line += ' | Delta=%s  Qshort=%s (first diff col %s, q_n+q_n+1=%s)' % (mp.nstr(bound, 4), mp.nstr(Qlow, 4), f2, qq)
            out.append(line)
    return '\n'.join(out)


if __name__ == '__main__':
    names = sys.argv[1:]
    with Pool(min(8, len(names))) as p:
        for r in p.imap(run, names):
            print(r, flush=True)
