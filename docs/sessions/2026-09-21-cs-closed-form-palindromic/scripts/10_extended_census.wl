(* 10_extended_census.wl
   Executes open items 1(ii) and 2 of README section 12.

   E1 (pre-registered): N is irreducible for every coprime p > q >= 1 with p + q <= 200,
       except (p,q) = (5,2).  FALSIFIED BY any second reducible slope.
   E2 (pre-registered): B2 and B3 continue to hold on every slope with
       300 < Binomial[n,q] <= 1000 not covered by script 07 -- all of which have p - q >= 2
       except the control 7/6.  FALSIFIED BY a unit or palindromic C with p - q >= 2,
       or by a non-palindromic C at 7/6. *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

Print["=== E1: N-irreducibility census, p + q <= 200 ==="];
pairs = Select[
   Flatten[Table[If[GCD[p, q] == 1 && p > q, {p, q}, Nothing], {q, 1, 199}, {p, 2, 199}], 1],
   Total[#] <= 200 &];
Print["slopes to test: ", Length[pairs]];
red = {};
Do[Module[{p = pr[[1]], q = pr[[2]], facs},
   facs = Select[FactorList[kerPoly[p, q]], Exponent[#[[1]], y] > 0 &];
   If[Length[facs] > 1 || facs[[1, 2]] > 1,
    AppendTo[red, {p, q, Exponent[#[[1]], y] & /@ facs}]]],
 {pr, pairs}];
Print["reducible: ", Length[red], " of ", Length[pairs], "   -> ", red];
Print[If[red === {{5, 2, {3, 3}}},
  "E1 CONFIRMED: (5,2) still the unique exception at p+q <= 200.",
  "E1: exception list differs from {(5,2)} -- see above."]];

Print[""];
Print["=== E2: B2/B3 on the next band of slopes, 300 < Binomial[n,q] <= 1000 ==="];
zetaPoly[p_, q_] := Expand[(-1)^(p + q - 1) (kerPoly[p, q] /. y -> 1 - z)];
companionMat[poly_, var_] := Module[{cl, dd},
  cl = CoefficientList[poly, var]; dd = Length[cl] - 1; cl = cl/Last[cl];
  Join[Table[If[jj == ii + 1, 1, 0], {ii, 1, dd - 1}, {jj, 1, dd}], {-Most[cl]}]];
compoundMat[mat_, q_] := Module[{subs = Subsets[Range[Length[mat]], {q}]},
  Table[Det[mat[[s, t]]], {s, subs}, {t, subs}]];
palQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];

band = SortBy[
   Select[Flatten[Table[If[GCD[p, q] == 1 && p > q, p/q, Nothing], {q, 1, 8}, {p, 2, 32}]],
    300 < Binomial[Numerator[#] + Denominator[#] - 1, Denominator[#]] <= 1000 &],
   Binomial[Numerator[#] + Denominator[#] - 1, Denominator[#]] &];
Print["band: ", band];
Print[""];
Print["alpha\tp-q\tn\tdeg P\tfactors\tdeg C\t|N(C)|=pred?\tunit?\tpalin?\ttime"];

Do[Module[{p = Numerator[r], q = Denominator[r], nn, pp, cl, facs, yv, cNum, resid, mine,
   mp, dC, constC, pred, tm},
  nn = p + q - 1;
  {tm, pp} = AbsoluteTiming[
    CharacteristicPolynomial[compoundMat[companionMat[zetaPoly[p, q], z], q], x]];
  pp = Expand[pp/Coefficient[pp, x, Exponent[pp, x]]];
  cl = CoefficientList[pp, x];
  facs = Select[FactorList[pp], Exponent[#[[1]], x] > 0 &];
  yv = y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> 800];
  cNum = Re[Times @@ (1 - Select[yv, Abs[#] < 1 &])];
  resid = Table[Abs[N[fc[[1]] /. x -> cNum, 500]]/Max[Abs[CoefficientList[fc[[1]], x]]],
    {fc, facs}];
  mine = facs[[First[Ordering[resid, 1]]]];
  mp = mine[[1]]; dC = Exponent[mp, x]; constC = Abs[Coefficient[mp, x, 0]];
  pred = (p - q)^(dC q/nn);
  Print[r, "\t", p - q, "\t", nn, "\t", Exponent[pp, x], "\t",
    Exponent[#[[1]], x] & /@ facs, "\t", dC, "\t",
    If[IntegerQ[pred] && constC == pred, "ok", ToString[constC] <> " vs " <> ToString[pred]],
    "\t", If[constC == 1, "UNIT", "-"], "\t", If[palQ[mp], "PALIN", "-"], "\t",
    Round[tm, 0.1], " s   intcoef: ", AllTrue[cl, IntegerQ]]],
 {r, band}];
