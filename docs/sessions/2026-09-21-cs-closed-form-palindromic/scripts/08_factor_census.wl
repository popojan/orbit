(* 08_factor_census.wl
   Tests PRE-REGISTERED hypotheses C1-C3 of README.md section 10, and repairs the two
   slopes (10/3, 11/3) where 07 failed to identify C's factor (precision, not math).

   N(y) = (y^(p+q) - 2 y^q + 1)/(y - 1), n = p+q-1 roots, Prod(1 - y_i) = N(1) = p - q.
   C(p/q) = Prod over the q roots of modulus < 1.

   C3 (the sharp one): C can be a unit with p - q >= 2 ONLY IF every irreducible factor N_j
   with |N_j(1)| >= 2 contains no small root.  FALSIFIES B2 if found. *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

smallCount[poly_, prec_] := Module[{rts},
  rts = y /. NSolve[poly == 0, y, WorkingPrecision -> prec];
  Count[rts, _?(Abs[#] < 1 &)]];

pairs = Flatten[Table[If[GCD[p, q] == 1 && p > q, {p, q}, Nothing],
   {q, 1, 20}, {p, 2, 39}], 1];
pairs = Select[pairs, Total[#] <= 40 &];

Print["=== PART A: factorisation census of N over ", Length[pairs], " slopes (p+q <= 40) ==="];
reducible = {};
Do[Module[{p = pr[[1]], q = pr[[2]], poly, facs},
   poly = kerPoly[p, q];
   facs = Select[FactorList[poly], Exponent[#[[1]], y] > 0 &];
   If[Length[facs] > 1 || facs[[1, 2]] > 1,
    AppendTo[reducible, {p, q, facs}]]],
 {pr, pairs}];
Print["reducible N: ", Length[reducible], " of ", Length[pairs], " slopes"];
Print[""];
Print["p/q\tp-q\tn\tfactor degrees\tN_j(1)\t\t#small per factor\tC3 risk?"];
Print[StringJoin[Table["-", {100}]]];

c3hits = {};
Do[Module[{p = rd[[1]], q = rd[[2]], facs = rd[[3]], degs, vals, smalls, risk},
   degs = Exponent[#[[1]], y] & /@ facs;
   vals = (#[[1]] /. y -> 1) & /@ facs;
   smalls = smallCount[#[[1]], 80] & /@ facs;
   (* C3: a factor with |N_j(1)| >= 2 that contains NO small root *)
   risk = AnyTrue[Range[Length[facs]], Abs[vals[[#]]] >= 2 && smalls[[#]] == 0 &];
   If[risk, AppendTo[c3hits, {p, q, degs, vals, smalls}]];
   Print[p, "/", q, "\t", p - q, "\t", p + q - 1, "\t", degs, "\t", vals, "\t", smalls,
     "\t", If[risk, "*** C3 HIT ***", "no"],
     "\tmultiplicities ", #[[2]] & /@ facs]],
 {rd, reducible}];

Print[""];
Print["=== PART C: C3 verdict ==="];
If[Length[c3hits] == 0,
 Print["  no slope in the census has a factor with |N_j(1)| >= 2 and zero small roots."];
 Print["  ==> B2 (palindromic <=> p = q+1) survives; C stays non-unit whenever p - q >= 2."],
 Print["  *** ", Length[c3hits], " CANDIDATE COUNTEREXAMPLES TO B2 ***: ", c3hits]];

Print[""];
Print["=== PART B: type decomposition (C1/C2) on reducible slopes ==="];
Do[Module[{p = rd[[1]], q = rd[[2]], facs = rd[[3]], nj, vj, types, predDeg, predConst},
   nj = Exponent[#[[1]], y] & /@ facs;
   vj = (#[[1]] /. y -> 1) & /@ facs;
   If[Binomial[p + q - 1, q] > 300, Continue[]];
   types = Select[Tuples[Range[0, q], Length[nj]],
     Function[tt, Total[tt] == q && And @@ Table[tt[[j]] <= nj[[j]], {j, Length[nj]}]]];
   predDeg = (Times @@ MapThread[Binomial, {nj, #}]) & /@ types;
   predConst = Table[
     Times @@ Table[Abs[vj[[j]]]^(t[[j]] (Times @@ MapThread[Binomial, {nj, t}])/nj[[j]]),
       {j, Length[nj]}],
     {t, types}];
   Print["  ", p, "/", q, "  n_j = ", nj, "  N_j(1) = ", vj];
   Print["    types ", types];
   Print["    C1 predicted block degrees ", predDeg, "   (sum ", Total[predDeg],
     " = Binomial[n,q] = ", Binomial[p + q - 1, q], ": ",
     Total[predDeg] == Binomial[p + q - 1, q], ")"];
   Print["    C2 predicted block |const| ", predConst,
     "   (product ", Times @@ predConst, " = (p-q)^Binomial[n-1,q-1] = ",
     (p - q)^Binomial[p + q - 2, q - 1], ": ",
     (Times @@ predConst) == (p - q)^Binomial[p + q - 2, q - 1], ")"]],
 {rd, reducible}];

Print[""];
Print["=== PART D: repair of 10/3 and 11/3 from script 07 (higher precision) ==="];
zetaPoly[p_, q_] := Expand[(-1)^(p + q - 1) (kerPoly[p, q] /. y -> 1 - z)];
companionMat[poly_, var_] := Module[{cl, dd},
  cl = CoefficientList[poly, var]; dd = Length[cl] - 1; cl = cl/Last[cl];
  Join[Table[If[jj == ii + 1, 1, 0], {ii, 1, dd - 1}, {jj, 1, dd}], {-Most[cl]}]];
compoundMat[mat_, q_] := Module[{subs = Subsets[Range[Length[mat]], {q}]},
  Table[Det[mat[[s, t]]], {s, subs}, {t, subs}]];
palQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];

Do[Module[{p = Numerator[r], q = Denominator[r], nn, pp, cl, facs, yv, cNum, resid, mine,
   mp, dC, constC},
  nn = p + q - 1;
  pp = CharacteristicPolynomial[compoundMat[companionMat[zetaPoly[p, q], z], q], x];
  pp = Expand[pp/Coefficient[pp, x, Exponent[pp, x]]];
  cl = CoefficientList[pp, x];
  facs = Select[FactorList[pp], Exponent[#[[1]], x] > 0 &];
  yv = y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> 600];
  cNum = Re[Times @@ (1 - Select[yv, Abs[#] < 1 &])];
  (* relative residual: compare each factor's value at C against its coefficient scale *)
  resid = Table[
    Abs[N[fc[[1]] /. x -> cNum, 400]]/Max[Abs[CoefficientList[fc[[1]], x]]],
    {fc, facs}];
  mine = facs[[First[Ordering[resid, 1]]]];
  mp = mine[[1]]; dC = Exponent[mp, x]; constC = Abs[Coefficient[mp, x, 0]];
  Print["  ", r, "  integer coeffs: ", AllTrue[cl, IntegerQ],
    "  deg P = ", Exponent[pp, x], "  factor degrees ", Exponent[#[[1]], x] & /@ facs];
  Print["     relative residuals ", ScientificForm[N[resid, 3]]];
  Print["     deg(C) = ", dC, "  |N(C)| = ", constC, "  unit: ", constC == 1,
    "  palindromic: ", palQ[mp],
    "  predicted (p-q)^(dq/n) = ", (p - q)^(dC q/nn),
    "  match: ", constC == (p - q)^(dC q/nn)]],
 {r, {10/3, 11/3}}];
