PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]]; << Orbit`
kernelN[p_, q_, y_] := PolynomialQuotient[y^(p + q) - 2 y^q + 1, y - 1, y];
(* exact symbolic product: Root objects of the degree p+q-1 polynomial *)
conjExact[r_] := With[{p = Numerator[r], q = Denominator[r]},
   Times @@@ Subsets[1 - Table[Root[Evaluate[kernelN[p, q, #]] &, k], {k, p + q - 1}], {q}]];
conjNum[r_, prec_] := With[{p = Numerator[r], q = Denominator[r]},
   Times @@@ Subsets[1 - (y /. NSolve[kernelN[p, q, y] == 0, y, WorkingPrecision -> prec]), {q}]];
(* 1. the product form equals the explicit polynomial *)
Do[With[{pe = conjExact[r], x0 = 17/10 + 3 I/7},
   Print[r, "  factors ", Length[pe], "  |prod - explicit| at a test point: ",
     N[Abs[N[Times @@ (x0 - pe), 40] - (BeattyBarrierPolynomial[r, x] /. x -> x0)]/Abs[BeattyBarrierPolynomial[r, x] /. x -> x0], 3],
     "   an exact factor: ", Short[pe[[1]], 1]]], {r, {3/2, 5/3, 7/3}}];
(* 2. cost: explicit coefficients vs product form *)
Do[Module[{t1, t2, t3, c, pol},
   {t2, c} = AbsoluteTiming[conjNum[r, 30]];
   {t3, pol} = AbsoluteTiming[If[Binomial[Numerator[r] + Denominator[r] - 1, Denominator[r]] <= 1300, BeattyBarrierPolynomial[r, x], Missing[]]];
   Print[r, "  D = ", Length[c], "  numeric conjugates: ", Round[t2, 0.01], " s   explicit polynomial: ", If[MissingQ[pol], "not attempted", Round[t3, 0.01]], " s",
     "   digits in largest coefficient: ", If[MissingQ[pol], "-", IntegerLength[Max[Abs[CoefficientList[pol, x]]]]],
     "   min|conj - C|: ", N[Min[Abs[c - BeattyBarrierConstant[r, WorkingPrecision -> 25]]], 2]]],
  {r, {7/4, 7/6, 9/5, 11/8}}];
