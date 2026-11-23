from rep2 import ell
from sympy import isprime
import sys
Q = int(sys.argv[1])
L = {1: 0}
for n in range(2, Q + 2): L[n] = ell(n)[0]
yes, comp_yes = [], []
prime_no = {"l(q+1)=l(q)": [], "q in MinRep, not max": [], "q not in MinRep": []}
for q in range(1, Q + 1):
    n = q + 1
    k, short = ell(n, count=True)
    best = min(short, key=lambda t: (sum(t), t))
    last = best[-1] == q
    if last: yes.append(q)
    if last and L[n] != L[q] + 1: print("M1 violated?!", q)
    if last and not isprime(n): comp_yes.append(n)
    if isprime(n) and not last:
        key = "l(q+1)=l(q)" if L[n] != L[q] + 1 else ("q in MinRep, not max" if q in best else "q not in MinRep")
        prime_no[key].append((q, best))
pr = sum(isprime(q + 1) for q in range(1, Q + 1))
print(f"q<={Q}: last==q for {len(yes)}; q+1 prime: {pr}, of which last==q: {sum(isprime(q+1) for q in yes)}")
for key, v in prime_no.items():
    print(f"q+1 prime, last!=q, {key}: {len(v)}", [x[0] for x in v][:15])
    for x in v[:3]: print("     ", x)
print("composite q+1 with last==q:", comp_yes[:30], "count", len(comp_yes))
