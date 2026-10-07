(* 18: H20 — the step as a planar dynamical system F(x,y) = (1 - 2y^2, 2xy), i.e. z -> z^2 - (|z|^2 - 1). *)
figDir = DirectoryName[$InputFileName] <> "../figures/";
Print["(a) exact facts: Delta' = 4y^2 Delta: ", Simplify[(1 - 2 y^2)^2 + (2 x y)^2 - 1 - 4 y^2 (x^2 + y^2 - 1)],
  ";  F even: ", Simplify[{1 - 2 (-y)^2, 2 (-x) (-y)} - {1 - 2 y^2, 2 x y}], ";  F(x,-y) = conj F(x,y): ", Simplify[{1 - 2 (-y)^2, 2 x (-y)} - {1 - 2 y^2, -2 x y}],
  ";  Jacobian det = ", Simplify[Det[D[{1 - 2 y^2, 2 x y}, {{x, y}}]]], ";  real axis -> ", {1 - 2 y^2, 2 x y} /. y -> 0];
Print["(a) preimage web: Im=0 <- x y = 0 (both axes); Re=0 <- y = ±1/sqrt2; y = ±1/sqrt2 <- x y = ±1/(2 sqrt2); next: (1-2y^2)(2xy) = ±1/(2 sqrt2)"];
Print["(b) radial Lyapunov exponent of the circle: Integrate[Log[4 Sin^2]]/pi = ", Integrate[Log[4 Sin[t]^2], {t, 0, Pi}]/Pi, ";  variance of log(4 sin^2): ", Integrate[Log[4 Sin[t]^2]^2, {t, 0, Pi}]/Pi];

escapeTime = Compile[{{x0, _Real}, {y0, _Real}, {nmax, _Integer}},
  Module[{x = x0, y = y0, n = 0, xn = 0.}, While[n < nmax && x^2 + y^2 < 100., xn = 1 - 2 y^2; y = 2 x y; x = xn; n++]; n]];
nmax = 80; L = 2.6; N0 = 700;
grid = Table[escapeTime[xx, yy, nmax], {yy, -L, L, 2 L/(N0 - 1)}, {xx, -L, L, 2 L/(N0 - 1)}];
Print["(c) escape-time grid ", Dimensions[grid], " on [-", L, ",", L, "]^2, cap ", nmax, " iterations"];
inside = Count[Flatten[Table[If[xx^2 + yy^2 <= 1, grid[[j, i]], -1], {j, N0}, {i, N0}] /. {}], nmax];
Print["    points inside the disk that reach the cap (should be all of them): ",
  Module[{cnt = 0, tot = 0}, Do[Module[{xx = -L + 2 L (i - 1)/(N0 - 1), yy = -L + 2 L (j - 1)/(N0 - 1)}, If[xx^2 + yy^2 <= 1, tot++; If[grid[[j, i]] == nmax, cnt++]]], {j, N0}, {i, N0}]; {cnt, tot}]];
Print["    exterior points (1 < r < L) not escaped within the cap: ",
  Module[{cnt = 0, tot = 0}, Do[Module[{xx = -L + 2 L (i - 1)/(N0 - 1), yy = -L + 2 L (j - 1)/(N0 - 1)}, If[xx^2 + yy^2 > 1, tot++; If[grid[[j, i]] == nmax, cnt++]]], {j, N0}, {i, N0}]; {cnt, tot, N[cnt/tot, 3]}]];
Print["    median escape time of exterior points: ", Median[Select[Flatten[Table[If[(-L + 2 L (i - 1)/(N0 - 1))^2 + (-L + 2 L (j - 1)/(N0 - 1))^2 > 1, grid[[j, i]], -1], {j, N0}, {i, N0}]], # > 0 &]]];
(* figure: sequential palette, dark = long escape time / never (cap) *)
col[t_] := If[t >= nmax, GrayLevel[0.08], Blend[{RGBColor[0.97, 0.95, 0.90], RGBColor[0.20, 0.45, 0.75], RGBColor[0.05, 0.10, 0.30]}, Sqrt[t/nmax]]];
fig = ArrayPlot[Reverse[grid], ColorFunction -> col, ColorFunctionScaling -> False, Frame -> True, FrameTicks -> None,
  PlotLabel -> Style["escape time of z \[RightArrow] z\.b2 \[Minus] (|z|\.b2 \[Minus] 1), window [\[Minus]2.6, 2.6]\.b2, dark = slow or bounded", 11], ImageSize -> 640,
  Epilog -> {Red, Thickness[0.002], Circle[{(N0 + 1)/2, (N0 + 1)/2}, (N0 - 1)/(2 L)]}];
Export[figDir <> "planar-map-escape.png", fig, ImageResolution -> 150];
(* zoom near the fixed point 1 *)
Lz = 0.35; c0 = {1.0, 0.0}; Nz = 600;
gridZ = Table[escapeTime[xx, yy, nmax], {yy, c0[[2]] - Lz, c0[[2]] + Lz, 2 Lz/(Nz - 1)}, {xx, c0[[1]] - Lz, c0[[1]] + Lz, 2 Lz/(Nz - 1)}];
figZ = ArrayPlot[Reverse[gridZ], ColorFunction -> col, ColorFunctionScaling -> False, Frame -> True, FrameTicks -> None,
  PlotLabel -> Style["zoom: window of half-width 0.35 around the fixed point z = 1 (circle in red)", 11], ImageSize -> 640,
  Epilog -> {Red, Thickness[0.002], Circle[{(Nz + 1)/2 - c0[[1]] (Nz - 1)/(2 Lz), (Nz + 1)/2}, (Nz - 1)/(2 Lz)]}];
Export[figDir <> "planar-map-escape-zoom.png", figZ, ImageResolution -> 150];
Print["(c) figures written: planar-map-escape.png, planar-map-escape-zoom.png"];

Print["(b) diffusive escape: median escape time from defect Delta0 at random angle (200 angles each), cap 20000"];
escapeTimeBig = Compile[{{x0, _Real}, {y0, _Real}, {nmax, _Integer}},
  Module[{x = x0, y = y0, n = 0, xn = 0.}, While[n < nmax && x^2 + y^2 < 100., xn = 1 - 2 y^2; y = 2 x y; x = xn; n++]; n]];
SeedRandom[3];
Do[Module[{r = Sqrt[1 + 10.^-k], ths = RandomReal[{0, 2 Pi}, 200], ts},
  ts = Table[escapeTimeBig[r Cos[th], r Sin[th], 20000], {th, ths}];
  Print["    Delta0 = 10^-", k, "   median T = ", Median[ts], "   (log Delta0)^2/var = ", N[(k Log[10])^2/(Pi^2/3), 3], "   fraction capped: ", N[Count[ts, 20000]/200, 2]]], {k, {1, 2, 3, 4, 6, 8}}]; 
Print["    (double precision cannot follow one orbit for that long; the statistics of the pseudo-orbit are those of the random walk)"];

Print["(d) the recurrence as an orbit segment: x = 1, m = 10, then continue the orbit at 600 digits"];
Module[{t = SetPrecision[1/2^9, 600], z, dlog = {}, n = 0, esc = -1},
  z = {1, t}; (* (x, y) = (c, s) *)
  Do[z = {1 - 2 z[[2]]^2, 2 z[[1]] z[[2]]}, {9}];
  Print["    after m-1 = 9 steps: angle = ", N[ArcTan[z[[1]], z[[2]]], 12], " (target 1), log10 Delta = ", N[Log10[Abs[z . z - 1]], 6]];
  While[n < 3000 && z . z < 100, z = {1 - 2 z[[2]]^2, 2 z[[1]] z[[2]]}; n++; If[Mod[n, 300] == 0, AppendTo[dlog, {n, N[Log10[Abs[z . z - 1]], 4]}]]];
  Print["    continued: log10 Delta every 300 steps: ", dlog, "   escaped (|z|>10) after ", If[z . z >= 100, n, "more than 3000"], " further steps"]];

Print["(e) parameter plane of z^2 - |z|^2 + c: orbit of the critical value c, escape cap 80"];
escapeC = Compile[{{cr, _Real}, {ci, _Real}, {nmax, _Integer}},
  Module[{x = cr, y = ci, n = 0, xn = 0.}, While[n < nmax && x^2 + y^2 < 100., xn = cr - 2 y^2; y = ci + 2 x y; x = xn; n++]; n]];
Lc = 2.2; Nc = 701;   (* odd, so that the middle row is exactly Im c = 0 *)
gridC = Table[escapeC[cr, ci, nmax], {ci, -Lc, Lc, 2 Lc/(Nc - 1)}, {cr, -Lc, Lc, 2 Lc/(Nc - 1)}];
Print["    bounded fraction of the window: ", N[Count[Flatten[gridC], nmax]/Nc^2, 3], ";  real axis row (Im c = 0) all bounded: ", AllTrue[gridC[[(Nc + 1)/2]], # == nmax &], ";  bounded fraction of the row Im c = 0.5: ", N[Count[gridC[[(Nc + 1)/2 + Round[0.5 (Nc - 1)/(2 Lc)]]], nmax]/Nc, 3]];
figC = ArrayPlot[Reverse[gridC], ColorFunction -> col, ColorFunctionScaling -> False, Frame -> True, FrameTicks -> None,
  PlotLabel -> Style["parameter plane of z \[RightArrow] z\.b2 \[Minus] |z|\.b2 + c: escape time of the orbit of c, window [\[Minus]2.2, 2.2]\.b2", 11], ImageSize -> 640];
Export[figDir <> "planar-map-parameter.png", figC, ImageResolution -> 150];
Print["    figure written: planar-map-parameter.png"];
