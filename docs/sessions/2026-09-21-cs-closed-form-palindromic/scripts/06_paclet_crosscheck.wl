(* 06_paclet_crosscheck.wl
   Independent cross-check of the closed form  C(p/q) = Prod_{|y_i|<1} (1 - y_i)
   against Orbit`BeattyBarrierConstant, which computes C by the Sparre Andersen series
   -- a completely different route (no kernel roots, no subsets).

   Also: the closed form needs only the sub-unit roots, so it costs one root-find of
   degree p+q-1 plus a product. No subset enumeration, no DP, no series tail bound.
   Slopes with large p+q are included precisely because the Binomial(n,q) conjugate
   count is astronomically out of reach there while the closed form is not. *)

PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

closedForm[r_, prec_] := Module[{p = Numerator[r], q = Denominator[r], yv},
  yv = y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> prec];
  Re[Times @@ (1 - Select[yv, Abs[#] < 1 &])]];

prec = 60;
Print["slope        closed form (30 digits)              paclet series                     agree"];
Do[Module[{cf, pk, ok, tRoot, tSer},
   {tRoot, cf} = AbsoluteTiming[closedForm[r, prec]];
   {tSer, pk} = AbsoluteTiming[BeattyBarrierConstant[r, WorkingPrecision -> 30]];
   ok = Abs[cf - pk] < 10^-25;
   Print[r, "\t", N[cf, 30], "\t", N[pk, 28], "\t", If[ok, "OK", "*** MISMATCH ***"],
     "\t(roots ", Round[tRoot, 0.01], " s, series ", Round[tSer, 0.01], " s)"]],
 {r, {3/2, 5/2, 4/3, 7/3, 5/4, 8/5, 12/7, 22/7, 17/12, 41/29, 99/70}}];

Print[""];
Print["conjugate counts Binomial[p+q-1, q] for the same slopes (why the closed form matters):"];
Do[Print["  ", r, "   n = ", Numerator[r] + Denominator[r] - 1,
   "   #conjugates = ", Binomial[Numerator[r] + Denominator[r] - 1, Denominator[r]]],
 {r, {3/2, 8/5, 22/7, 17/12, 41/29, 99/70}}];
