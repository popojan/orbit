(* Ellipse degeneration: phase space orbits approaching the naturals line *)
(* The conserved conic x² - 2c·xy + y² = C degenerates to (x-y)² = C *)

(* === Ellipse semi-axes computation === *)

Print["=== Ellipse semi-axes as p grows ==="];
Print["In rotated coords u=(x+y)/√2, v=(x-y)/√2:"];
Print["2sin²(θ/2)·u² + 2cos²(θ/2)·v² = C"];
Print["a_u = √(C/2)/sin(θ/2),  a_v = √(C/2)/cos(θ/2)\n"];

Do[
  c = Cos[Pi/p];
  o = 1/(5 - 4 c);
  f0 = o; f1 = 2 o;
  conserved = f1^2 - 2 c f1 f0 + f0^2 // FullSimplify;
  theta = Pi/p;
  au = Sqrt[conserved/2] / Sin[theta/2] // FullSimplify // N;
  av = Sqrt[conserved/2] / Cos[theta/2] // FullSimplify // N;
  ratio = au / av;
  Print["p=", p,
    "  C=", Round[N[conserved], 0.001],
    "  a_u=", Round[au, 0.01],
    "  a_v=", Round[av, 0.01],
    "  aspect=", Round[ratio, 0.1],
    "  (2p/π=", Round[N[2 p/Pi], 0.1], ")"],
{p, {3, 5, 7, 11, 23, 101}}];

Print["\nAspect ratio → 2p/π — the ellipse stretches infinitely along diagonal"];

(* === Phase space plot === *)

primes = {3, 5, 7, 11, 23};
colors = {Red, Orange, Darker[Green], Blue, Purple};

allPts = {};
allEllipses = {};

Do[
  p = primes[[i]];
  c = Cos[Pi/p] // N;
  o = 1/(5 - 4 c);

  (* Generate orbit in phase space *)
  f = {o, 2 o};
  Do[AppendTo[f, (f[[-1]]^2 - o) / f[[-2]]], {2 p + 2}];
  pts = Table[{f[[k + 1]], f[[k]]}, {k, 1, 2 p}];
  AppendTo[allPts, {p, pts}];

  (* Ellipse constant *)
  conserved = f[[2]]^2 - 2 c f[[2]] f[[1]] + f[[1]]^2;
  AppendTo[allEllipses, {p, c, conserved}],
{i, Length[primes]}];

(* Build individual layers *)
ptGraphics = Table[
  Graphics[{colors[[i]], PointSize[0.012], Point[allPts[[i, 2]]]}],
{i, Length[primes]}];

ellipsePlots = Table[
  ContourPlot[
    x^2 - 2 allEllipses[[i, 2]] x y + y^2 == allEllipses[[i, 3]],
    {x, -1.5, 10}, {y, -2, 9},
    ContourStyle -> {colors[[i]], Opacity[0.4], Thickness[0.003]},
    PlotPoints -> 80],
{i, Length[allEllipses]}];

natLine = Graphics[{Dashed, Black, Thick, Line[{{-1, -2}, {10, 9}}]}];
natLabel = Graphics[Text[Style["naturals (x-y=1)", 11, Bold], {7, 4.5}, {-1, 0}]];

labels = Table[
  Graphics[Text[
    Style["2p=" <> ToString[2 primes[[i]]], 9, colors[[i]]],
    allPts[[i, 2, 1]] + {0.3, -0.4}]],
{i, Length[primes]}];

final = Show[
  ellipsePlots, ptGraphics, labels, natLine, natLabel,
  PlotRange -> {{-1.5, 10}, {-2, 9}},
  AspectRatio -> Automatic,
  Frame -> True,
  FrameLabel -> {Style["f_k", 12], Style["f_{k-1}", 12]},
  PlotLabel -> Style["Ellipses degenerating into the naturals line", 13],
  ImageSize -> 600,
  Background -> White
];

Export[
  "docs/sessions/2026-04-04-algebraic-sine-successor/figures/ellipse-degeneration.png",
  final, "PNG", ImageResolution -> 150
];
Print["Exported ellipse-degeneration.png"];
