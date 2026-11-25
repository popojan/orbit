# §6h post hoc: exhaustive n <= 300 and long-run families for T_h; worst depth/bits and worst one-step height ratio.
import importlib.util, sys
from math import gcd
spec = importlib.util.spec_from_file_location("hd", __file__.replace("88_height_descent_adversarial", "87_height_descent"))
src = open(spec.origin).read().split("# sanity:")[0]; ns = {}; exec(src, ns)
T_h, depth_h = ns["T_h"], ns["depth_h"]
worst, worst_ratio, worst2 = (0, None), (0, None), (0, None)
for n in range(2, 301):
    for m in range(n + 1, 2 * n):
        if gcd(m, n) != 1: continue
        d, _ = depth_h(m, n); b = m.bit_length()
        if d / b > worst[0]: worst = (d / b, (m, n, d))
        m1, n1, _ = T_h(m, n); h0, h1 = max(m, n), max(m1, n1)
        if h1 / h0 > worst_ratio[0]: worst_ratio = (h1 / h0, (m, n, m1, n1))
        if m1 != n1:
            m2, n2, _ = T_h(m1, n1)
            if max(m2, n2) / h0 > worst2[0]: worst2 = (max(m2, n2) / h0, (m, n, m1, n1, m2, n2))
print("exhaustive n<=300: max depth/bits(m) =", round(worst[0], 2), worst[1])
print("worst one-step height ratio:", round(worst_ratio[0], 3), worst_ratio[1])
print("worst two-step height ratio:", round(worst2[0], 3), worst2[1])
for name, f in [("2-1/N", lambda N: (2 * N - 1, N)), ("1+2/N (N odd)", lambda N: (N + 2, N)), ("(N+1)/N * 3/2-ish (3N+3)/(2N+1)", lambda N: (3 * N + 3, 2 * N + 1)),
                ("F_{k+1}/F_k", None)]:
    if f is None:
        a, b = 1, 1; rows = []
        for k in range(60): a, b = a + b, a; rows.append(depth_h(a, b)[0] / a.bit_length())
        print(f"{name}: max depth/bits over k<60 = {max(rows):.2f}"); continue
    rows = []
    for e in (10, 20, 30, 40):
        N = (1 << e) + 1 + 2 * e; m, n = f(N); g = gcd(m, n); m //= g; n //= g
        rows.append((e, depth_h(m, n)[0], m.bit_length()))
    print(f"{name}: (e, depth, bits) = {rows}")
