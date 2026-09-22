(* 12_irrational_euler_product.wl
   Tests PRE-REGISTERED hypotheses G1-G4 of README section 15.

   G1: Phi_{p/q}(2^-(p+q))/2 == |Prod_{i in S0} y_i| = |N_-(0)|.
   G2: 2 C(alpha) = Prod over rationals r > alpha of (2 |N_-^(r)(0)|)^-1, for irrational alpha.
   G3: along convergents, Prod |y_i| -> 1/2 and mean(1 - |y_i|) ~ (log 2)/q.
   G4: no convergent infinite product over kernel roots; C is a subleading Szego constant. *)

PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
smallRoots[p_, q_, prec_] := Select[
   y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> prec], Abs[#] < 1 &];

Print["=== G1: Bizley factor vs product of small kernel roots ==="];
Print["alpha\tPhi/2 (paclet)\t\t|Prod y_i| (kernel)\t\tdiff"];
Do[Module[{p = Numerator[r], q = Denominator[r], phi, prod},
   phi = BizleyGeneratingFunction[r, 2^(-(p + q))]/2;
   prod = Abs[Times @@ smallRoots[p, q, 60]];
   Print[r, "\t", N[phi, 22], "\t", N[prod, 22], "\t", N[Abs[phi - prod], 3]]],
 {r, {2, 3, 3/2, 5/2, 4/3, 5/3, 7/3, 5/4, 7/4, 7/5, 8/5}}];

Print[""];
Print["=== G2: Euler product over rationals r > alpha, in kernel-root form ==="];
(* factor at r = p/q is 1/(2 |Prod small y_i|); log-factor decays like 2^-(p+q) *)
eulerLog[alpha_, bound_, prec_] := Module[{tot = 0, pairs},
  pairs = Select[
    Flatten[Table[If[GCD[p, q] == 1 && p/q > alpha, {p, q}, Nothing],
      {q, 1, bound}, {p, 1, bound}], 1],
    Total[#] <= bound &];
  Do[tot += -Log[2 Abs[Times @@ smallRoots[pr[[1]], pr[[2]], prec]]], {pr, pairs}];
  {tot, Length[pairs]}];

Do[Module[{alpha = a[[1]], name = a[[2]], known = a[[3]], res, lg, cEst, bound = 44},
   res = eulerLog[alpha, bound, 50];
   lg = res[[1]];
   cEst = Exp[lg]/2;
   Print["  alpha = ", name, "   factors used = ", res[[2]], " (p+q <= ", bound, ")"];
   Print["    Euler product -> C = ", N[cEst, 16]];
   Print["    known C       = ", N[known, 16]];
   Print["    difference    = ", ScientificForm[N[Abs[cEst - known], 3]],
     "   truncation bound ~ ", ScientificForm[N[bound 2^-bound, 3]]]],
 {a, {{GoldenRatio, "phi", 0.268433656297`20},
      {Sqrt[2], "sqrt2", 0.210868174592`20},
      {Sqrt[3], "sqrt3", 0.2890061023`16},
      {Pi, "pi", 0.4563566879`16}}}];

Print[""];
Print["=== G3: small roots along convergents of phi ==="];
Print["p/q\tq\tProd|y_i|\tsum(1-|y_i|)\tmean(1-|y_i|)\tq*mean/log2\tmax(1-|y_i|)"];
Do[Module[{p = Numerator[r], q = Denominator[r], rts, mods, prod, s1},
   rts = smallRoots[p, q, 60];
   mods = Abs /@ rts;
   prod = Times @@ mods;
   s1 = Total[1 - mods];
   Print[r, "\t", q, "\t", N[prod, 10], "\t", N[s1, 10], "\t", N[s1/q, 8], "\t",
     N[s1/Log[2], 8], "\t", N[Max[1 - mods], 8]]],
 {r, {3/2, 5/3, 8/5, 13/8, 21/13, 34/21, 55/34, 89/55}}];

Print[""];
Print["=== G4: does sum log|1 - y_i| converge termwise, or is C subleading? ==="];
Print["p/q\tq\tsum log|1-y_i|\tlog C(p/q)\tmean |log(1-y_i)|\tspread of arg(y_i)"];
Do[Module[{p = Numerator[r], q = Denominator[r], rts, terms, args, gaps},
   rts = smallRoots[p, q, 60];
   terms = Log[Abs[1 - #]] & /@ rts;
   args = Sort[Mod[Arg /@ rts, 2 Pi]];
   gaps = If[Length[args] > 1, Differences[args], {}];
   Print[r, "\t", q, "\t", N[Total[terms], 12], "\t",
     N[Log[Times @@ (1 - rts)], 12], "\t", N[Mean[Abs[terms]], 8], "\t",
     If[gaps === {}, "-", ToString[N[{Min[gaps], Max[gaps]}, 4]]]]],
 {r, {3/2, 5/3, 8/5, 13/8, 21/13, 34/21, 55/34, 89/55}}];
