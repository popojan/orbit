(* 13_euler_convergence.wl
   Repairs the G2 test of script 12 and sharpens G4.

   Script 12 truncated the Euler product at p + q <= 44 and assumed the tail was ~ 2^-(p+q).
   WRONG: the factor at r = p/q is Phi_r(2^-(p+q)) whose leading term is
   Binomial[p+q, p]/(p+q) * 2^-(p+q), and for p/q -> alpha the binomial is 2^((p+q) H(beta))
   with beta = alpha/(1+alpha), so the factor decays like 2^(-(p+q)(1 - H(beta))) -- the Cramer
   rate, which is SLOW for alpha near 1.  Hence the observed error ordering
   pi (8e-6) < sqrt3 < phi < sqrt2, exactly by closeness of alpha to 1.

   G1 established (20 digits, 11 slopes) that the kernel-root factor 2|Prod y_i| IS
   Phi_r(2^-(p+q)).  So the Euler product may be summed with whichever form is cheaper;
   BizleyGeneratingFunction is used here to reach large truncation bounds.

   G2' (pre-registered): partial products over {r in Q : r > alpha, p + q <= B} converge to
   2 C(alpha) as B grows, at the Cramer rate.  FALSIFIED IF the error plateaus. *)

PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
smallRoots[p_, q_, prec_] := Select[
   y /. NSolve[kerPoly[p, q] == 0, y, WorkingPrecision -> prec], Abs[#] < 1 &];

Print["=== G2': Euler product convergence, Bizley factors, increasing bound ==="];
bMax = 150;
Do[Module[{alpha = a[[1]], name = a[[2]], known = a[[3]], pairs, lam, acc, bs, err},
   pairs = Select[
     Flatten[Table[If[GCD[p, q] == 1 && p/q > alpha, {p, q}, Nothing],
       {q, 1, bMax}, {p, 1, bMax}], 1],
     Total[#] <= bMax &];
   lam = Association[];
   Do[With[{s = Total[pr]},
     lam[s] = Lookup[lam, s, 0] +
        Log[BizleyGeneratingFunction[pr[[1]]/pr[[2]], 2^(-s)]]], {pr, pairs}];
   bs = {30, 50, 70, 90, 110, 130, 150};
   Print["  alpha = ", name, "   (", Length[pairs], " rationals with p+q <= ", bMax, ")"];
   Do[acc = Total[Table[Lookup[lam, s, 0], {s, 2, b}]];
    err = Abs[Exp[-acc]/2 - known];
    Print["     B = ", b, "\tC_est = ", N[Exp[-acc]/2, 14], "\terror = ",
      ScientificForm[N[err, 3]]], {b, bs}];
   Print["     known C = ", N[known, 14]]],
 {a, {{GoldenRatio, "phi", 0.2684336562974`20},
      {Sqrt[2], "sqrt2", 0.2108681745924`20},
      {Sqrt[3], "sqrt3", 0.2890061023`16},
      {Pi, "pi", 0.4563566879`16}}}];

Print[""];
Print["=== G4 sharpened: are the small-root arguments equidistributed? ==="];
Print["p/q\tq\tdiscrepancy of {arg/2Pi}\tmin gap * q\tmax gap * q\tsum log|1-y_i|"];
Do[Module[{p = Numerator[r], q = Denominator[r], rts, fr, gaps, disc},
   rts = smallRoots[p, q, 60];
   fr = Sort[N[Mod[Arg[#], 2 Pi]/(2 Pi) & /@ rts, 30]];
   gaps = Differences[Join[fr, {First[fr] + 1}]];
   (* Kolmogorov-Smirnov discrepancy against the uniform distribution on [0,1) *)
   disc = Max[Table[Max[Abs[fr[[i]] - (i - 1)/q], Abs[fr[[i]] - i/q]], {i, q}]];
   Print[r, "\t", q, "\t", N[disc, 6], "\t\t", N[Min[gaps] q, 6], "\t", N[Max[gaps] q, 6],
     "\t", N[Total[Log[Abs[1 - #]] & /@ rts], 12]]],
 {r, {3/2, 5/3, 8/5, 13/8, 21/13, 34/21, 55/34, 89/55, 144/89}}];

Print[""];
Print["=== G4: cancellation scale -- sum of |terms| vs |sum of terms| ==="];
Print["p/q\tq\tsum |log|1-y_i||\t|sum|\tratio"];
Do[Module[{p = Numerator[r], q = Denominator[r], rts, terms},
   rts = smallRoots[p, q, 60];
   terms = Log[Abs[1 - #]] & /@ rts;
   Print[r, "\t", q, "\t", N[Total[Abs[terms]], 10], "\t", N[Abs[Total[terms]], 10],
     "\t", N[Total[Abs[terms]]/Abs[Total[terms]], 6]]],
 {r, {3/2, 8/5, 21/13, 55/34, 144/89, 377/233}}];
