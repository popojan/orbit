(* 07_compound_scan.wl
   Tests PRE-REGISTERED hypotheses B1-B5 of README.md section 8.

   Exact route to P(x) = Prod_{|S|=q} (x - Prod_{i in S} z_i),  z_i = 1 - y_i:
   the multiset of q-fold products of eigenvalues of a matrix A is the eigenvalue multiset of
   the q-th compound (exterior power) Lambda^q(A).  Take A = companion matrix of the monic
   zetaPoly whose roots are the z_i.  Then P = charpoly(Lambda^q(A)), exact integers.

   B2 is the load-bearing test:  p - q >= 2  ==>  C(p/q) is NOT a unit and NOT palindromic.
   FALSIFIED BY: any slope with p - q >= 2 where |const term of minpoly(C)| == 1. *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

(* monic in z, roots z_i = 1 - y_i *)
zetaPoly[p_, q_] := Expand[(-1)^(p + q - 1) (kerPoly[p, q] /. y -> 1 - z)];

companionMat[poly_, var_] := Module[{cl, dd},
  cl = CoefficientList[poly, var]; dd = Length[cl] - 1; cl = cl/Last[cl];
  Join[Table[If[jj == ii + 1, 1, 0], {ii, 1, dd - 1}, {jj, 1, dd}], {-Most[cl]}]];

compoundMat[mat_, q_] := Module[{subs = Subsets[Range[Length[mat]], {q}]},
  Table[Det[mat[[s, t]]], {s, subs}, {t, subs}]];

palQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];

closedFormC[p_, q_, prec_] := Module[{yv},
  yv = y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> prec];
  Re[Times @@ (1 - Select[yv, Abs[#] < 1 &])]];

cap = 300;
slopes = SortBy[
   Select[Flatten[Table[If[GCD[p, q] == 1 && p > q, p/q, Nothing], {q, 1, 7}, {p, 2, 16}]],
    Binomial[Numerator[#] + Denominator[#] - 1, Denominator[#]] <= cap &],
   {Binomial[Numerator[#] + Denominator[#] - 1, Denominator[#]] &}];

Print["scanning ", Length[slopes], " slopes with Binomial[n,q] <= ", cap];
Print["alpha  p-q  n   deg P  factor degrees | deg(C) |N(C)| unit? palin? (p-q)^(dq/n) match"];
Print[StringJoin[Table["-", {105}]]];

Do[Module[{p = Numerator[r], q = Denominator[r], nn, zp, amat, cmat, pp, cl, facs,
   cNum, mine, mp, mcl, dC, constC, isUnit, isPal, pred, tm},
  nn = p + q - 1;
  zp = zetaPoly[p, q];
  amat = companionMat[zp, z];
  {tm, cmat} = AbsoluteTiming[compoundMat[amat, q]];
  pp = CharacteristicPolynomial[cmat, x];
  pp = Expand[pp/Coefficient[pp, x, Exponent[pp, x]]];
  cl = CoefficientList[pp, x];
  If[! AllTrue[cl, IntegerQ], Print[r, "  *** non-integer coefficients ***"]; Continue[]];
  facs = Select[FactorList[pp], Exponent[#[[1]], x] > 0 &];
  cNum = closedFormC[p, q, 120];
  mine = SelectFirst[facs, Abs[N[#[[1]] /. x -> cNum, 60]] < 10^-50 &];
  If[mine === Missing["NotFound"],
   Print[r, "  *** no factor vanishes at C ***"]; Continue[]];
  mp = mine[[1]]; mcl = CoefficientList[mp, x];
  dC = Exponent[mp, x]; constC = Abs[First[mcl]];
  isUnit = (constC == 1); isPal = palQ[mp];
  pred = If[p - q == 1, 1, (p - q)^(dC q/nn)];
  Print[r, "\t", p - q, "\t", nn, "\t", Exponent[pp, x], "\t",
    Exponent[#[[1]], x] & /@ facs, "\t", dC, "\t", constC, "\t",
    If[isUnit, "UNIT", "-"], "\t", If[isPal, "PALIN", "-"], "\t", pred, "\t",
    If[IntegerQ[pred] && constC == pred, "ok", "DIFFER"],
    "\t(", Round[tm, 0.1], " s)"]],
 {r, slopes}];
