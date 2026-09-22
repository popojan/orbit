(* Does the mechanism reproduce |N| = (p-q)^(d q/(p+q-1)) factor by factor? *)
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

prec = 400;
Do[
 Module[{p = Numerator[r], q = Denominator[r], roots, subs, cV, cTrue, cl, poly, facs, n},
  roots = t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> prec];
  n = Length[roots];
  subs = Subsets[roots, {q}];
  cV = cFromRoots[#, p, q] & /@ subs;
  cTrue = Re[cFromRoots[Select[roots, Abs[#] < 1 &], p, q]];
  cl = Round[Re[CoefficientList[Expand[Times @@ ((x - #) & /@ cV)], x]]];
  poly = cl . x^Range[0, Length[cl] - 1];
  facs = Select[FactorList[poly], Exponent[#[[1]], x] > 0 &];
  Print["alpha = ", r, "   p-q = ", p - q, "   #master roots n = ", n];
  Do[Module[{f = fc[[1]], d, cst, pred, isC},
     d = Exponent[f, x]; cst = Abs[Coefficient[f, x, 0]];
     pred = (p - q)^(d q/(n));
     isC = Abs[N[f /. x -> cTrue, 50]] < 10^-200;
     Print["   deg ", d, "  |const| ", cst, "   predicted (p-q)^(d*q/n) = ", pred,
       "   match ", cst == pred, If[isC, "   <== minimal polynomial of C", ""]]],
   {fc, facs}];
  Print[""]],
 {r, {3/2, 5/2, 4/3, 5/3, 7/2}}];
