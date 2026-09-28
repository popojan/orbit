(* H2 on the 2026-09-22 Liouville-type slope: level-2 family (3+13m)/(2+9m) above alpha, step q_2 = 9.
   Jumps cached once for the members m >= 45; 20 digits. *)
<< Orbit`
prec = 20;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q];
pRange[n_, m1_, m2_] := Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, m1 + 1, m2}];
incrementR[a_, eps_, cA_] := Module[{x = a + eps, q, nmax, s = 0, f1, f2},
  q = qMinRight[a, x];
  nmax = q + Ceiling[prec Log[10]/Log[1/mu[N[a]]]] + 400;
  Do[f1 = Floor[a n]; f2 = Floor[x n];
   If[f1 != f2, s += N[pRange[n, Min[f1, f2], Max[f1, f2]], prec]/n], {n, 1, nmax}];
  {q, cA (Exp[s] - 1)}];
J[r_] := BeattyBarrierConstant[r, Method -> "Series", WorkingPrecision -> prec] -
         BeattyBarrierConstant[r, "Barrier" -> "Strict", Method -> "Series", WorkingPrecision -> prec];
cfL = {1, 2, 4, 81}; q3 = Denominator[FromContinuedFraction[cfL]]; cfL = Append[cfL, q3^2];
q4 = Denominator[FromContinuedFraction[cfL]]; cfL = Join[cfL, {q4^2, 1}];
al = FromContinuedFraction[cfL];
fam = Table[(3 + 13 m)/(2 + 9 m), {m, 1, 81}]; dist = fam - al;
m0 = 45; Jtab = J /@ fam[[m0 ;;]];
Print["J cached for m = ", m0, "..81; ", Length[Jtab], " members; alpha = ", N[al, 15], "  mu = ", N[mu[al], 8], "  1/(1-mu^9) = ", N[1/(1 - mu[al]^9), 8]];
cA = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec];
Print["m*   q     eps        D+/J(s_m*)   famsum/J   geometric   geometric*(q/q_i)^1.5   other/D"];
Do[Module[{eps, q, D, Js, famsum, geo, geoc, qq},
   eps = Sqrt[dist[[m]] dist[[m - 1]]];
   {q, D} = incrementR[al, eps, cA];
   Js = Jtab[[m - m0 + 1 ;;]]; famsum = Total[Js];
   qq = 2 + 9 m;
   geo = Sum[mu[al]^(9 i), {i, 0, 81 - m}];
   geoc = Sum[mu[al]^(9 i) (qq/(qq + 9 i))^(3/2), {i, 0, 81 - m}];
   Print[m, "   ", q, "   ", N[eps, 3], "   ", N[D/Js[[1]], 8], "   ", N[famsum/Js[[1]], 8], "   ", N[geo, 6], "   ", N[geoc, 6], "   ", N[(D - famsum)/D, 3]]],
 {m, {49, 55, 60, 65, 70, 75, 78, 80, 81}}];
