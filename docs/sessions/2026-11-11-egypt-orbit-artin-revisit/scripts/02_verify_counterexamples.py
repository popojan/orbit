# Independent check of the coset criterion: enumerate alpha, beta far beyond one period, both assignments.
import importlib.util, sys
from math import gcd
spec = importlib.util.spec_from_file_location("m", "01_coset_criterion.py")
src = open("01_coset_criterion.py").read().split('Tm = lambda')[0]
exec(src)
print("mismatches <=60 with brute cap 130 (max ord_N(2) for N<=60 is 58):")
bad = [(A, B) for A in range(1, 61, 2) for B in range(A + 2, 61, 2)
       if gcd(A, B) == 1 and tmin_coset(A, B)[0] != tmin_brute(A, B, 130)]
print("  ", bad)
print("mismatches with cap 40:", [(A, B, ord2(A), ord2(B)) for A in range(1, 61, 2) for B in range(A + 2, 61, 2)
       if gcd(A, B) == 1 and tmin_coset(A, B)[0] != tmin_brute(A, B, 40)])
print("pairs A<B<=300 with T_min>=3 (coset), re-checked by brute force alpha,beta < 3*max ord + 20:")
for A in range(3, 301, 2):
    for B in range(A + 2, 301, 2):
        if gcd(A, B) != 1: continue
        L, w = tmin_coset(A, B)
        if L >= 5:
            cap = 3 * max(ord2(A), ord2(B)) + 20
            Lb = tmin_brute(A, B, cap)
            print(f"  {{{A},{B}}}  ord2=({ord2(A)},{ord2(B)})  min tail coset={L} brute={Lb}  T_min={(Lb+1)//2}  witness {w[0]}/{w[1]}")
