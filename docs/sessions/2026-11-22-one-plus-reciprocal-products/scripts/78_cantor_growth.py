# representation-landscape.md §6c G1: number K of greedy Cantor factors of random r = m/n in (1,2), b-bit m, n.
import random, statistics
from math import gcd
CAP = 1 << 24                      # censor once a digit has more than 2^24 bits
def greedy(m, n):
    u, v, K, maxbits = m - n, n, 0, 0
    while u:
        a = -(-v // u); K += 1; maxbits = max(maxbits, a.bit_length())
        if maxbits > CAP: return K, maxbits, True
        u, v = u * a - v, v * (a + 1)
        g = gcd(u, v); u //= g; v //= g
    return K, maxbits, False
random.seed(20261125)
for b in (4, 8, 12, 16, 20):
    Ks, bits, cens = [], [], 0
    for _ in range(300):
        n = random.randrange(1 << (b - 1), 1 << b); m = random.randrange(n + 1, (1 << b) + 1) if n + 1 < (1 << b) else n + 1
        g = gcd(m, n); K, mb, c = greedy(m // g, n // g)
        Ks.append(K); bits.append(mb); cens += c
    print(f"b={b:2d}  K median={statistics.median(Ks):5.1f} mean={statistics.mean(Ks):5.2f} max={max(Ks):3d}"
          f"  K/b median={statistics.median(Ks)/b:.2f}  largest-digit bits median={statistics.median(bits):.0f}"
          f" max={max(bits)}  censored={cens}", flush=True)
