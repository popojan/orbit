(* Verification script for constants-from-doubling.md.
   Every number quoted in the document is printed here. Run: wolframscript -file constants-from-doubling.wl *)

pr[label_, val_] := Print[label, ": ", val];

Print["=== A. algebraic numbers: fixed points of rational maps (Babylon = Newton = Pell doubling) ==="];
pr["Newton for x^2 - 2 from 3/2, errors", N[NestList[(# + 2/#)/2 &, 3/2, 5] - Sqrt[2], 3]];
pr["Pell doubling (x, y) -> (x^2 + 2 y^2, 2 x y) from (3, 2): x/y equals the Newton iterates from 3/2",
  (#[[1]]/#[[2]] & /@ NestList[{#[[1]]^2 + 2 #[[2]]^2, 2 #[[1]] #[[2]]} &, {3, 2}, 4]) == NestList[(# + 2/#)/2 &, 3/2, 4]];
pr["identity: the ratio r = x/y maps to (r^2 + 2)/(2 r)", Simplify[(x^2 + 2 y^2)/(2 x y) - ((x/y)^2 + 2)/(2 x/y)] == 0];

Print["=== B. the line: exp by squaring, logarithms by square roots (Briggs) ==="];
expN[x_, n_, seed_] := Nest[#^2 &, seed[x/2^n], n];
pr["e from (1 + 2^-N)^(2^N), error times 2^N, N = 10, 20, 30 (-> -e/2 = -1.359)",
  Table[N[(expN[N[1, 60], n, 1 + # &] - E) 2^n, 6], {n, {10, 20, 30}}]];
pr["e from the Pade/Cayley seed ((1 + t/2)/(1 - t/2))^(2^N), error times 4^N (-> e/12 = 0.2265)",
  Table[N[(expN[N[1, 60], n, (1 + #/2)/(1 - #/2) &] - E) 4^n, 6], {n, {10, 20, 30}}]];
pr["ln 2 by Briggs 2^N (2^(1/2^N) - 1), error times 2^N (-> (ln 2)^2/2 = 0.2402)",
  Table[N[(2^n (2^(1/2^n) - 1) - Log[2]) 2^n, 6], {n, {10, 20, 30}}]];
pr["ln 2 symmetric 2^(N-1) (2^(1/2^N) - 2^(-1/2^N)), error times 4^N (-> (ln 2)^3/6 = 0.0555)",
  Table[N[(2^(n - 1) (2^(1/2^n) - 2^(-1/2^n)) - Log[2]) 4^n, 6], {n, {10, 20, 30}}]];
pr["Briggs with every square root by Newton from 1 (rational arithmetic), N = 20, 6 Newton steps each: error",
  N[2^20 (Nest[Function[a, Nest[(# + a/#)/2 &, 1, 6]], N[2, 100], 20] - 1) - Log[2], 4]];

Print["=== C. the circle ==="];
sc[x_, m_] := Module[{v = {x/2^(m - 1), 1}}, Do[v = {2 v[[1]] v[[2]], 1 - 2 v[[1]]^2}, {m - 1}]; v];
pr["sin, cos from seed (t,1) and (s,c) -> (2sc, 1 - 2s^2), x = 1, m = 20: errors", N[sc[N[1, 50], 20] - {Sin[1], Cos[1]}, 4]];
pr["single function: v = sin^2 under the logistic map 4 v (1 - v), seed (x/2^N)^2, x = 1, N = 20: error",
  N[Nest[4 # (1 - #) &, N[(1/2^20)^2, 60], 20] - Sin[1]^2, 4]];
pr["single function: c -> 2 c^2 - 1 (Chebyshev T_2) from 1 - (x/2^N)^2/2, x = 1, N = 20: error",
  N[Nest[2 #^2 - 1 &, N[1 - (1/2^20)^2/2, 60], 20] - Cos[1], 4]];
pr["pi by x <- x + C_m(x) with m_k = 2 + 3^k, x0 = 3/4: 2 x_k - pi",
  Module[{x = N[3/4, 300], out = {}}, Do[x = x + sc[x, 2 + 3^k][[2]]; AppendTo[out, N[2 x - Pi, 3]], {k, 1, 5}]; out]];
arch[k_] := Module[{s = N[1, 80], c = 0}, Do[c = Sqrt[N[(1 + c)/2, 80]]; s = s/(2 c), {k}]; 2^(k + 1) s];
pr["Archimedes / half-angle from the quarter turn (s, c) = (1, 0): 2^(k+1) s_k - pi, times 4^k (-> -pi^3/24 = -1.292)",
  Table[N[(arch[k] - Pi) 4^k, 6], {k, {10, 20, 30}}]];

Print["=== D. the hyperbola ==="];
hc[x_, m_] := Module[{v = {1, x/2^m}}, Do[v = {1 + 2 v[[2]]^2, 2 v[[1]] v[[2]]}, {m}]; v];
pr["cosh 1 + sinh 1 from seed (1, t) and (C, S) -> (1 + 2 S^2, 2 S C), m = 20: error", N[Total[hc[N[1, 50], 20]] - E, 4]];

Print["=== E. the lemniscate ==="];
lem[x_, m_] := Module[{v = {x/2^m, 1}}, Do[v = {2 v[[1]] v[[2]]/(1 + v[[1]]^4), (1 - 6 v[[1]]^4 + v[[1]]^8)/(1 + v[[1]]^4)^2}, {m}]; v];
pr["duplication sl(2u) = 2 sl sl'/(1 + sl^4), sl'(2u) = (1 - 6 sl^4 + sl^8)/(1 + sl^4)^2, symbolic check via sl' ^2 = 1 - sl^4",
  Module[{s, d}, Simplify[{D[2 s[u] d[u]/(1 + s[u]^4), u]/2 - (1 - 6 s[u]^4 + s[u]^8)/(1 + s[u]^4)^2} /.
      {Derivative[1][s][u] -> d[u], Derivative[1][d][u] -> -2 s[u]^3} /. d[u]^2 -> 1 - s[u]^4] === {0}]];
pr["sl = JacobiSN[x, -1]: pair recurrence at x = 1, m = 20 against JacobiSN, JacobiCN JacobiDN (= sl')",
  N[lem[N[1, 50], 20] - {JacobiSN[1, -1], JacobiCN[1, -1] JacobiDN[1, -1]}, 4]];
pr["error of sl_m(1) times 16^m, m = 10, 15, 20 (sl has no t^3 term: 4 bits per level)",
  Table[N[(lem[N[1, 80], m][[1]] - JacobiSN[1, -1]) 16^m, 6], {m, {10, 15, 20}}]];
pr["defect D = sl'^2 - (1 - sl^4): with sl'^2 = 1 - sl^4 + D the next defect is",
  Factor[((1 - 6 sv^4 + sv^8)/(1 + sv^4)^2)^2 - 1 + 16 sv^4 (1 - sv^4 + defect)^2/(1 + sv^4)^4]];
pr["single function u = sl^2 -> 4 u (1 - u^2)/(1 + u^2)^2 (Lattes map), seed (x/2^N)^2, x = 1, N = 20: error",
  N[Nest[4 # (1 - #^2)/(1 + #^2)^2 &, N[(1/2^20)^2, 60], 20] - JacobiSN[1, -1]^2, 4]];
varpi = Gamma[1/4]^2/(2 Sqrt[2 Pi]);
pr["lemniscate constant: Gamma(1/4)^2/(2 sqrt(2 pi)), pi/AGM(1, sqrt 2), 2 Integral dt/sqrt(1 - t^4)",
  N[{varpi, Pi/ArithmeticGeometricMean[1, Sqrt[2]], 2 Integrate[1/Sqrt[1 - t^4], {t, 0, 1}]}, 30]];
pr["varpi by x <- x + sl_m(x) (fixed point: first zero of sl, sl' = -1 there), m_k = 2 + 3^k, x0 = 5/2: x_k - varpi",
  Module[{x = N[5/2, 300], out = {}}, Do[x = x + lem[x, 2 + 3^k][[1]]; AppendTo[out, N[x - varpi, 3]], {k, 1, 5}]; out]];
pr["fixed-point bias of x <- x + sl_m(x) at fixed m = 20, 30 (times 16^m)",
  Table[N[(Nest[# + lem[#, m][[1]] &, N[5/2, 100], 8] - varpi) 16^m, 6], {m, {20, 30}}]];

Print["=== F. general elliptic curves (Weierstrass), Lattes map ==="];
wpDup[p_, g2_, g3_] := (6 p^2 - g2/2)^2/(4 (4 p^3 - g2 p - g3)) - 2 p;
pr["wp(2z) = wpDup(wp(z)), g2 = 4, g3 = 0, z = 0.37 and g2 = 0, g3 = 1, z = 0.29",
  N[{WeierstrassP[0.74, {4, 0}] - wpDup[WeierstrassP[0.37, {4, 0}], 4, 0], WeierstrassP[0.58, {0, 1}] - wpDup[WeierstrassP[0.29, {0, 1}], 0, 1]}, 4]];
pr["seed 1/t^2 + g2 t^2/20 + g3 t^4/28 at t = x/2^N, N = 20 doublings, x = 0.9 (g2 = 4, g3 = 0) and (0, 1): error",
  N[{Nest[wpDup[#, 4, 0] &, With[{t = N[0.9/2^20, 80]}, 1/t^2 + 4 t^2/20], 20] - WeierstrassP[0.9, {4, 0}],
     Nest[wpDup[#, 0, 1] &, With[{t = N[0.9/2^20, 80]}, 1/t^2 + t^4/28], 20] - WeierstrassP[0.9, {0, 1}]}, 4]];
pr["lemniscatic case: sl^2 = 1/wp(z; 4, 0), z = 0.7", N[JacobiSN[0.7, -1]^2 - 1/WeierstrassP[0.7, {4, 0}], 4]];
pr["real half-period omega for (4, 0) equals varpi/2", N[WeierstrassHalfPeriods[{4, 0}][[1]] - varpi/2, 4]];
om = WeierstrassHalfPeriods[{0, 1}][[1]];
pr["equianharmonic (g2, g3) = (0, 1): real half-period, and its ratio to Gamma(1/3)^3/pi (RootApproximant)",
  {N[om, 20], RootApproximant[N[om/(Gamma[1/3]^3/Pi), 60]]}];

Print["=== G. AGM: the fast halving (Gauss-Legendre / Brent-Salamin) ==="];
gl[k_] := Module[{a = N[1, 400], b = 1/Sqrt[N[2, 400]], t = N[1/4, 400], p = 1, an},
  Do[an = (a + b)/2; b = Sqrt[a b]; t = t - p (a - an)^2; a = an; p = 2 p, {k}]; (a + b)^2/(4 t)];
pr["Gauss-Legendre: log10 |pi_k - pi|, k = 1..5", Table[N[Log10[Abs[gl[k] - Pi]], 4], {k, 1, 5}]];
pr["Gauss's constant 1/AGM(1, sqrt 2) and varpi/pi", N[{1/ArithmeticGeometricMean[1, Sqrt[2]], varpi/Pi}, 20]];

Print["=== H. non-autonomous recurrences ==="];
apery = RecurrenceTable[{(n + 1)^3 u[n + 1] == (34 n^3 + 51 n^2 + 27 n + 5) u[n] - n^3 u[n - 1], u[0] == 1, u[1] == 5}, u, {n, 0, 20}];
aperyV = RecurrenceTable[{(n + 1)^3 v[n + 1] == (34 n^3 + 51 n^2 + 27 n + 5) v[n] - n^3 v[n - 1], v[0] == 0, v[1] == 6}, v, {n, 0, 20}];
pr["Apery: first u_n (integers)", apery[[;; 6]]];
pr["Apery: v_n/u_n - zeta(3) and (sqrt 2 - 1)^(8n), n = 5, 10, 20",
  Block[{$MaxExtraPrecision = 500}, Table[N[{aperyV[[n + 1]]/apery[[n + 1]] - Zeta[3], (Sqrt[2] - 1)^(8 n)}, 3], {n, {5, 10, 20}}]]];
pr["e as a P-recursive sum, sum_{k<=20} 1/k! - e", N[Sum[1/k!, {k, 0, 20}] - E, 3]];
