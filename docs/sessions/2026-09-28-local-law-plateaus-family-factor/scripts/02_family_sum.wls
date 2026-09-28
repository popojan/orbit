(* H2: inside a plateau, D_-+(eps) equals the sum of the exact jumps J(s) over the semiconvergent family
   members inside the interval, up to the contribution of all other rationals; the family sum is a
   truncated geometric series in mu^{q_n} up to the polynomial prefactor.  Machinery copied from
   docs/sessions/2026-09-22-irrational-slopes-local-law/scripts/01_local_law.wl. *)
<< Orbit`
prec = 30;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
qMin[lo_, hi_] := Module[{q = 1}, While[Floor[hi q] <= lo q, q++]; q];
qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q];
pRange[n_, m1_, m2_] := Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, m1 + 1, m2}];
increment[a_, eps_, side_, cA_] := Module[{x = a + side eps, q, nmax, s = 0, f1, f2},
  q = If[side < 0, qMin[x, a], qMinRight[a, x]];
  nmax = q + Ceiling[prec Log[10]/Log[1/mu[N[a]]]] + 400;
  Do[f1 = Floor[a n]; f2 = Floor[x n];
   If[f1 != f2, s += N[pRange[n, Min[f1, f2], Max[f1, f2]], prec]/n], {n, 1, nmax}];
  {q, If[side < 0, cA (1 - Exp[-s]), cA (Exp[s] - 1)]}];
J[r_] := BeattyBarrierConstant[r, Method -> "Series", WorkingPrecision -> prec] -
         BeattyBarrierConstant[r, "Barrier" -> "Strict", Method -> "Series", WorkingPrecision -> prec];

run[name_, cf_, level_, side_, ms_] := Module[{al, P, Q, fam, dist, cA, m0, step, rows},
  al = FromContinuedFraction[cf];
  P = Numerator /@ (FromContinuedFraction[Take[cf, #]] & /@ Range[1, level + 1]);
  Q = Denominator /@ (FromContinuedFraction[Take[cf, #]] & /@ Range[1, level + 1]);
  (* family at level n = level: s_m = (p_{n-1} + m p_n)/(q_{n-1} + m q_n); p_{-1}/q_{-1} = 1/0 *)
  fam = Table[(If[level == 0, 1, P[[level]]] + m P[[level + 1]])/(If[level == 0, 0, Q[[level]]] + m Q[[level + 1]]), {m, 1, cf[[level + 2]]}];
  step = Q[[level + 1]];
  dist = Abs[al - #] & /@ fam;
  cA = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec];
  Print["=== ", name, "  alpha = ", N[al, 12], "  level ", level, "  family step q_n = ", step, "  size ", Length[fam],
    "  side ", If[side < 0, "below (D-)", "above (D+)"], "  mu = ", N[mu[al], 6], "  1/(1-mu^step) = ", N[1/(1 - mu[al]^step), 6]];
  Print["m*   q     eps          D/J(s_m*)   famsum/J   geometric   other/D     (family members inside: m*..", Length[fam], ")"];
  Do[Module[{eps, q, D, Js, famsum, geo},
     eps = If[m == 1, dist[[1]] 3/2, Sqrt[dist[[m]] dist[[m - 1]]]];     (* midpoint of plateau m in log scale *)
     {q, D} = increment[al, eps, side, cA];
     Js = J /@ fam[[m ;;]];
     famsum = Total[Js]; geo = Sum[mu[al]^(i step), {i, 0, Length[fam] - m}];
     Print[m, "   ", q, "   ", ScientificForm[N[eps, 3], 3], "   ", N[D/Js[[1]], 8], "   ", N[famsum/Js[[1]], 8], "   ",
       N[geo, 8], "   ", ScientificForm[N[(D - famsum)/D, 3], 3]]],
   {m, ms}]];

(* bounded type, one large quotient early: [1; 1, 30, 1, 1, ...]; level 1 family (3+2m... ) below alpha, step q_1 = 1 *)
cfA = Join[{1, 1, 30}, ConstantArray[1, 40]];
run["one-big", cfA, 1, -1, {1, 2, 3, 5, 10, 20, 25, 28, 29, 30}];

(* the 2026-09-22 Liouville-type slope, level 2 family (3+13m)/(2+9m) above alpha, step q_2 = 9 *)
cfL = {1, 2, 4, 81}; q3 = Denominator[FromContinuedFraction[cfL]]; cfL = Append[cfL, q3^2];
q4 = Denominator[FromContinuedFraction[cfL]]; cfL = Join[cfL, {q4^2, 1}];
run["alpha_L", cfL, 2, +1, {1, 5, 20, 40, 49, 60, 70, 75, 78, 80, 81}];
