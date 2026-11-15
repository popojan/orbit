import sys
from core import *
from multiprocessing import Pool

mp.dps = 70
DIG = 28


def from_cf(cf):
    x = (1 + sqrt(mpf(5))) / 2  # golden tail
    for a in reversed(cf):
        x = a + 1 / x
    return x


def slopes():
    L = [1, 2, 4, 81, 534361]
    conv = cf_convergents(L)
    q4 = conv[-1][1]
    L = L + [q4 * q4]
    aL = from_cf(L)
    cfL = L + [1] * 10
    return {
        'sqrt2': (sqrt(mpf(2)), cf_of(sqrt(mpf(2)), 40)),
        'phi': ((1 + sqrt(mpf(5))) / 2, [1] * 40),
        'e': (mp.e, cf_of(mp.e, 30)),
        'pi': (mp.pi, cf_of(mp.pi, 25)),
        'L': (aL, cfL),
        'big31': (from_cf([1, 1, 30]), [1, 1, 30] + [1] * 30),
    }


def families(cf, qmax):
    conv = [(1, 0)] + cf_convergents(cf)  # index shift: conv[i+1] = p_i/q_i
    lower = [(Fraction(cf[0]), -1, 0)]
    upper = []
    for n in range(0, len(cf) - 1):
        pn, qn = conv[n + 1]
        pm, qm = conv[n]
        for m in range(1, cf[n + 1] + 1):
            q = qm + m * qn
            if q > qmax:
                break
            s = Fraction(pm + m * pn, q)
            (lower if n % 2 == 1 else upper).append((s, n, m))
        if qn > qmax:
            break
    return lower, upper, conv


def run(name):
    alpha, cf = slopes()[name]
    qmax = {'sqrt2': 1500, 'phi': 1000, 'e': 600, 'pi': 800, 'L': 2300, 'big31': 400}[name]
    lower, upper, conv = families(cf, qmax)
    m_ = mu(alpha)
    logsig = logsigma(alpha, 45)
    Ca = exp(logsig) / 2
    pref = Ca / sqrt(2 * pi * alpha * (alpha + 1))
    out = []
    out.append('== %s alpha=%s C=%s mu=%s' % (name, mp.nstr(alpha, 20), mp.nstr(Ca, 20), mp.nstr(m_, 8)))
    stats = {'R1min': 9, 'R1max': 0, 'T2max': 0, 'T3max': 0, 'T4max': 0}
    for side, lst in (('-', lower), ('+', upper)):
        for i in range(1, len(lst)):
            s, n, m = lst[i]
            sp = lst[i - 1][0]
            q = s.denominator
            if abs(mpf(sp.numerator) / sp.denominator - alpha) > mpf('0.12'):
                continue
            # skip long families' interiors to save time
            a_next = cf[n + 1]
            if a_next > 12 and not (m <= 4 or m >= a_next - 2 or m % max(1, a_next // 6) == 0):
                continue
            qn = conv[n + 1][1]
            d = abs(alpha - mpf(s.numerator) / s.denominator)
            dp = abs(alpha - mpf(sp.numerator) / sp.denominator)
            # J(r*)
            lam = Lambda(s, 40)
            if side == '-':
                dl, _ = delta_log(s, alpha, DIG)
                Cm_s = Ca * exp(-dl - lam)
            else:
                dl, _ = delta_log(alpha, s, DIG)
                Cm_s = Ca * exp(dl - lam)
            J = Cm_s * expm1(lam)
            # family sum of b
            fam = sum(b(Fraction(conv[n][0] + mm * conv[n + 1][0], conv[n][1] + mm * qn)) for mm in range(m, min(a_next, m + 400) + 1))
            pts = []
            if side == '-':
                pts = [('bot', alpha - d * (1 + mpf(10) ** -6)), ('mid', alpha - sqrt(d * dp)), ('top', sp)]
            else:
                pts = [('bot', s), ('mid', alpha + sqrt(d * dp)), ('top', alpha + dp * (1 - mpf(10) ** -9))]
            for lab, x in pts:
                if side == '-':
                    dl2, first = delta_log(x, alpha, DIG)
                    D = Ca * (-expm1(-dl2))
                else:
                    dl2, first = delta_log(alpha, x, DIG)
                    D = Ca * expm1(dl2)
                assert first == q, (name, side, n, m, lab, first, q)
                R1 = D * mpf(q) ** 1.5 / m_ ** q
                E = m_ ** qn + m_ ** (q - qn)
                T2 = (D / J - 1) / E
                T3 = (D / (pref * m_ ** q / mpf(q) ** 1.5) - 1) / (mpf(1) / qn + m_ ** (q - qn))
                T4 = (D / (Ca * fam) - 1) / m_ ** (q - qn)
                stats['R1min'] = min(stats['R1min'], R1)
                stats['R1max'] = max(stats['R1max'], R1)
                if E > mpf(10) ** -18:
                    stats['T2max'] = max(stats['T2max'], abs(T2))
                    stats['T4max'] = max(stats['T4max'], abs(T4))
                stats['T3max'] = max(stats['T3max'], abs(T3))
                out.append('%s n=%d m=%d q=%d qn=%d %s eps=%s D=%s D/J-1=%s E=%s | R1=%s T2=%s T3=%s T4=%s' % (
                    side, n, m, q, qn, lab, mp.nstr(abs(alpha - (mpf(x.numerator) / x.denominator if isinstance(x, Fraction) else x)), 4),
                    mp.nstr(D, 5), mp.nstr(D / J - 1, 4), mp.nstr(E, 3), mp.nstr(R1, 5), mp.nstr(T2, 3), mp.nstr(T3, 3), mp.nstr(T4, 3)))
    out.append('STATS %s pref=%s : %s' % (name, mp.nstr(pref, 6), {k: mp.nstr(v, 5) for k, v in stats.items()}))
    return '\n'.join(out)


if __name__ == '__main__':
    names = sys.argv[1:] or ['sqrt2', 'phi', 'e', 'pi', 'L', 'big31']
    with Pool(len(names)) as p:
        for r in p.imap(run, names):
            print(r, flush=True)
