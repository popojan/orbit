(* Test the mechanism guess  C_S = (unit) * Product_{i in S} (1 - t_i)
   at 3/2, 5/2, 4/3.  Machinery copied verbatim from
   docs/sessions/2026-09-09-c-alpha-map-outside-view/scripts/04_conjugate_product.wl *)

masterPoly[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
riseSeq[p_, q_] := Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
ampl[ti_, rs_, j_] := Product[(2 ti - 1)/ti^(rs[[m + 1]] + 1), {m, 0, j - 1}];
cFromRoots[sub_, p_, q_] := Module[{rs = riseSeq[p, q], A, mat, c, s0, j0, rho},
  A = Table[ampl[ti, rs, j], {ti, sub}, {j, 0, q - 1}];
  mat = Table[A[[i, j + 1]]/sub[[i]], {j, 0, q - 1}, {i, 1, q}];
  c = LinearSolve[mat, ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[c[[i]] A[[i, j0 + 1]] sub[[i]]^s0, {i, 1, q}];
  (1 - rho)/2];
palQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];

intPoly[vals_] := Module[{poly, cl, dev},
  poly = Expand[Times @@ ((x - #) & /@ vals)];
  cl = CoefficientList[poly, x];
  dev = Max[Abs[Im[cl]]] + Max[Abs[Re[cl] - Round[Re[cl]]]];
  {Round[Re[cl]] . x^Range[0, Length[cl] - 1], dev}];

prec = 400;
Do[
 Module[{p = Numerator[r], q = Denominator[r], roots, subs, cV, pV, rV,
   cPoly, cDev, rPoly, rDev, facs, prodR, allEq},
  roots = t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> prec];
  subs = Subsets[roots, {q}];
  cV = cFromRoots[#, p, q] & /@ subs;
  pV = (Times @@ (1 - #)) & /@ subs;
  rV = cV/pV;

  Print["================  alpha = ", r, "   (#roots=", Length[roots],
    ", #subsets=", Length[subs], ")"];
  Print["  sanity: Product_all (1-t_i) = ", N[Chop[Times @@ (1 - roots)], 12],
    "   expected p-q = ", p - q];

  {cPoly, cDev} = intPoly[cV];
  Print["  C-side  : deg ", Exponent[cPoly, x], "  intdev ", N[cDev, 3],
    "  |const| ", Abs[Coefficient[cPoly, x, 0]],
    "  factors ", Exponent[#[[1]], x] & /@ FactorList[cPoly]];

  (* --- the mechanism test --- *)
  allEq = Max[Abs[rV - First[rV]]];
  Print["  ratio r_S = C_S / Prod_{i in S}(1-t_i):"];
  Print["    all equal?  max|r_S - r_1| = ", N[allEq, 4]];
  Print["    |r_S| range = ", N[{Min[Abs[rV]], Max[Abs[rV]]}, 8]];
  prodR = Times @@ rV;
  Print["    Product_S r_S = ", N[Chop[prodR], 12]];

  {rPoly, rDev} = intPoly[rV];
  Print["    minpoly-candidate of r_S: integrality dev = ", N[rDev, 3]];
  If[rDev < 10^-30,
   facs = FactorList[rPoly];
   Print["    deg ", Exponent[rPoly, x], "  monic=",
     Abs[Coefficient[rPoly, x, Exponent[rPoly, x]]] == 1,
     "  |const|=", Abs[Coefficient[rPoly, x, 0]],
     "  UNIT=", Abs[Coefficient[rPoly, x, 0]] == 1,
     "  palindromic=", palQ[rPoly]];
   Print["    factor degrees ", Exponent[#[[1]], x] & /@ facs];
   Print["    factor |const| ", Abs[Coefficient[#[[1]], x, 0]] & /@ facs];
   If[Exponent[rPoly, x] <= 20, Print["    ", rPoly]],
   Print["    >>> r_S are NOT algebraic integers of this shape (dev too big)"]];
  Print[""]],
 {r, {3/2, 5/2, 4/3}}];
