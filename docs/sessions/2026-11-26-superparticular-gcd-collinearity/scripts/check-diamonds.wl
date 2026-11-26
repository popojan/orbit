PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
n = 1000; cs = Table[SuperparticularCoordinates[k], {k, n}];
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
ms = Sort@N@Flatten@Table[If[CoprimeQ[k, q] && Abs[k/q - 1/2] < 0.01, sg[k, q - k]/q, Nothing], {q, 2, n}, {k, 1, q - 1}];
gaps = Select[Transpose[{Most@ms, Rest@ms, Differences@ms}], #[[3]] > 0.008 && #[[1]] > 0.15 &];
Print["points with |a - 1/2| < 0.01: ", Length@ms];
Print["gaps in m wider than 0.008 (lower end, upper end, width): ", Round[gaps, 0.001]];
Print["predicted lower ends r/2 for r = 1/2, 2/3, 3/4, 4/5, 5/6, 6/7: ", N[{1/2, 2/3, 3/4, 4/5, 5/6, 6/7}/2]];
pts = Flatten[Table[If[CoprimeQ[k, q] && Abs[k/q - 1/2] < 0.06, N@{k/q, sg[k, q - k]/q}, Nothing], {q, 2, n}, {k, 1, q - 1}], 1];
Do[With[{m2 = Sort@Select[pts, w1 <= Abs[#[[1]] - 1/2] < w2 &][[All, 2]]}, With[{g = Select[Transpose[{Most@m2, Rest@m2, Differences@m2}], #[[3]] > 0.01 && #[[1]] > 0.15 &]},
    Print["band ", w1, " <= |a - 1/2| < ", w2, ": ", Length@m2, " points; gaps > 0.01: ", Round[g, 0.001]]]], {w, {{0, 0.002}, {0.01, 0.02}, {0.02, 0.03}, {0.03, 0.04}}}, {w1, {w[[1]]}}, {w2, {w[[2]]}}];
