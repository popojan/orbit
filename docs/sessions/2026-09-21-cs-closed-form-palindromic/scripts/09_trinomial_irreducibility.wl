(* 09_trinomial_irreducibility.wl
   PART A found N reducible at exactly one slope (5/2) in 244.  Two follow-ups:

   D1 (pre-registered): over ALL coprime p > q >= 1 with p + q <= 100, the kernel trinomial
       quotient N(y) = (y^(p+q) - 2 y^q + 1)/(y - 1) is irreducible over Q except at (p,q) = (5,2).
       FALSIFIED BY: any other reducible N.
   D2: exhibit the 5/2 factorisation explicitly and locate the small roots in it.
   D3: check that the conjugate values Prod_{i in S}(1 - y_i) are pairwise DISTINCT, which is
       what turns "Galois transitive on q-subsets" into "P irreducible". *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];

Print["=== D1: irreducibility census, p + q <= 100 ==="];
pairs = Select[
   Flatten[Table[If[GCD[p, q] == 1 && p > q, {p, q}, Nothing], {q, 1, 99}, {p, 2, 99}], 1],
   Total[#] <= 100 &];
Print["slopes to test: ", Length[pairs]];

red = {};
Do[Module[{p = pr[[1]], q = pr[[2]], facs},
   facs = Select[FactorList[kerPoly[p, q]], Exponent[#[[1]], y] > 0 &];
   If[Length[facs] > 1 || facs[[1, 2]] > 1,
    AppendTo[red, {p, q, Exponent[#[[1]], y] & /@ facs, #[[2]] & /@ facs}]]],
 {pr, pairs}];

Print["reducible: ", Length[red], " of ", Length[pairs]];
Do[Print["   p/q = ", rr[[1]], "/", rr[[2]], "   factor degrees ", rr[[3]],
   "   multiplicities ", rr[[4]]], {rr, red}];
Print[If[red === {{5, 2, {3, 3}, {1, 1}}},
  "D1 CONFIRMED: 5/2 is the unique reducible slope in this range.",
  "D1 result differs from the prediction -- see the list above."]];

Print[""];
Print["=== D2: the 5/2 factorisation ==="];
Module[{poly = kerPoly[5, 2], facs, rts},
 Print["  N(y) = ", poly];
 Print["  y^7 - 2 y^2 + 1 = ", Factor[y^7 - 2 y^2 + 1]];
 facs = Select[FactorList[poly], Exponent[#[[1]], y] > 0 &];
 Do[rts = y /. NSolve[fc[[1]] == 0, y, WorkingPrecision -> 40];
  Print["  factor ", fc[[1]], "   value at 1 = ", fc[[1]] /. y -> 1,
    "   roots |y|: ", N[Sort[Abs[rts]], 8],
    "   #small = ", Count[rts, _?(Abs[#] < 1 &)]],
  {fc, facs}]];

Print[""];
Print["=== D3: are the conjugate values Prod_{i in S}(1 - y_i) pairwise distinct? ==="];
Do[Module[{p = Numerator[r], q = Denominator[r], yv, subs, vals, mindist},
   yv = y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> 120];
   subs = Subsets[Range[Length[yv]], {q}];
   vals = (Times @@ (1 - yv[[#]])) & /@ subs;
   mindist = Min[Abs[Subtract @@@ Subsets[vals, {2}]]];
   Print["  ", r, "\t#conj = ", Length[vals], "\tmin |C_S - C_T| = ", N[mindist, 4],
     "\tdistinct: ", mindist > 10^-50]],
 {r, {2, 3, 3/2, 5/2, 4/3, 5/3, 7/2, 5/4, 7/3, 6/5}}];
