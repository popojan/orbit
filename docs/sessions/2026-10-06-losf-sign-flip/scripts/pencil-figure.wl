(* Figure: members of the pencil Y - a X^2 + s (X^2+Y^2+2RY) = 0 (a=2, R=1),
   successor orbits k = -7..7 with step g = 1/2. Text in Equity, math in TeX Gyre Pagella; vector PDF. *)
a = 2; R = 1; g = 1/2;
sOf[e_] := e a/(e - 1);
pt[m_, e_] := If[e === 1, With[{X = -2 R m/(1 + m^2)}, {X, m X}],
   With[{s = sOf[e]}, With[{X = -m (1 + 2 R s)/(s (1 + m^2) - a)}, {X, m X}]]];
(* projective orbit: (p,q) -> (p - e g q, q + g p), both directions *)
orb[e_, n_] := Module[{fw = NestList[{#[[1]] - e g #[[2]], #[[2]] + g #[[1]]} &, {1, 0}, n],
    bw = NestList[{#[[1]] + e g #[[2]], #[[2]] - g #[[1]]} &, {1, 0}, n]},
   (#[[2]]/#[[1]]) & /@ Select[Join[fw, Rest@bw], #[[1]] != 0 &]];
eqn[e_] := If[e === 1, X^2 + Y^2 + 2 R Y, Y - a X^2 + sOf[e] (X^2 + Y^2 + 2 R Y)];
txt[s_] := Style[s, FontFamily -> "Equity A", FontSize -> 15];
var[s_] := Style[s, FontFamily -> "TeX Gyre Pagella", FontSize -> 15, FontSlant -> Italic];
mth[s_] := Style[s, FontFamily -> "TeX Gyre Pagella", FontSize -> 15];
(* epsilon from the math font (U+1D700), the glyph \varepsilon gets in the document *)
veps = Style[FromCharacterCode[16^^1D700], FontFamily -> "TeX Gyre Pagella Math", FontSize -> 15];
lab[name_, eps_] := Column[{txt[name], Row[{veps, mth[" = "], mth[eps]}]}, Spacings -> 0.1];
members = {
   {1, RGBColor[0.1, 0.25, 0.6], lab["circle", "1"], {0.95, -1.95}},
   {1/2, RGBColor[0.35, 0.55, 0.85], lab["ellipse", "1/2"], {1.2, -0.75}},
   {0, RGBColor[0.75, 0.2, 0.15], lab["parabola", "0"], {1.45, 3.05}},
   {-1, RGBColor[0.15, 0.55, 0.3], lab["hyperbola", "\[Minus]1"], {-3.1, 3.05}}};
curves = ContourPlot[Evaluate[(eqn[#[[1]]] == 0) & /@ members], {X, -3.2, 3.2}, {Y, -3.3, 3.4},
   ContourStyle -> (Directive[#[[2]], AbsoluteThickness[1.4]] & /@ members), PlotPoints -> 90, MaxRecursion -> 3];
pair = Plot[{0, -(1 + 2 a R)/a}, {X, -3.2, 3.2}, PlotStyle -> Directive[GrayLevel[0.4], Dashed, AbsoluteThickness[1]]];
inRange[p_] := Abs[p[[1]]] <= 3.2 && -3.3 <= p[[2]] <= 3.4;
dots = Graphics[Table[{m[[2]], PointSize[0.016], Point[Select[pt[#, m[[1]]] & /@ orb[m[[1]], 7], inRange]]}, {m, members}]];
labels = Graphics[Table[{m[[2]], Text[m[[3]], m[[4]], {-1, 0}]}, {m, members}]];
pairLab = Graphics[{GrayLevel[0.35], Text[Row[{txt["line pair  "], veps, mth[" = \[Infinity]"]}], {-3.1, -2.25}, {-1, 0}]}];
pP = Graphics[{Black, PointSize[0.022], Point[{0, 0}], Text[var["P"], {0.12, 0.28}, {-1, 0}]}];
fig = Show[curves, pair, dots, labels, pairLab, pP, Frame -> False, Axes -> False,
   AspectRatio -> Automatic, PlotRange -> {{-3.3, 3.3}, {-3.4, 3.5}}, ImageSize -> 420, BaseStyle -> {FontFamily -> "Equity A", FontSize -> 14}];
Export[FileNameJoin[{DirectoryName[$InputFileName], "..", "figures", "pencil-orbits.pdf"}], fig];
Print["ok"];
