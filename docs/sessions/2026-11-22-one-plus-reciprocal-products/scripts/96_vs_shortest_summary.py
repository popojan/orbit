import csv, statistics
from collections import defaultdict
here = __file__.rsplit('/', 1)[0]
S = list(csv.reader(open(here + '/../data/96_samples.csv'))); L = list(csv.reader(open(here + '/../data/96_shortest.csv')))
G = defaultdict(list)
for (g, m, n, t2, th), (_, _, ell) in zip(S, L):
    if int(ell) >= 0: G[g].append((int(ell), int(t2), int(th)))
for g in ["all64", "b6", "b8", "b10", "b12"]:
    X = G[g]; e = [x[0] for x in X]; t2 = [x[1] for x in X]; th = [x[2] for x in X]
    print(f"{g:6s} n={len(X):4d}  mean ell={statistics.mean(e):.2f}  T_h={statistics.mean(th):.2f}  T2={statistics.mean(t2):.2f}"
          f"  T2/ell={statistics.mean(t2)/statistics.mean(e):.2f}  T_h/ell={statistics.mean(th)/statistics.mean(e):.2f}"
          f"  T_h<=T2: {100*sum(a[2] <= a[1] for a in X)/len(X):.0f}%  T_h==ell: {100*sum(a[2] == a[0] for a in X)/len(X):.0f}%"
          f"  max(T2-ell)={max(a[1]-a[0] for a in X)}")
