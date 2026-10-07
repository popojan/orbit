(* 05: H10 — floating-point behaviour of the single-function form versus the pair form; call count of the naive recursion. *)
u = $MachineEpsilon;
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
(* pair form, machine arithmetic *)
pairRun[x_, s_] := Module[{t = x/2^s, sc}, sc = N[{Sin[t], Cos[t]}]; Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {s}]; sc];
(* single-function form: carry (g(x), g(-x)) with g = sigma, machine arithmetic; seed exact to rounding *)
singleRun[x_, s_] := Module[{t = x/2^s, gp, gm, r2 = N[Sqrt[2]]},
  {gp, gm} = N[{Sin[t + Pi/4], Sin[-t + Pi/4]}];
  Do[{gp, gm} = {r2 (gm (gp - gm) + 0.5), r2 (gp (gm - gp) + 0.5)}, {s}]; {gp, gm}];
ref[x_] := N[Sin[SetPrecision[x, 40] + Pi/4], 40];
SeedRandom[7]; xs = RandomReal[{1/2, 3}, 60];
Print["H10 median error/u over 60 random x in [1/2,3], s = 5..40 step 5"];
Print["H10 pair form   (sigma_m from (s+c)/sqrt2): ", Table[N[Median[Table[Abs[Total[pairRun[x, s]]/Sqrt[2] - ref[x]], {x, xs}]]/u, 3], {s, 5, 40, 5}]];
Print["H10 single form (g(x) directly):          ", Table[N[Median[Table[Abs[singleRun[x, s][[1]] - ref[x]], {x, xs}]]/u, 3], {s, 5, 40, 5}]];
Print["H10 single form growth per 5 levels (prediction 32): ", N[Ratios[Table[Median[Table[Abs[singleRun[x, s][[1]] - ref[x]], {x, xs}]], {s, 10, 40, 5}]], 3]];
(* where the error enters: relative error of the recovered sine (g(x)-g(-x))/sqrt2 at the seed level *)
Print["H10 relative error of (g(t)-g(-t))/sqrt2 vs sin t at t = 2^-20 (single form) and of the stored sin t (pair form): ",
  Module[{t = 2.^-20, gp, gm}, {gp, gm} = N[{Sin[t + Pi/4], Sin[-t + Pi/4]}]; {Abs[(gp - gm)/Sqrt[2] - Sin[SetPrecision[t, 30]]]/Sin[t]/u, Abs[N[Sin[t]] - Sin[SetPrecision[t, 30]]]/Sin[t]/u}]];
(* call count of the naive recursion as submitted *)
calls = 0;
g[x_, 1] := (calls++; x + Sqrt[2]/2);
g[x_, k_] := Sqrt[2] (g[-x/2, k - 1] (-g[-x/2, k - 1] + g[x/2, k - 1]) + 1/2);
Print["H10 seed evaluations of the naive recursion for m=1..7: ", Table[calls = 0; g[0.3, m]; calls, {m, 1, 7}], "  3^(m-1): ", Table[3^(m - 1), {m, 1, 7}]];
