(* ===== copy-paste block: geodesic lift with a vertical rim on the unit circle (truncated series) ===== *)
K = 9;  (* series order in w = Sqrt[Log[n]]; K = 9 agrees with K = 23 to ~3 digits at w = 1, m = 0.8; unreliable beyond w ~ 1 *)
xt = (Exp[2 m t] - Exp[t])/(Exp[t] - 1);
yt = t Sqrt[Normal@Series[(Exp[2 t] - Exp[2 m t]) (Exp[2 m t] - 1)/t^2, {t, 0, K + 6}]]/(Exp[t] - 1);
x2 = Expand[Normal@Series[xt, {t, 0, Ceiling[(K + 4)/2]}] /. t -> w^2];
y2 = Expand[Normal@Series[yt, {t, 0, Ceiling[(K + 4)/2]}] /. t -> w^2];
tr[e_] := Expand@Normal@Series[e, {w, 0, K + 1}];
rw = D[{x2, y2, Sum[ze[k] w^k, {k, K}]}, w]; rww = D[{x2, y2, Sum[ze[k] w^k, {k, K}]}, {w, 2}];
rm = {D[x2, m], D[y2, m], Sum[et[k] w^k, {k, K}]};
g = CoefficientList[tr[rw . Cross[rww, tr /@ Cross[rw, rm]]], w];  (* geodesic condition, order by order *)
eqs = Table[(g[[k + 2]] /. {ze[j_] :> z[j][m], et[j_] :> z[j]'[m]}) == 0, {k, K}];
(* choice of constants: z1 = Exp[-1/(4m)] (K = 1), z_k(1/2) = 0 for k >= 2,
   i.e. height along the y-axis = Exp[-1/2] Sqrt[Log[n]] *)
zs = NDSolveValue[Join[eqs, {z[1][1/2] == Exp[-1/2]}, Table[z[k][1/2] == 0, {k, 2, K}]],
   Table[z[k], {k, K}], {m, 0.15, 0.95}];
Zw[w_, m_] := Sum[zs[[k]][m] w^k, {k, K}];
Xc[w_, m_] := (Exp[2 m w^2] - Exp[w^2])/(Exp[w^2] - 1);
Yc[w_, m_] := Sqrt[(Exp[2 w^2] - Exp[2 m w^2]) (Exp[2 m w^2] - 1)]/(Exp[w^2] - 1);
Zxy[x_?NumericQ, y_?NumericQ] := Module[{n = (x^2 + x + y^2)/(x + 1), mm},
   mm = Log[x^2 + y^2]/(2 Log[n]);
   If[n > 1 && 0.15 <= mm <= 0.85 && Log[n] <= 1., Zw[Sqrt[Log[n]], mm], Indeterminate]];

surf = ParametricPlot3D[{{Xc[w, mm], Yc[w, mm], Zw[w, mm]}, {Xc[w, mm], Yc[w, mm], -Zw[w, mm]}},
   {w, 0.001, 1.}, {mm, 0.15, 0.85}, MeshFunctions -> {#5 &}, Mesh -> 15,
   PlotStyle -> {Opacity[0.85], Opacity[0.35]}, BoxRatios -> {1, 1, 0.6},
   AxesLabel -> {"x", "y", "Z"}, PlotPoints -> 40];
cont = ContourPlot[Zxy[x, y], {x, -1, 2.2}, {y, 0, 2.2}, Contours -> 20, PlotPoints -> 60,
   AspectRatio -> Automatic, Epilog -> {Dashed, Circle[{0, 0}, 1]}, FrameLabel -> {"x", "y"}];
(* ===== end of copy-paste block ===== *)

dir = DirectoryName[$InputFileName] <> "../figures/";
Quiet@CreateDirectory[dir];
Export[dir <> "rim-surface-3d.png", surf, ImageResolution -> 120];
Export[dir <> "rim-surface-contours.png", cont, ImageResolution -> 120];
(* sanity: truncation K vs K-2 at a few points *)
Print["Z(w,m) at (0.5,0.3),(1.0,0.3),(1.0,0.8),(1.2,0.9): ", Zw @@@ {{0.5, 0.3}, {1.0, 0.3}, {1.0, 0.8}, {1.2, 0.9}}];
Print["last two terms there: ", Table[Abs[zs[[k]][p[[2]]] p[[1]]^k], {p, {{0.5, 0.3}, {1.0, 0.3}, {1.0, 0.8}, {1.2, 0.9}}}, {k, K - 2, K}]];
