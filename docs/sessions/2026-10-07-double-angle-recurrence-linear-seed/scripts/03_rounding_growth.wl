(* 03: H8, floating-point rounding growth of the three cosine double-angle steps (scalar, machine precision).
   Seed (sin t, cos t) correctly rounded at t = x/2^s, s doublings, compared with a 40-digit reference.
   Prediction: err/(u 2^s) bounded for 1-2s^2 and c^2-s^2, growing like 2^s for 2c^2-1. *)
steps = <|"1-2s^2 (submitted)" -> ({2 #1 #2, 1 - 2 #1^2} &), "c^2-s^2 (Euler)" -> ({2 #1 #2, #2^2 - #1^2} &), "2c^2-1 (Serbin-Blalock)" -> ({2 #1 #2, 2 #2^2 - 1} &)|>;
run[x_?MachineNumberQ, s_, step_] := Module[{sc = N[{Sin[x/2^s], Cos[x/2^s]}]}, Do[sc = step @@ sc, {s}]; sc];
err[x_, s_, step_] := Max[Abs[run[x, s, step] - N[{Sin[SetPrecision[x, 40]], Cos[SetPrecision[x, 40]]}, 40]]];
SeedRandom[7]; xs = RandomReal[{1/2, 3}, 60];
u = $MachineEpsilon;
Print["H8 columns s = 5, 10, 15, 20, 25, 30, 35, 40; entries = median over 60 random x in [1/2,3] of err/(u 2^s)"];
Do[Print["H8 ", name, ": ", Table[N[Median[Table[err[x, s, steps[name]], {x, xs}]]/(u 2^s), 3], {s, 5, 40, 5}]], {name, Keys[steps]}];
Print["H8 same, max over x:"];
Do[Print["H8 ", name, ": ", Table[N[Max[Table[err[x, s, steps[name]], {x, xs}]]/(u 2^s), 3], {s, 5, 40, 5}]], {name, Keys[steps]}];
Print["H8 2c^2-1 growth per 5 levels of the median column (prediction 2^5 = 32): ",
  N[Ratios[Table[Median[Table[err[x, s, steps["2c^2-1 (Serbin-Blalock)"]], {x, xs}]]/(u 2^s), {s, 10, 40, 5}]], 3]];
(* defect multipliers, exact *)
Print["H8 defect recursions, exact: ", Simplify[{(2 s c)^2 + (1 - 2 s^2)^2 - 1 - 4 s^2 (s^2 + c^2 - 1), (2 s c)^2 + (c^2 - s^2)^2 - 1 - (s^2 + c^2 - 1) (s^2 + c^2 + 1), (2 s c)^2 + (2 c^2 - 1)^2 - 1 - 4 c^2 (s^2 + c^2 - 1)}]];
(* decomposition of the final error into phase and radius for one x, s=30 *)
x0 = 1.7; s0 = 30;
Do[Module[{sc = run[x0, s0, steps[name]], ex = SetPrecision[x0, 40]},
  Print["H8 x=1.7 s=30 ", name, ": phase err/u = ", N[(ArcTan[sc[[2]], sc[[1]]] - ex)/u, 3], "  radius err/u = ", N[(Sqrt[sc . sc] - 1)/u, 3]]], {name, Keys[steps]}];
(* figure: median err/u vs s for the three steps *)
figDir = DirectoryName[$InputFileName] <> "../figures/";
cols = {RGBColor["#0072B2"], RGBColor["#D55E00"], RGBColor["#009E73"]};
data = Table[Table[{s, Median[Table[err[x, s, steps[name]], {x, xs}]]/u}, {s, 2, 40, 2}], {name, Keys[steps]}];
fig = ListLogPlot[data, Joined -> True, PlotMarkers -> {Automatic, 8},
  PlotStyle -> Table[{c, Thickness[0.004]}, {c, cols}],
  PlotLegends -> Placed[LineLegend[{"c \[LeftArrow] 1-2s\.b2 (submitted; preferred in AHR 2015)", "c \[LeftArrow] c\.b2-s\.b2 (Euler, z\[Rule]z\.b2)", "c \[LeftArrow] 2c\.b2-1 (Serbin-Blalock 1980)"}], Below],
  Frame -> True, FrameLabel -> {"doublings s", "median rounding error / u"}, PlotLabel -> "Double precision, seed exact to rounding, 60 random x in [1/2, 3]",
  GridLines -> {None, {1, 10^4, 10^8, 10^12, 10^16}}, ImageSize -> 560];
Export[figDir <> "rounding-growth.png", fig, ImageResolution -> 150];
Print["figure written: rounding-growth.png"];
