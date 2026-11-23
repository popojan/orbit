"""Post hoc: for prime numerator p, does every minimal-sum list of p/n contain p - 1?
(The version for the largest prime factor of any numerator fails trivially: (n+1)/n = one factor.)"""
from fractions import Fraction as F
from math import gcd
from sympy import factorint
import importlib.util as u, sys, time
spec = u.spec_from_file_location("m", "07_uniqueness.py"); m = u.module_from_spec(spec); spec.loader.exec_module(m)
rs = sorted({F(a, n) for n in range(1, 21) for a in range(n + 1, 4 * n) if gcd(a, n) == 1})
rs += [F(2 * k + 1, k + 1) for k in range(1, 41)]
bad, checked = [], 0
for r in dict.fromkeys(rs):
    if r.numerator == 1 or len(factorint(r.numerator)) != 1 or max(factorint(r.numerator).values()) != 1: continue
    P = max(factorint(r.numerator))
    s, found = m.all_min_sum(r)
    checked += 1
    if any(P - 1 not in t for t in found): bad.append((str(r), P, found))
print("checked", checked, "counterexamples", len(bad)); [print("  ", b) for b in bad[:10]]
