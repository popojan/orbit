(* 07_root_selection_benchmark.wl -- once the compound polynomial P is cheap, how do we return the
   exact C(p/q) as a canonical Root?  Candidates, timed at degrees 210, 252, 462, 924:
   (a) Root[{Function[x, P], x0}] with a 50-digit x0; then N[., 60] accuracy and RootReduce cost;
   (b) N[Root[P, k], 30] for k = 1..4 (index search by numeric comparison);
   (c) CountRoots on a narrow interval only (is the slow part the -Infinity tail?). *)
<< Orbit`
compoundPoly[p_, q_, x_] := Module[{n = p + q - 1, dd = Binomial[p + q - 1, q], e, ps, EE, c},
  e = Table[Binomial[p + q, m] - 2 Binomial[q, p + q - m], {m, 0, n}];
  ps = ConstantArray[0, q dd];
  Do[ps[[j]] = Sum[(-1)^(m - 1) e[[m + 1]] ps[[j - m]], {m, 1, Min[j - 1, n]}] +
     If[j <= n, (-1)^(j - 1) j e[[j + 1]], 0], {j, 1, q dd}];
  EE = Table[Module[{ee = ConstantArray[0, q + 1]}, ee[[1]] = 1;
     Do[ee[[k + 1]] = Sum[(-1)^(i - 1) ee[[k - i + 1]] ps[[i m]], {i, 1, k}]/k, {k, 1, q}];
     ee[[q + 1]]], {m, 1, dd}];
  c = ConstantArray[0, dd + 1]; c[[1]] = 1;
  Do[c[[j + 1]] = Sum[(-1)^(i - 1) c[[j - i + 1]] EE[[i]], {i, 1, j}]/j, {j, 1, dd}];
  Sum[(-1)^j c[[j + 1]] x^(dd - j), {j, 0, dd}]];
Do[Module[{p = Numerator[al], q = Denominator[al], P, x0, cnum, ta, ra, err, trr, rr, tb, ks, tc, cnt},
   P = compoundPoly[p, q, x];
   cnum = BeattyBarrierConstant[al, Method -> "KernelRoots", WorkingPrecision -> 80];
   x0 = N[cnum, 50];
   Print["=== ", al, " degree ", Exponent[P, x]];
   {ta, ra} = AbsoluteTiming[Root[{Function[x, Evaluate[P]], x0}]];
   err = Abs[N[ra, 70] - cnum];
   Print["  (a) Root[{f, x0}]: ", Round[ta, 0.01], " s, head ", Head[ra], ", |N[r,70] - C| = ", ScientificForm[err, 2]];
   {trr, rr} = AbsoluteTiming[TimeConstrained[RootReduce[ra], 300, $Aborted]];
   Print["      RootReduce of it: ", If[rr === $Aborted, ">300 s", ToString[Round[trr, 0.01]] <> " s, form " <> ToString[Head[rr]] <>
      If[Head[rr] === Root, ", index " <> ToString[rr[[2]]], ""]]];
   {tb, ks} = AbsoluteTiming[TimeConstrained[Table[Abs[N[Root[Evaluate[P], k], 30] - x0] < 10^-20, {k, 1, 4}], 300, $Aborted]];
   Print["  (b) N[Root[P, k], 30], k = 1..4: ", If[ks === $Aborted, ">300 s", ToString[Round[tb, 0.01]] <> " s, matches " <> ToString[ks]]];
   {tc, cnt} = AbsoluteTiming[TimeConstrained[CountRoots[P, {x, Rationalize[x0 - 10^-30, 10^-45], Rationalize[x0 + 10^-30, 10^-45]}], 300, $Aborted]];
   Print["  (c) CountRoots on the 1e-30 window: ", If[cnt === $Aborted, ">300 s", ToString[Round[tc, 0.01]] <> " s, count " <> ToString[cnt]]]],
  {al, {7/4, 6/5, 7/5, 7/6}}];
