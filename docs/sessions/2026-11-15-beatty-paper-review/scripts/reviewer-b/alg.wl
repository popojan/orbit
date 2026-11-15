prec = 600;
doSlope[p_, q_] := Module[{n, poly, ys, subs, vals, P, coeffs, fac, x, degs, minp, cval, palin, s0, rise, amp, cs, ts, sysM, sol, rho, maxdev, idx, tt},
  n = p + q - 1;
  poly = PolynomialQuotient[y^(p + q) - 2 y^q + 1, y - 1, y];
  ys = y /. NSolve[poly == 0, y, WorkingPrecision -> prec];
  subs = Subsets[Range[n], {q}];
  vals = Times @@ (1 - ys[[#]]) & /@ subs;
  P = Expand[Times @@ (x - vals)];
  coeffs = CoefficientList[P, x];
  maxdev = Max[Abs[coeffs - Round[Re[coeffs]]]];
  P = FromDigits[Reverse[Round[Re[coeffs]]], x];
  fac = FactorList[P];
  s0 = Select[Range[n], Abs[ys[[#]]] < 1 &];
  cval = Times @@ (1 - ys[[s0]]);
  minp = SelectFirst[Rest[fac][[All, 1]], Abs[# /. x -> cval] < 10^(-100) &];
  palin = With[{cl = CoefficientList[minp, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];
  (* literal boundary system for every subset *)
  rise = Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
  amp[t_, j_] := Product[(2 t - 1)/t^(rise[[m + 1]] + 1), {m, 0, j - 1}];
  maxdevS = Max[Table[
     ts = ys[[S]]^q;
     sysM = Table[amp[ts[[i]], j]/ts[[i]], {j, 0, q - 1}, {i, 1, q}];
     sol = LinearSolve[sysM, ConstantArray[1, q]];
     rho = Sum[sol[[i]] amp[ts[[i]], Mod[1, q]] ts[[i]]^Floor[p/q], {i, 1, q}];
     Abs[(1 - rho)/2 - Times @@ (1 - ys[[S]])], {S, If[Length[subs] > 60, RandomSample[subs, 60], subs]}]];
  Print[{p, q}, " n=", n, " binom=", Binomial[n, q], " roundDev=", N[maxdev, 3],
   " factorDegs=", {Exponent[#[[1]], x], #[[2]]} & /@ Rest[fac],
   " degC=", Exponent[minp, x], " |N(C)|=", FactorInteger[Abs[minp /. x -> 0]],
   " predicted=", {p - q, Binomial[n - 1, q - 1]}, " palin=", palin,
   " trace=", -Coefficient[minp, x, Exponent[minp, x] - 1], " binom(p+q,q)=", Binomial[p + q, q],
   " maxdev C_S vs Pi_S(1)=", N[maxdevS, 3], " C=", N[cval, 20]];
  If[{p, q} == {3, 2}, Print[minp]];
  ];
Scan[doSlope @@ # &, {{2, 1}, {3, 1}, {4, 1}, {3, 2}, {5, 2}, {4, 3}, {5, 3}, {7, 2}, {5, 4}, {7, 3}, {7, 4}, {7, 5}}];
