from sympy import factorint, isprime
from functools import lru_cache
import sys
@lru_cache(None)
def R(n):
    """multiset of a=p-1 from iterating n -> factors, p -> p-1"""
    out = []
    for p, e in factorint(n).items():
        out += e * ([p - 1] + list(R(p - 1)))
    return tuple(sorted(out))
def f(n): return sum(R(n))
# compare with brute-force global min-sum (msum output for N<=40)
import re
bf = {}
for line in open(sys.argv[1]):
    m = re.match(r"(\d+) .*global minsum \[(.*)\] (\d+)", line)
    if m: bf[int(m[1])] = (eval("[" + m[2] + "]"), int(m[3]))
bad = [n for n in bf if not (len(bf[n][0]) == 1 and tuple(bf[n][0][0]) == R(n) and bf[n][1] == f(n))]
print("brute-force min-sum == Pratt multiset, N<=40; mismatches:", bad)
from fractions import Fraction as F
from math import prod
print("product check N<=3000:", all(prod(F(a+1, a) for a in R(n)) == n for n in range(2, 3001)))
# lemma f(n+1) <= f(n)+n, equality iff n+1 prime
print("lemma N<=3000:", all((f(n+1) <= f(n)+n) and ((f(n+1) == f(n)+n) == isprime(n+1)) for n in range(1, 3000)))
print("f(1..30):", ",".join(str(f(n)) if n > 1 else "0" for n in range(1, 31)))
print("len(1..30):", ",".join(str(len(R(n))) if n > 1 else "0" for n in range(1, 31)))
