(* (a) exact finite identity at lock-in for 53#: 1 = Sum_{k<=9} 1/D_k + 1/m, M | m; the stored limit terms 10, 11
   follow D' = D^2 - D + 1.  (b) alpha < 0: once M | m the score prefers the smallest z, d = M, term m + M,
   m' = m(m+M)/M, i.e. y = m/M follows y' = y^2 + y (scaled Sylvester). *)
D16 = {2, 3, 7, 43, 1833, 122655, 315491000, 2546233327458184, 15103821525005386115267};
m16 = 13419142627012707498362056205215445755677750;
Print["53#: 1 - Sum 1/D_k (k<=9) == 1/m: ", 1 - Total[1/D16] == 1/m16, ";  M | m: ", Divisible[m16, Times @@ Prime[Range[16]]]];
Print["D_11 == D_10^2 - D_10 + 1 (D_11 from the egypt-session limit run): ",
  180073388844109508594905763686067517378781468448794902976661001971573261961807600740251 == (m16 + 1)^2 - (m16 + 1) + 1];

limitAlpha[M_Integer, steps_Integer, alpha_] := Module[{ds = Divisors[M], R = 1, out = {}, rs = {1}, c, best},
  Do[
    c = Table[With[{q = 1/(d R)}, With[{z = If[IntegerQ[q], q + 1, Ceiling[q]]}, {z R - 1/d, z, d}]], {d, ds}];
    c = Select[c, #[[1]] > 0 && FreeQ[out, #[[2]] #[[3]]] &];
    best = First @ SortBy[c, {Round[N[Log[#[[1]]] - alpha Log[#[[2]]], 60], 10^-40] &,
       N[-#[[2]]^(1 - alpha), 40] &, -#[[3]] &}];
    AppendTo[out, best[[2]] best[[3]]];
    R = best[[1]]/best[[2]]; AppendTo[rs, R],
    {steps}];
  {out, rs}]
Do[Module[{M = Times @@ Prime[Range[K]], o, rs, lock, y},
   {o, rs} = limitAlpha[M, 12, alpha];
   lock = SelectFirst[Range[12], Numerator[rs[[#]]] == 1 && Divisible[Denominator[rs[[#]]], M] &, None];
   If[lock === None, Print["p", K, "# alpha=", alpha, ": no lock-in in 12 terms ", o],
    y = Denominator[rs[[lock]]]/M;
    Print["p", K, "# alpha=", alpha, ": locked after ", lock - 1, " terms; later terms / M: ", o[[lock ;;]]/M,
     ";  predicted M (y_j + 1) with y' = y^2 + y from y = ", y, ": ",
     o[[lock ;;]] == M (NestList[#^2 + # &, y, 12 - lock] + 1)]]],
  {K, {4, 6, 8}}, {alpha, {-1, -1/2}}];
