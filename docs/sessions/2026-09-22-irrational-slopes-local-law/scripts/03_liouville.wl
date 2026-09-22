(* 03_liouville.wl -- H4 of README section 3: a slope with irrationality exponent 4.
   alpha_L = [1; 2, 4, 81, 534361, q4^2, ...], a_{k+1} = q_k^2.  The exact tail beyond a_5 changes
   alpha by < 1/q5^2 ~ 1e-35 and no floor with n <= 10^4 sees it, so the rational proxy with
   a_6 = 1 is exact for everything computed here. *)
<< Orbit`
prec = 60;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
qMin[lo_, hi_] := Module[{q = 1}, While[Floor[hi q] <= lo q, q++]; q];
qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q];
pRange[n_, m1_, m2_] := Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, m1 + 1, m2}];
increment[a_, eps_, side_, cA_] := Module[{x = a + side eps, q, nmax, s = 0, f1, f2, dd},
  q = If[side < 0, qMin[x, a], qMinRight[a, x]];
  nmax = q + Ceiling[10 Log[10]/Log[1/mu[N[a]]]] + 400;
  Do[f1 = Floor[a n]; f2 = Floor[x n];
   If[f1 != f2, s += N[pRange[n, Min[f1, f2], Max[f1, f2]], prec]/n], {n, 1, nmax}];
  dd = If[side < 0, cA (1 - Exp[-s]), cA (Exp[s] - 1)];
  {q, -Log[dd]}];

cf = {1, 2, 4, 81};
qs = Denominator[FromContinuedFraction[#]] & /@ Table[Take[cf, k], {k, 2, 4}];  (* q1, q2, q3 *)
a4 = qs[[3]]^2; cf = Append[cf, a4];
q4 = Denominator[FromContinuedFraction[cf]]; a5 = q4^2; cf = Join[cf, {a5, 1}];
aL = FromContinuedFraction[cf];
Print["alpha_L = [1; ", Row[Rest[cf], ", "], "]  ~ ", N[aL, 20]];
Print["q1..q4 = ", Append[qs, q4], ";  convergents p2/q2 = ", FromContinuedFraction[Take[cf, 3]],
  " (below), p3/q3 = ", FromContinuedFraction[Take[cf, 4]], " (above)"];
Print["distances: alpha - p2/q2 = ", N[aL - FromContinuedFraction[Take[cf, 3]], 5],
  ",  p3/q3 - alpha = ", N[FromContinuedFraction[Take[cf, 4]] - aL, 5],
  ",  mediant 13/9 (+) p3/q3 has denominator ", 9 + qs[[3]]];
cA = BeattyBarrierConstant[aL, Method -> "Series", WorkingPrecision -> prec];
lm = Log[1/mu[N[aL, prec]]];
pred = Log[Sqrt[2 Pi N[aL, prec] (N[aL, prec] + 1)]/cA];
Print["C(alpha_L) = ", N[cA, 15], "   mu = ", N[mu[N[aL, 20]], 8], "   log(1/mu) = ", N[lm, 6],
  "   predicted residual constant = ", N[pred, 6]];
Print[""];
Print["eps        | q-    log(1/D-)   exponent-   resid- - 1.5 log q-   | q+    log(1/D+)   exponent+   resid+ - 1.5 log q+"];
grid = Table[10^(-j/2), {j, 2, 20}];  (* below 1e-10 the left-side q_- exceeds 10^7 and the loops become infeasible *)
Do[Module[{L = increment[aL, eps, -1, cA], R = increment[aL, eps, +1, cA]},
   Print[N[eps, 3], "   ", L[[1]], "   ", N[L[[2]], 8], "   ", N[Log[L[[1]]]/Log[1/eps], 3], "   ",
    N[L[[2]] - L[[1]] lm - 3/2 Log[L[[1]]], 5], "   |   ",
    R[[1]], "   ", N[R[[2]], 8], "   ", N[Log[R[[1]]]/Log[1/eps], 3], "   ",
    N[R[[2]] - R[[1]] lm - 3/2 Log[R[[1]]], 5]]],
  {eps, grid}];
