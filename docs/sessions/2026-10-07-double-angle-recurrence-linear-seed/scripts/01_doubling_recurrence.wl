(* Double-angle recurrence for sigma(x) = sin(x + pi/4) from the linear seed (1+x)/sqrt2.
   A identity + equivalence with the submitted form; B pair / complex form; C polynomial structure;
   D error law (Series); E sup errors vs Taylor and Chebyshev of the same degree;
   F Euler variant (z -> z^2) and cubic seed; G figures. *)

diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];

(* submitted code, verbatim up to the name; argument pre-scaled by 1/Sqrt[2] *)
submitted[x_, 1] := x + Sqrt[2]/2;
submitted[x_, k_] := Sqrt[2] (submitted[-x/2, k - 1] (-submitted[-x/2, k - 1] + submitted[x/2, k - 1]) + 1/2);

(* the same recurrence in the unscaled variable: diagSinDoubling[x, m] == submitted[x/Sqrt[2], m] *)
diagSinDoubling[x_, 1] := (1 + x)/Sqrt[2];
diagSinDoubling[x_, k_Integer] := Sqrt[2] (diagSinDoubling[-x/2, k - 1] (diagSinDoubling[x/2, k - 1] - diagSinDoubling[-x/2, k - 1]) + 1/2);

(* pair form: s ~ sin, c ~ cos; seed (t, 1) at t = x/2^(m-1); step (2sc, 1 - 2s^2), m-1 times *)
linearSeed = {#, 1} &;
cubicSeed = {# - #^3/6, 1 - #^2/2} &;
normStep = {2 #1 #2, 1 - 2 #1^2} &;      (* cos 2t = 1 - 2 sin^2 t *)
eulerStep = {2 #1 #2, #2^2 - #1^2} &;    (* cos 2t = cos^2 t - sin^2 t, i.e. z -> z^2 *)
sinCosDoubling[x_, m_, seed_: linearSeed, step_: normStep] := Module[{sc = seed[x/2^(m - 1)]}, Do[sc = step @@ sc, {m - 1}]; sc];
approx[x_, m_, seed_: linearSeed, step_: normStep] := Total[sinCosDoubling[x, m, seed, step]]/Sqrt[2];

Print["=== A. identity and equivalence ==="];
Print["A1 sigma(x) - sqrt2 (sigma(-x/2)(sigma(x/2) - sigma(-x/2)) + 1/2) = ",
  FullSimplify[diagSin[x] - Sqrt[2] (diagSin[-x/2] (diagSin[x/2] - diagSin[-x/2]) + 1/2)]];
Print["A2 submitted[x/sqrt2, m] == diagSinDoubling[x, m], m=1..5: ",
  Table[Simplify[submitted[x/Sqrt[2], m] - diagSinDoubling[x, m]] === 0, {m, 1, 5}]];

Print["=== B. pair and complex form ==="];
Print["B1 sqrt2 diagSinDoubling == S_m + C_m (pair form), m=1..6: ",
  Table[Expand[Sqrt[2] diagSinDoubling[x, m] - Total[sinCosDoubling[x, m]]] === 0, {m, 1, 6}]];
Print["B2 complex step: 1 + 2 i Im(z) z == z^2 - (|z|^2 - 1) for z = a + i b: ",
  ComplexExpand[1 + 2 I Im[a + I b] (a + I b) - ((a + I b)^2 - (Abs[a + I b]^2 - 1))] // Simplify];
Print["B3 Im(e^{i pi/4} z_{m-1}) == diagSinDoubling, z_0 = 1 + i x/2^(m-1), m=1..5: ",
  Table[Module[{z = 1 + I x/2^(m - 1)},
    Do[z = ComplexExpand[1 + 2 I Im[z] z], {m - 1}];
    Expand[ComplexExpand[Im[Exp[I Pi/4] z]] - diagSinDoubling[x, m]] === 0], {m, 1, 5}]];

Print["=== C. polynomial structure ==="];
Do[Module[{sc = sinCosDoubling[x, m], S, C, dens},
  S = Expand[sc[[1]]]; C = Expand[sc[[2]]];
  dens = Denominator /@ Join[CoefficientList[S, x], CoefficientList[C, x]];
  Print["C m=", m, "  deg(S,C)=", {Exponent[S, x], Exponent[C, x]},
    "  S odd, C even: ", {Expand[S + (S /. x -> -x)] === 0, Expand[C - (C /. x -> -x)] === 0},
    "  dyadic denominators: ", AllTrue[dens, IntegerQ[Log2[#]] &], "  max denominator 2^", Log2[Max[dens]]]], {m, 1, 7}];
Print["C S_4 = ", Expand[sinCosDoubling[x, 4][[1]]]];
Print["C C_4 = ", Expand[sinCosDoubling[x, 4][[2]]]];
Print["C sqrt2 * diagSinDoubling[x, 3] = ", Expand[Sqrt[2] diagSinDoubling[x, 3]]];
Print["C submitted variable y, m=3: ", Expand[submitted[y, 3]]];
Print["C cubic coefficient of S_m vs -(1 - 4^(2-m))/6, m=2..7: ",
  Table[{Coefficient[Expand[sinCosDoubling[x, m][[1]]], x, 3], -(1 - 4^(2 - m))/6}, {m, 2, 7}]];
Print["C quartic coefficient of C_m vs 1/24 - 4^(2-m)/6, m=3..7: ",
  Table[{Coefficient[Expand[sinCosDoubling[x, m][[2]]], x, 4], 1/24 - 4^(2 - m)/6}, {m, 3, 7}]];

Print["=== D. error law ==="];
Do[Print["D m=", m, "  series of sigma_m - sigma: ", Normal[Series[approx[x, m] - diagSin[x], {x, 0, 5}]] // Simplify,
  "   predicted 4^(2-m)(x^3 - x^4)/(6 sqrt2): ", 4^(2 - m) (x^3 - x^4)/(6 Sqrt[2])], {m, 2, 7}];
Print["D x^5 coefficient of sigma_m - sigma times 4^(m-2), m=3..8 (should tend to a constant if the law is 4^-m at every order): ",
  Table[N[Coefficient[Normal[Series[approx[x, m] - diagSin[x], {x, 0, 5}]], x, 5] 4^(m - 2), 6], {m, 3, 8}]];

Print["=== E. sup errors ==="];
grid[a_, n_] := Table[N[a (2 k/n - 1), 60], {k, 0, n}];
maxErr[f_, pts_] := Module[{vals = Abs[f /@ pts]}, {Max[vals], pts[[First@Ordering[vals, -1]]]}];
g3 = grid[3, 3000]; gPi = grid[Pi, 3000];
cheb[d_, a_] := Module[{nodes = Table[N[a Cos[(2 k + 1) Pi/(2 (d + 1))], 80], {k, 0, d}]},
  InterpolatingPolynomial[Transpose[{nodes, diagSin /@ nodes}], x]];
Print["E header: m, degree, recurrence max|err| on [-3,3] (at x), on [-pi,pi], Taylor_d max|err| [-3,3], Chebyshev_d max|err| [-3,3]"];
recErr3 = Table[maxErr[approx[#, m] - diagSin[#] &, g3], {m, 1, 10}];
recErrPi = Table[maxErr[approx[#, m] - diagSin[#] &, gPi], {m, 1, 10}];
Do[Module[{d = 2^(m - 1), tay, ch},
  tay = If[m <= 6, Module[{p = Normal[Series[diagSin[x], {x, 0, d}]]}, maxErr[Function[t, (p /. x -> t) - diagSin[t]], g3][[1]]], "-"];
  ch = If[m <= 6, Module[{p = cheb[d, 3]}, maxErr[Function[t, (p /. x -> t) - diagSin[t]], g3][[1]]], "-"];
  Print["E m=", m, " d=", d, "  rec[-3,3]=", N[recErr3[[m, 1]], 4], " at x=", N[recErr3[[m, 2]], 3],
    "  rec[-pi,pi]=", N[recErrPi[[m, 1]], 4], "  Taylor=", If[NumberQ[tay], N[tay, 3], tay], "  Chebyshev=", If[NumberQ[ch], N[ch, 3], ch]]], {m, 1, 10}];
Print["E ratios err_m/err_{m+1} on [-3,3], m=1..9: ", N[Ratios[recErr3[[All, 1]]]^-1, 4]];
Print["E m=4 error at x=3 and x=-3: ", N[{approx[3, 4] - diagSin[3], approx[-3, 4] - diagSin[-3]}, 5]];
Print["E m=4 error at x=1 and x=-1 vs small-x law 4^-2 (x^3-x^4)/(6 sqrt2): ",
  N[{approx[1, 4] - diagSin[1], approx[-1, 4] - diagSin[-1], (1 - 1)/(96 Sqrt[2]), (-1 - 1)/(96 Sqrt[2])}, 5]];
Print["E bits of accuracy on [-3,3]: ", N[-Log2[recErr3[[All, 1]]], 3]];

Print["=== F. variants ==="];
eulErr3 = Table[maxErr[approx[#, m, linearSeed, eulerStep] - diagSin[#] &, g3][[1]], {m, 1, 10}];
cubErr3 = Table[maxErr[approx[#, m, cubicSeed, normStep] - diagSin[#] &, g3][[1]], {m, 1, 10}];
cubEulErr3 = Table[maxErr[approx[#, m, cubicSeed, eulerStep] - diagSin[#] &, g3][[1]], {m, 1, 10}];
Print["F max|err| on [-3,3], m=1..10"];
Print["F   Euler step, linear seed (z -> z^2):     ", N[eulErr3, 3]];
Print["F   normalised step, linear seed (submitted):", N[recErr3[[All, 1]], 3]];
Print["F   normalised step, cubic seed:            ", N[cubErr3, 3]];
Print["F   Euler step, cubic seed:                 ", N[cubEulErr3, 3]];
Print["F ratios err_m/err_{m+1}, m=4..9"];
Print["F   Euler/linear:  ", N[Ratios[eulErr3]^-1, 3][[4 ;;]]];
Print["F   norm/linear:   ", N[Ratios[recErr3[[All, 1]]]^-1, 3][[4 ;;]]];
Print["F   norm/cubic:    ", N[Ratios[cubErr3]^-1, 3][[4 ;;]]];
Print["F   Euler/cubic:   ", N[Ratios[cubEulErr3]^-1, 3][[4 ;;]]];
Print["F Euler step leading error, m=3..6 (series): ", Table[Normal[Series[approx[x, m, linearSeed, eulerStep] - diagSin[x], {x, 0, 3}]] // Simplify, {m, 3, 6}]];
Print["F cubic seed leading error, m=3..6 (series): ", Table[Normal[Series[approx[x, m, cubicSeed, normStep] - diagSin[x], {x, 0, 5}]] // Simplify, {m, 3, 6}]];

Print["=== G. figures ==="];
figDir = DirectoryName[$InputFileName] <> "../figures/";
cols = {RGBColor["#0072B2"], RGBColor["#E69F00"], RGBColor["#009E73"], RGBColor["#D55E00"], RGBColor["#CC79A7"], RGBColor["#56B4E9"]};
fig1 = Plot[Evaluate[Prepend[Table[approx[x, m], {m, 1, 4}], diagSin[x]]], {x, -Pi, Pi},
  PlotStyle -> Prepend[Table[{cols[[m]], Thickness[0.004]}, {m, 1, 4}], {Black, Dashed, Thickness[0.004]}],
  PlotRange -> {-1.6, 1.6}, PlotLegends -> Placed[LineLegend[{"sin(x+\[Pi]/4)", "m=1 (seed)", "m=2", "m=3", "m=4 (submitted plot)"}], Below],
  Frame -> True, FrameLabel -> {"x", None}, PlotLabel -> "Double-angle recurrence from the linear seed", ImageSize -> 560];
Export[figDir <> "approximants.png", fig1, ImageResolution -> 150];
fig2 = LogPlot[Evaluate[Table[Abs[approx[x, m] - diagSin[x]], {m, 2, 7}]], {x, -3, 3},
  PlotStyle -> Table[{cols[[m - 1]], Thickness[0.004]}, {m, 2, 7}], PlotRange -> {10^-8, 1},
  PlotLegends -> Placed[LineLegend[Table["m=" <> ToString[m], {m, 2, 7}]], Right],
  Frame -> True, FrameLabel -> {"x", "|\[Sigma]_m - \[Sigma]|"}, PlotLabel -> "Error on [-3,3], one level = factor 4", ImageSize -> 560];
Export[figDir <> "error-levels.png", fig2, ImageResolution -> 150];
fig3 = ListLogPlot[{Transpose[{Range[10], eulErr3}], Transpose[{Range[10], recErr3[[All, 1]]}], Transpose[{Range[10], cubErr3}]},
  Joined -> True, PlotMarkers -> {Automatic, 9}, PlotStyle -> {{cols[[4]], Thickness[0.004]}, {cols[[1]], Thickness[0.004]}, {cols[[3]], Thickness[0.004]}},
  PlotLegends -> Placed[LineLegend[{"z\[Rule]z\.b2, linear seed (Euler)", "1-2s\.b2 step, linear seed (submitted)", "1-2s\.b2 step, cubic seed"}], Below],
  Frame -> True, FrameLabel -> {"levels m", "max |error| on [-3,3]"}, PlotLabel -> "Convergence per level: ratios 2, 4, 16", ImageSize -> 560];
Export[figDir <> "convergence.png", fig3, ImageResolution -> 150];
Print["figures written to ", figDir];
