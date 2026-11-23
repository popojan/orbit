PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* Dedekind-cut brackets of Sqrt[13] at ~10^5 digits: time, digits (-log10 width), size of the lower end *)
d = 13; {px, py} = PellSolve[d];
SetAttributes[measure, HoldRest];
measure[name_, expr_] := Module[{t, iv, lo, hi, w},
  t = First@AbsoluteTiming[Do[iv = expr, {3}]]/3; {lo, hi} = {Min[iv], Max[iv]};
  w = N[-Log10[hi - lo], 8];
  Print[StringPadRight[name, 46], " time ", StringPadLeft[ToString@NumberForm[1000 t, {6, 1}], 8], " ms   digits ", StringPadLeft[ToString@Round[w], 7],
   "   den digits ", StringPadLeft[ToString@IntegerLength@Denominator[lo], 8],
   "   digits/den ", NumberForm[N[w/IntegerLength@Denominator[lo]], 3],
   "   cut lo*hi==D ", lo hi == d, "  lo^2<D<hi^2 ", lo^2 < d < hi^2]];
measure["SuperparticularSqrt[13, 19] (no Pell, x=7/6)", SuperparticularSqrt[13, 19]];
measure["SuperparticularSqrt[{649,180}, 15] (Pell)", SuperparticularSqrt[{px, py}, 15]];
measure["SqrtInterval[13, 32200] (= EgyptSqrt, Pell)", SqrtInterval[13, 32200]];
measure["BabylonianSqrt[13, 18/5, 14]", BabylonianSqrt[13, 18/5, 14]];
measure["BabylonianSqrt[13, 649/180, 13] (Pell start)", BabylonianSqrt[13, px/py, 13]];
measure["NestedChebyshevSqrt[13, 1, {1, 7}]", NestedChebyshevSqrt[13, 1, {1, 7}]];
measure["SuperparticularSqrt[13, 18] (no Pell, x=7/6)", SuperparticularSqrt[13, 18]];
measure["NestedChebyshevSqrt[13, (x-1)/y, {2, 5}] (Pell)", NestedChebyshevSqrt[13, (px - 1)/py, {2, 5}]];
Print["--- after the default start Floor[Sqrt[m n]]/n (2026-11-23) ---"];
measure["SuperparticularSqrt[13, 16] (default start 3)", SuperparticularSqrt[13, 16]];
measure["SuperparticularSqrt[13, 17] (default start 3)", SuperparticularSqrt[13, 17]];
measure["SuperparticularSqrt[13, 15, Start -> 18/5]", SuperparticularSqrt[13, 15, "Start" -> 18/5]];
