PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = SuperparticularRepresentation[r, Method -> "MinimalSum"];
co[r_] := SuperparticularCoordinates[r];
fr = Select[Union@Flatten@Table[m/n, {n, 1, 6}, {m, n + 1, 3 n}], # <= 5/2 &];
pairs = Select[Subsets[fr, {2}], True &];
lawQ[{x_, y_}] := Total[ms[x]] + Total[ms[y]] == Total[ms[x y]];
gcdFree[{x_, y_}] := GCD[Numerator[x], Denominator[y]] == 1 && GCD[Numerator[y], Denominator[x]] == 1;
noCoordCancel[{x_, y_}] := With[{a = co[x], b = co[y]}, NoneTrue[Intersection[Keys[a], Keys[b]], a[#] b[#] < 0 &]];
oneSideClean[{x_, y_}] := With[{a = co[x], b = co[y]},
  (AllTrue[Values[a], NonNegative] && Intersection[Keys[a], Keys@Select[b, Negative]] === {}) ||
  (AllTrue[Values[b], NonNegative] && Intersection[Keys[b], Keys@Select[a, Negative]] === {})];
Print["28/3 = 4/3 * 7: ", ms[4/3], " u ", ms[7], " (sum ", Total[ms[4/3]] + Total[ms[7]], ") vs ", ms[28/3], " (sum ", Total[ms[28/3]], ")"];
Scan[Function[nc, With[{name = nc[[1]], s = Select[pairs, nc[[2]]]}, Print[name, ": ", Length[s], " pairs, law holds in ", Count[s, _?lawQ],
    "; first failure: ", SelectFirst[s, ! lawQ[#] &, None]]]],
  {{"all pairs", True &}, {"U1 gcd-free", gcdFree}, {"U2 no coordinate cancellation", noCoordCancel},
    {"U3 one side prime-only, disjoint from the other's negative support", oneSideClean},
    {"both prime-only", AllTrue[Values[co[#[[1]]]], NonNegative] && AllTrue[Values[co[#[[2]]]], NonNegative] &}}];
