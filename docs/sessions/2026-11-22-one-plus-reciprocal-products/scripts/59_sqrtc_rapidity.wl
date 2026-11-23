(* chebyshev-u-product.md §7: Jan's sqrtc[n, m] = 2 P_m((n+1)/(n-1)) - 1 *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
Lim[x_, m_] := {Product[1 + 1/ChebyshevU[k, x], {k, 1, m}], (1 + Sqrt[(x + 1)/(x - 1)])/2};
sqrtc[n_, m_] := 2 First@Lim[(n + 1)/(n - 1), m] - 1;
ns = {2, 3, 5, 7, 13, 61, 5/3};
(* closed form: sqrt(n) tanh((m+1) artanh(1/sqrt n)); via (1 + sqrt n)^M = A + B sqrt n: M odd -> A/B, M even -> n B/A *)
ab[n_, M_] := With[{e = Expand[(1 + s)^M] /. s^k_ :> n^Quotient[k, 2] s^Mod[k, 2]}, {e /. s -> 0, Coefficient[e, s]}];
closed[n_, M_] := With[{v = ab[n, M]}, If[OddQ[M], v[[1]]/v[[2]], n v[[2]]/v[[1]]]];
Print["sqrtc == closed form, m <= 30: ", Union@Flatten@Table[sqrtc[n, m] == closed[n, m + 1], {n, ns}, {m, 1, 30}]];
Print["== Sqrt[n] Tanh[(m+1) ArcTanh[1/Sqrt[n]]] (FullSimplify, n = 2, 13; m <= 6): ",
  Union@Flatten@Table[FullSimplify[sqrtc[n, m] == Sqrt[n] Tanh[(m + 1) ArcTanh[1/Sqrt[n]]]], {n, {2, 13}}, {m, 1, 6}]];
Print["strictly increasing and below Sqrt[n]: ", Union@Flatten@Table[With[{v = Table[sqrtc[n, m], {m, 1, 30}]},
     {And @@ Thread[Differences[v] > 0], Max[v^2] < n}], {n, ns}]];
step[n_][r_] := n (r + 1)/(r + n);
Print["one factor = one step r -> n(r+1)/(r+n) from r = 1: ", Union@Flatten@Table[
    NestList[step[n], 1, 20] == Prepend[Table[sqrtc[n, m], {m, 1, 20}], 1], {n, ns}]];
Print["n = 2: ", Table[sqrtc[2, m], {m, 0, 7}]];
add[n_][r_, t_] := n (r + t)/(n + r t);
Print["addition law r_{a+b} = n(r_a+r_b)/(n+r_a r_b): ", Union@Flatten@Table[
    add[n][closed[n, a], closed[n, b]] == closed[n, a + b], {n, ns}, {a, 1, 8}, {b, 1, 8}]];
Print["doubling = n / Newton(r): ", Union@Flatten@Table[closed[n, 2 M] == n/((closed[n, M] + n/closed[n, M])/2), {n, ns}, {M, 1, 10}],
  ", tripling = Halley r(r^2+3n)/(3r^2+n): ", Union@Flatten@Table[With[{r = closed[n, M]}, closed[n, 3 M] == r (r^2 + 3 n)/(3 r^2 + n)], {n, ns}, {M, 1, 8}]];
Print["m = 2^K - 1 equals lower end of SuperparticularSqrt[n, K, Start -> 1]: ", Union@Flatten@Table[
    sqrtc[n, 2^K - 1] == Min[SuperparticularSqrt[n, K, "Start" -> 1]], {n, {2, 3, 5, 13}}, {K, 1, 5}]];
(* start p/q: sqrt n = (p/q) sqrtc[n q^2/p^2]; above sqrt n -> n' < 1, x < -1, q < 0: alternates *)
Print["start 3/2 for Sqrt[2] (above): signs of value - Sqrt[2]: ", Table[Sign[N[3/2 sqrtc[8/9, m] - Sqrt[2], 30]], {m, 1, 10}]];
Print["start 1 for Sqrt[2] (below): signs: ", Table[Sign[N[sqrtc[2, m] - Sqrt[2], 30]], {m, 1, 10}]];
rate[n_] := N[-Log10[(Sqrt[n] - 1)/(Sqrt[n] + 1)], 4];
Print["digits per factor, start 1, n = 2, 13, 61, 1000, 10^6: ", rate /@ {2, 13, 61, 1000, 10^6}];
Print["start IntegerSqrt: n = 13 (3), 61 (7), 1000 (31), 10^6+1 (1000): digits per factor ",
  N[-Log10[Abs[(Sqrt[#[[1]]/#[[2]]^2] - 1)/(Sqrt[#[[1]]/#[[2]]^2] + 1)]], 4] & /@ {{13, 3}, {61, 7}, {1000, 31}, {10^6 + 1, 1000}}];
