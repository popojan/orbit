(* 13: H15 tuned seeds (phase conditions solved order by order), H16 Richardson across levels. *)
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
trunc[e_, N_] := Normal[Series[e, {x, 0, N}]];
runSeries[seedPair_, m_, N_] := Module[{sc = seedPair /. t -> x/2^(m - 1)}, Do[sc = {trunc[2 sc[[1]] sc[[2]], N], trunc[1 - 2 sc[[1]]^2, N]}, {m - 1}]; sc];
errSeries[seedPair_, m_, N_] := trunc[Total[runSeries[seedPair, m, N]]/Sqrt[2] - diagSin[x], N];
seed3 = {t + b3 t^3, 1 + a2 t^2};
Print["=== H15 conditions, cubic family (a2, b3) ==="];
Do[Module[{e = errSeries[seed3, m, 5]}, Print["m=", m, "  x^3 coefficient * 4^m: ", Factor[Coefficient[e, x, 3] 4^m], "   x^5 coefficient * 16^m (with a2 = -2/3 - b3): ", Expand[Coefficient[e, x, 5] 16^m /. a2 -> -2/3 - b3]]], {m, 5, 8}];
e5lim = Limit[Coefficient[errSeries[seed3, m, 5], x, 5] 16^m /. a2 -> -2/3 - b3, m -> Infinity];
Print["limiting x^5 condition: ", e5lim, " = 0  ->  ", sol3 = Solve[e5lim == 0, b3]];
Print["=== H15 conditions, quintic family (a2, b3, a4, b5) ==="];
seed5 = {t + b3 t^3 + b5 t^5, 1 + a2 t^2 + a4 t^4};
coeffsLim[seed_, N_] := Module[{e = errSeries[seed, mm, N]}, Table[Limit[Coefficient[e, x, k] 4^(((k - 1)/2) mm), mm -> Infinity], {k, 3, N, 2}]];
Print["(each x^k coefficient scales as 4^(-(k-1)m/2) after the lower orders are killed; solving the limiting system)"];
cond5 = coeffsLim[seed5, 9];
Print["x^3: ", Factor[cond5[[1]]]];
sol5 = Solve[Thread[cond5 == 0], {a2, b3, a4, b5}, Reals];
Print["real solutions of the four conditions: ", N[sol5, 8]];

Print["=== numerical ratios on [-3,3], m = 5..10 (max error on 1201-point grid, 50 digits) ==="];
grid = Table[N[3 (2 k/1200 - 1), 50], {k, 0, 1200}];
runNum[seedPair_, x0_, m_] := Module[{sc = seedPair /. t -> x0/2^(m - 1)}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
maxErr[seedPair_, m_] := Max[Table[Abs[Total[runNum[seedPair, x0, m]]/Sqrt[2] - diagSin[x0]], {x0, grid}]];
seeds = {
  {"linear (submitted)", {t, 1}},
  {"Taylor quadratic (t, 1 - t^2/2)", {t, 1 - t^2/2}},
  {"tuned quadratic (t, 1 - 2t^2/3)", {t, 1 - 2 t^2/3}},
  {"Taylor cubic", {t - t^3/6, 1 - t^2/2}},
  {"tuned cubic", seed3 /. First[sol3] /. a2 -> -2/3 - b3 /. First[sol3]},
  {"Taylor quintic", {t - t^3/6 + t^5/120, 1 - t^2/2 + t^4/24}}};
If[Length[sol5] > 0, AppendTo[seeds, {"tuned quintic", seed5 /. First[sol5]}]];
Do[Module[{errs = Table[maxErr[sd[[2]], m], {m, 5, 10}]},
  Print[sd[[1]], ": seed = ", N[sd[[2]], 6], "   errors ", N[errs, 3], "   ratios ", N[Ratios[errs]^-1, 4]]], {sd, seeds}];

Print["=== caveat: few doublings from a large angle, x = 2, m = 2 and 3 (one and two doublings) ==="];
Do[Print[sd[[1]], ": |error| at x=2 for m=2,3,4: ", N[Table[Abs[Total[runNum[sd[[2]], N[2, 50], m]]/Sqrt[2] - diagSin[N[2, 50]]], {m, 2, 4}], 3]], {sd, seeds}];

Print["=== H16 Richardson across levels, linear seed ==="];
sig[x0_, m_] := Total[runNum[{t, 1}, x0, m]]/Sqrt[2];
r1[x0_, m_] := (4 sig[x0, m + 1] - sig[x0, m])/3;
r2[x0_, m_] := (16 r1[x0, m + 1] - r1[x0, m])/15;
errR1 = Table[Max[Table[Abs[r1[x0, m] - diagSin[x0]], {x0, grid}]], {m, 5, 10}];
errR2 = Table[Max[Table[Abs[r2[x0, m] - diagSin[x0]], {x0, grid}]], {m, 5, 10}];
Print["R1 errors ", N[errR1, 3], " ratios ", N[Ratios[errR1]^-1, 4]];
Print["R2 errors ", N[errR2, 3], " ratios ", N[Ratios[errR2]^-1, 4]];
Print["leading error of R1 (series, m=7): ", Normal[Series[(4 Total[runSeries[{t, 1}, 8, 7]] - Total[runSeries[{t, 1}, 7, 7]])/(3 Sqrt[2]) - diagSin[x], {x, 0, 7}]] // Simplify];
