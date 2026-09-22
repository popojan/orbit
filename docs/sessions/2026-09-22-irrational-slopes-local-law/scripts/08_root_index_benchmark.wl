(* 08_root_index_benchmark.wl -- the canonical form needs Root[m, k]; Root[{f, x0}] (script 07 (a))
   does not numericize, CountRoots on a window is too slow at degree 924 (282 s).  Candidates for
   the index k: (i) RootIntervals[m] (one isolation of all real roots), (ii) NSolve Reals,
   (iii) N[Root[m, k], 60] for k = 1.. until match.  Also: cost of FactorList at 462 and 924. *)
<< Orbit`
Do[Module[{P, tF, fl, m, x0, tI, iv, kI, tN, rts, kN, tK, kK, ok},
   P = BeattyBarrierPolynomial[al, x];
   {tF, fl} = AbsoluteTiming[FactorList[P]];
   m = First[MaximalBy[Select[First /@ fl, Exponent[#, x] > 0 &], Exponent[#, x] &]];
   x0 = N[BeattyBarrierConstant[al, Method -> "KernelRoots", WorkingPrecision -> 80], 60];
   Print["=== ", al, " degree ", Exponent[P, x], "  FactorList: ", Round[tF, 0.01], " s, factor degrees ",
     Exponent[#, x] & /@ Select[First /@ fl, Exponent[#, x] > 0 &]];
   {tI, iv} = AbsoluteTiming[TimeConstrained[RootIntervals[m], 600, $Aborted]];
   kI = If[iv === $Aborted, $Aborted, Position[iv[[1]], {a_, b_} /; a <= x0 <= b, 1, 1]];
   Print["  (i)  RootIntervals: ", If[iv === $Aborted, ">600 s", ToString[Round[tI, 0.01]] <> " s, " <> ToString[Length[iv[[1]]]] <> " real roots, x0 in interval " <> ToString[kI]]];
   {tN, rts} = AbsoluteTiming[TimeConstrained[x /. NSolve[m == 0, x, Reals, WorkingPrecision -> 40], 600, $Aborted]];
   kN = If[rts === $Aborted, $Aborted, Position[Sort[rts], r_ /; Abs[r - x0] < 10^-25, 1, 1]];
   Print["  (ii) NSolve Reals: ", If[rts === $Aborted, ">600 s", ToString[Round[tN, 0.01]] <> " s, " <> ToString[Length[rts]] <> " real roots, match at " <> ToString[kN]]];
   {tK, kK} = AbsoluteTiming[If[kI === $Aborted, $Aborted, Module[{k = kI[[1, 1]]}, {k, Abs[N[Root[m, k], 60] - x0] < 10^-50}]]];
   Print["  (iii) verify N[Root[m, k], 60] at k from (i): ", Round[tK, 0.01], " s, ", kK]],
  {al, {7/4, 6/5, 7/5, 7/6}}];
