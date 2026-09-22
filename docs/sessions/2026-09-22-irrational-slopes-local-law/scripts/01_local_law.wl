(* 01_local_law.wl -- H0-H3 of README section 1.

   D_-(eps) = C(a) - C(a - eps) = C(a) (1 - exp(-S_-)),
   D_+(eps) = C(a + eps) - C(a) = C(a) (exp(S_+) - 1),
   S_- = Sum_n [P(S_n > floor((a-eps) n)) - P(S_n > floor(a n))]/n   (>= 0),
   S_+ = Sum_n [P(S_n > floor(a n)) - P(S_n > floor((a+eps) n))]/n   (>= 0),
   P(S_n = k) = Binomial[n+k-1, k] 2^-(n+k) (exact), summed over the k between the two floors.
   Only columns where the floors differ contribute.  q_-(eps) = smallest q with a rational in
   (a - eps, a); q_+(eps) with a rational in (a, a + eps].  m_* of the paper equals q_-+. *)

<< Orbit`
prec = 60;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);

(* smallest denominator of a rational strictly between lo and hi (exact or high-precision) *)
qMin[lo_, hi_] := Module[{q = 1}, While[Floor[hi q] <= lo q, q++]; q];   (* p = Floor[hi q] < hi q; need p/q > lo *)
qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q]; (* p = Ceiling[lo q] > lo q; need p/q <= hi *)

pRange[n_, m1_, m2_] := Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, m1 + 1, m2}]; (* P(m1 < S_n <= m2) *)

(* returns {q, log(1/D)} for the left (side = -1) or right (side = +1) increment *)
increment[a_, eps_, side_, cA_] := Module[{x = a + side eps, q, nmax, s = 0, f1, f2, dd},
  q = If[side < 0, qMin[x, a], qMinRight[a, x]];
  nmax = q + Ceiling[10 Log[10]/Log[1/mu[N[a]]]] + 400;
  Do[f1 = Floor[a n]; f2 = Floor[x n];
   If[f1 != f2, s += N[pRange[n, Min[f1, f2], Max[f1, f2]], prec]/n],
   {n, 1, nmax}];
  dd = If[side < 0, cA (1 - Exp[-s]), cA (Exp[s] - 1)];
  {q, -Log[dd], nmax}];

Print["H0: w(M^2(n,k)) / w(n,k)^phi^2 on the phi-sector, n <= 30 -- min and max"];
w[n_, k_] := (n + k - 1)!/(n! k!) 2^-(n + k);
ratios = Flatten[Table[If[k > GoldenRatio n,
     N[w[n + k, n + 2 k]/w[n, k]^GoldenRatio^2, 20], Nothing], {n, 1, 30}, {k, 1, 60}]];
Print["    ", ScientificForm[Min[ratios], 3], " .. ", ScientificForm[Max[ratios], 3], "  (", Length[ratios], " points)"];
Print[""];

grid = Table[10^(-j/4), {j, 4, 24}];
Do[Module[{a = al, cA, lm, rows},
   cA = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec];
   lm = Log[1/mu[N[al, prec]]];
   Print["=== alpha = ", al, "   C = ", N[cA, 12], "   log(1/mu) = ", N[lm, 8]];
   Print["   eps        q-    log(1/D-)   q- log(1/mu)   resid-   resid-/log q-  |  q+    log(1/D+)   q+ log(1/mu)   resid+   resid+/log q+   q- sqrt(eps)"];
   rows = Table[Module[{e = N[eps, prec], L, R},
      L = increment[al, eps, -1, cA]; R = increment[al, eps, +1, cA];
      {N[eps, 3], L[[1]], N[L[[2]], 6], N[L[[1]] lm, 6], N[L[[2]] - L[[1]] lm, 4],
       N[(L[[2]] - L[[1]] lm)/Log[L[[1]]], 3],
       R[[1]], N[R[[2]], 6], N[R[[1]] lm, 6], N[R[[2]] - R[[1]] lm, 4],
       N[(R[[2]] - R[[1]] lm)/Log[R[[1]]], 3], N[L[[1]] Sqrt[eps], 4]}], {eps, grid}];
   Do[Print["   ", Row[r, "   "]], {r, rows}];
   Print["   H1 check: max |resid| = ", Max[Abs[rows[[All, 5]]] ~Join~ Abs[rows[[All, 10]]]],
    ";  max |resid|/(2 log q + 5) = ",
    N[Max[Join[Abs[rows[[All, 5]]]/(2 Log[rows[[All, 2]]] + 5), Abs[rows[[All, 10]]]/(2 Log[rows[[All, 7]]] + 5)]], 3]];
   Print["   ratio log(1/D-)/(q- log(1/mu)) at the 5 smallest eps: ", N[rows[[-5 ;;, 3]]/rows[[-5 ;;, 4]], 5]];
   Print["   local exponent log q- / log(1/eps): ", N[Log[rows[[All, 2]]]/Log[1/grid], 3]];
   Print[""]],
  {al, {GoldenRatio, Sqrt[2], E}}];

Print["H2: q_-(phi, eps) values on the grid and Fibonacci membership: "];
qs = Table[qMin[GoldenRatio - eps, GoldenRatio], {eps, grid}];
Print["    ", qs, "   all Fibonacci: ", AllTrue[qs, IntegerQ[Sqrt[5 #^2 + 4]] || IntegerQ[Sqrt[5 #^2 - 4]] &]];
Print["    band of q- sqrt(eps): ", N[MinMax[qs Sqrt[grid]], 5], "  ratio ", N[Max[qs Sqrt[grid]]/Min[qs Sqrt[grid]], 5], "  (phi^2 = ", N[GoldenRatio^2, 5], ")"];
