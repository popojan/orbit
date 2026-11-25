from math import gcd
def path(m, n):
    u, v, out = m - n, n, []
    while u:
        a = -(-v // u); out.append((u, v if v < 10**9 else '…'))
        u, v = u * a - v, v * (a + 1); g = gcd(u, v); u //= g; v //= g
    return out
for m, n in [(13,7),(29,15),(49,25),(113,63),(163,83),(474,239),(614,315),(1312,673),(2454,1229)]:
    print(f"{m}/{n}:", [u for u, v in path(m, n)])
# does u = 1 + K/v family exist: smallest v with excess path K, K-1, ..., 1 (reduced)?
for K in range(2, 9):
    for v in range(K + 1, 10**6):
        if gcd(K, v) != 1: continue
        if [u for u, _ in path(v + K, v)] == list(range(K, 0, -1)):
            print("K =", K, " r =", f"{v+K}/{v}", " bits(v) =", v.bit_length()); break
    else: print("K =", K, " none below 10^6")
