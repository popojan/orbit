(* Meet chart (a, m(a)) for a in F_N, with the two longest pencil lines through (1/2, 1/2) *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
n = 1000; cs = Table[SuperparticularCoordinates[k], {k, n}];
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
pts = Flatten[Table[If[CoprimeQ[k, q], {k/q, sg[k, q - k]/q}, Nothing], {q, 2, n}, {k, 1, q - 1}], 1];
slope[{a_, m_}] := If[a == 1/2, Infinity, (m - 1/2)/(a - 1/2)];

on[s_] := Select[pts, #[[1]] != 1/2 && Abs[slope[#]] == s &];   (* both mirror lines, slopes s and -s *)
l3 = on[3]; l2 = on[2];
noSub = PrivateFontOptions -> {"OperatorSubstitution" -> False};
txt[s_] := Style[s, FontFamily -> "Equity A", FontSize -> 15, noSub];
seg[s_] := {Line[{{1/2 - 1/(2 s), 0}, {1/2, 1/2}, {1/2 + 1/(2 s), 0}}]};
g = Show[
  ListPlot[N@pts, PlotStyle -> Directive[GrayLevel[0.55], PointSize[0.0012]]],
  Graphics[{Dashed, GrayLevel[0.35], Thickness[0.0012], Line[{{0, 0}, {1/2, 1/2}, {1, 0}}],
    ColorData[97][1], Thickness[0.0012], seg[2], ColorData[97][2], seg[3],
    ColorData[97][1], PointSize[0.0045], Point[N@l2], ColorData[97][2], Point[N@l3],
    Black, PointSize[0.009], Point[{1/2, 1/2}]}],
  PlotRange -> {{0, 1}, {0, 0.52}}, Frame -> True, AspectRatio -> 0.6, ImageSize -> 900,
  FrameLabel -> {txt["a"], txt["m(a) = a \[Wedge] (1 \[Minus] a)"]},
  PlotLabel -> txt["N = " <> ToString[n] <> ": c = 3 (slope \[PlusMinus]2) " <> ToString[Length@l2] <> " points, c = 2 (slope \[PlusMinus]3) " <> ToString[Length@l3] <> " points"],
  BaseStyle -> {FontFamily -> "Equity A", FontSize -> 13, noSub}];
Export[FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "figures", "pencil-meet-chart.png"}], g, ImageResolution -> 150];
(* zoom near the vertex *)
gz = Show[g, PlotRange -> {{0.3, 0.5}, {0.2, 0.5}}, AspectRatio -> 1, ImageSize -> 600, PlotLabel -> txt["zoom near (1/2, 1/2)"]];
Export[FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "figures", "pencil-meet-chart-zoom.png"}], gz, ImageResolution -> 150];
Print[Length@pts, " points; line slope 2: ", Length@l2, ", slope 3: ", Length@l3];
