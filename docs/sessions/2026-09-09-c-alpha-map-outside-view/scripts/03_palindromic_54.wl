(* 03_palindromic_54.wl — minimal polynomial of C(5/4) (degree bound binom(8,4)=70) and C(7/3) (bound 84)
   at 2000 digits; tests the refined conjecture "palindromic iff p - q = 1", norm = (p-q)^e. *)
PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
masterPoly[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
subUnitRoots[p_, q_, wp_] := Select[t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> wp], Abs[#] < 1 &];
riseSeq[p_, q_] := Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
ampl[ti_, rs_, j_] := Product[(2 ti - 1)/ti^(rs[[m + 1]] + 1), {m, 0, j - 1}];
cExact[p_, q_, strict_, wp_] := Module[{sub, rs, A, mat, c, s0, j0, rho},
  sub = subUnitRoots[p, q, wp];
  rs = riseSeq[p, q];
  A = Table[ampl[ti, rs, j], {ti, sub}, {j, 0, q - 1}];
  mat = Table[If[strict && j == 0, A[[i, 1]], A[[i, j + 1]]/sub[[i]]], {j, 0, q - 1}, {i, 1, q}];
  c = LinearSolve[mat, ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[c[[i]] A[[i, j0 + 1]] sub[[i]]^s0, {i, 1, q}];
  Re[(1 - rho)/2]];
palindromicQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];
Do[
  Module[{p = Numerator[r], q = Denominator[r], cv, dmax, poly, cl, time},
    dmax = Binomial[p + q - 1, q];
    {time, cv} = AbsoluteTiming[cExact[p, q, False, 2000]];
    Print[r, "  C=", N[cv, 20], "  degBound=", dmax, "  (", Round[time], " s for the value)"];
    {time, poly} = AbsoluteTiming[RootApproximant[cv, dmax]];
    poly = If[Head[poly] === Root, MinimalPolynomial[poly, x], Null];
    If[poly =!= Null,
      cl = CoefficientList[poly, x];
      Print["     deg=", Exponent[poly, x], "  monic=", Last[cl] == 1, "  palindromic=", palindromicQ[poly],
        "  |const|=", Abs[First[cl]], "  factor: ", FactorInteger[Abs[First[cl]]], "  p-q=", p - q,
        "  irreducible=", IrreduciblePolynomialQ[poly], "  residual=", N[Abs[poly /. x -> cv], 3],
        "  maxcoef=", Max[Abs[cl]], "  (", Round[time], " s)"];
      Print["     minpoly: ", poly],
      Print["     RootApproximant found nothing (", Round[time], " s)"]]],
  {r, {5/4, 7/3}}];
