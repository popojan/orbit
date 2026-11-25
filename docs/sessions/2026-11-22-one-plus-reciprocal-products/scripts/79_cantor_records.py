from math import gcd
import sys
def greedy(m, n, cap=1 << 22):
    u, v, a_s = m - n, n, []
    while u:
        a = -(-v // u); a_s.append(a)
        if a.bit_length() > cap: return None
        u, v = u * a - v, v * (a + 1); g = gcd(u, v); u //= g; v //= g
    return a_s
N = int(sys.argv[1]); rec = {}
for n in range(1, N + 1):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        a = greedy(m, n); K = len(a); h = m.bit_length()
        if K > rec.get(h, (0,))[0]: rec[h] = (K, m, n, [x.bit_length() for x in a], a[:3])
for h in sorted(rec): print(h, rec[h][:4], [str(x) if x < 10**8 else '…' for x in rec[h][4]])
