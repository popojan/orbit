(* 13: H15 tuned seeds (phase conditions solved order by order), H16 Richardson across levels. *)
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
trunc[e_, N_] := Normal[Series[e, {x, 0, N}]];
runSeries[seedPair_, m_, N_] := Module[{sc = seedPair /. t -> x/2^(m - 1)}, Do[sc = {trunc[2 sc[[1]] sc[[2]], N], trunc[1 - 2 sc[[1]]^2, N]}, {m - 1}]; sc];
errSeries[seedPair_, m_, N_] := trunc[Total[runSeries[seedPair, m, N]]/Sqrt[2] - diagSin[x], N];
seed3 = {t + b3 t^3, 1 + a2 t^2};
Print["=== H15 conditions, cubic family (a2, b3) ==="];
Do[Module[{e = errSeries[seed3, m, 5]}, Print["m=", m, "  x^3 coefficient * 4^m: ", Factor[Coefficient[e, x, 3] 4^m], "   x^5 coefficient * 16^m (with a2 = -2/3 - b3): ", Expand[Coefficient[e, x, 5] 16^m /. a2 -> -2/3 - b3]]], {m, 5, 8}];
(* the scaled coefficients are m-independent once the lower orders are killed; solve sequentially at fixed m, check at m+1 *)
c5[m_] := Expand[Coefficient[errSeries[seed3, m, 5], x, 5] 16^m /. a2 -> -2/3 - b3];
Print["x^5 condition m-independent: ", Simplify[c5[6] - c5[7]] === 0, "   roots b3: ", sol3 = Solve[c5[6] == 0, b3, Reals] // N];
sol3 = Solve[c5[6] == 0, b3, Reals]; sol3 = N[sol3, 60];
tunedCubic = seed3 /. a2 -> -2/3 - b3 /. First[SortBy[sol3, Abs[(b3 /. #) + 1/6] &]];   (* root closest to Taylor's -1/6 *)
Print["exact roots: ", Solve[c5[6] == 0, b3]];
Print["tuned cubic seed: ", N[tunedCubic, 8], "   (Taylor: t - t^3/6, 1 - t^2/2)"];
Print["=== H15 conditions, quintic family (a2, b3, a4, b5), solved sequentially at m=6, checked at m=7 ==="];
seed5 = {t + b3 t^3 + b5 t^5, 1 + a2 t^2 + a4 t^4};
e6 = errSeries[seed5, 6, 9]; e7 = errSeries[seed5, 7, 9];
r3 = a2 -> -2/3 - b3;
k5 = Expand[Coefficient[e6, x, 5] 16^6 /. r3]; Print["x^5 (scaled): ", k5, "   m-independent: ", Simplify[k5 - Expand[Coefficient[e7, x, 5] 16^7 /. r3]] === 0];
k7 = Expand[Coefficient[e6, x, 7] 64^6 /. r3]; k9 = Expand[Coefficient[e6, x, 9] 256^6 /. r3];
Print["x^7 (scaled) depends on: ", Variables[k7], "   x^9 on: ", Variables[k9]];
sol5 = NSolve[{k5 == 0, k7 == 0, k9 == 0}, {b3, a4, b5}, Reals, WorkingPrecision -> 60];
Print["real solutions (b3, a4, b5): ", N[sol5, 8]];
Print["m-independence of x^7, x^9 at a solution: ", If[Length[sol5] > 0, N[{(k7 - Expand[Coefficient[e7, x, 7] 64^7 /. r3]), (k9 - Expand[Coefficient[e7, x, 9] 256^7 /. r3])} /. First[sol5], 3], "-"]];
tunedQuintic = If[Length[sol5] > 0, seed5 /. r3 /. First[SortBy[sol5, Abs[(b3 /. #) + 1/6] &]], None];
Print["tuned quintic seed: ", N[tunedQuintic, 8], "   (Taylor: t - t^3/6 + t^5/120, 1 - t^2/2 + t^4/24)"];
Print["=== preimages under one doubling D(s,c) = (2sc, 1-2s^2), argument T = 2t ==="];
Print["D(linear seed) = Taylor quadratic at T: ", Expand[{2 t, 1 - 2 t^2} /. t -> T/2] === {T, 1 - T^2/2}];
Print["D(tuned quadratic) = Taylor cubic at T: ", Expand[{2 t (1 - 2 t^2/3), 1 - 2 t^2} /. t -> T/2] === {T - T^3/6, 1 - T^2/2}];
Print["D(Taylor cubic) vs Taylor quintic at T: ", Expand[{2 (t - t^3/6) (1 - t^2/2), 1 - 2 (t - t^3/6)^2} /. t -> T/2], "  vs  ", {T - T^3/6 + T^5/120, 1 - T^2/2 + T^4/24}, "  (not equal: the image of Taylor is not Taylor)"];
Print["D(tuned cubic): phase error series: ", Series[ArcTan[#[[1]]/#[[2]]] - T, {T, 0, 7}] &[tunedCubic /. t -> T/2 /. {s_, c_} :> {2 s c, 1 - 2 s^2}] // Normal // N[#, 6] &, "   D(Taylor cubic): ", Series[ArcTan[#[[1]]/#[[2]]] - T, {T, 0, 7}] &[{2 (t - t^3/6) (1 - t^2/2), 1 - 2 (t - t^3/6)^2} /. t -> T/2] // Normal];

Print["=== numerical ratios on [-3,3], m = 5..10 (max error on 1201-point grid, 50 digits) ==="];
grid = Table[N[3 (2 k/1200 - 1), 50], {k, 0, 1200}];
runNum[seedPair_, x0_, m_] := Module[{sc = seedPair /. t -> x0/2^(m - 1)}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
maxErr[seedPair_, m_] := Max[Table[Abs[Total[runNum[seedPair, x0, m]]/Sqrt[2] - diagSin[x0]], {x0, grid}]];
seeds = {
  {"linear (submitted)", {t, 1}},
  {"Taylor quadratic (t, 1 - t^2/2)", {t, 1 - t^2/2}},
  {"tuned quadratic (t, 1 - 2t^2/3)", {t, 1 - 2 t^2/3}},
  {"Taylor cubic", {t - t^3/6, 1 - t^2/2}},
  {"tuned cubic", tunedCubic},
  {"Taylor quintic", {t - t^3/6 + t^5/120, 1 - t^2/2 + t^4/24}}};
If[tunedQuintic =!= None, AppendTo[seeds, {"tuned quintic", tunedQuintic}]];
Do[Module[{errs = Table[maxErr[sd[[2]], m], {m, 5, 10}]},
  Print[sd[[1]], ":   errors ", N[errs, 3], "   ratios ", N[Ratios[errs]^-1, 4]]], {sd, seeds}];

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
