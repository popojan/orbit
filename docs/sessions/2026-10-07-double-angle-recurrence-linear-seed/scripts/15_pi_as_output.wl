(* 15: H17 — pi as an output of the recurrence: zero of C_m near pi/2, doubled; Archimedes from the octant point for comparison. *)
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
Cm[x_, m_] := sinCosDoubling[x, m][[2]];
Print["no irrational input: coefficients of S_m, C_m dyadic for m<=7 (checked in run 01); seed (t, 1)."];
Print["=== zero of C_m nearest pi/2, doubled ==="];
Do[Module[{xs},
  xs = x /. FindRoot[Cm[x, m] == 0, {x, N[Pi/2, 60]}, WorkingPrecision -> 55, AccuracyGoal -> 45];
  Print["m=", m, "  2 x* = ", N[2 xs, 25], "   2x* - pi = ", N[2 xs - Pi, 4], "   predicted -(2/3) pi^3 4^-m = ", N[-(2/3) Pi^3 4^-m, 4], "   ratio ", N[(2 xs - Pi)/(-(2/3) Pi^3 4^-m), 6]]], {m, 6, 30, 4}];
Print["digits of pi correct at m=10, 20, 30: ", Table[Module[{xs = x /. FindRoot[Cm[x, m] == 0, {x, N[Pi/2, 60]}, WorkingPrecision -> 55, AccuracyGoal -> 45]}, Floor[-Log10[Abs[2 xs - Pi]]]], {m, {10, 20, 30}}]];
Print["=== Archimedes / Viete from the octant point (1/sqrt2, 1/sqrt2): half-angle recurrence, perimeter 2^(n) sin(pi/2^n) ==="];
Module[{s = 1/Sqrt[2], c = 1/Sqrt[2], n = 2},
  Do[{s, c} = {Sqrt[(1 - c)/2], Sqrt[(1 + c)/2]}; n++;
    If[MemberQ[{6, 10, 14, 18}, n], Print["n=", n, "  2^n s = ", N[2^n s, 20], "   error pi - 2^n s = ", N[Pi - 2^n s, 4], "   predicted pi^3/(6 4^n) = ", N[Pi^3/(6 4^n), 4]]], {16}]];
Print["the two recurrences are inverse on the circle: doubling (s,c) -> (2sc, 1-2s^2) undoes the half-angle step: ", Simplify[{2 Sqrt[(1 - c)/2] Sqrt[(1 + c)/2], 1 - 2 (1 - c)/2}, 0 < c < 1]];
