PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = If[r == 1, {}, SuperparticularRepresentation[r, Method -> "MinimalSum", "Solver" -> "ILP"]];
(* peeling can push r below 1 (5/4 -> 5/6 -> ...): then it fails *)
peel[r0_] := Module[{r = r0, out = {}, p},
  While[Denominator[r] > 1 && r >= 1, p = FactorInteger[Denominator[r]][[-1, 1]]; AppendTo[out, p]; r = r p/(p + 1)];
  If[r < 1, $Failed, Sort@Join[out, SuperparticularRepresentation[r, Method -> "MinimalSum"]]]];
set1 = (1 + #) & /@ Rest@FareySequence[30];
set2 = Select[Union@Join[Flatten@Table[m/n, {n, 1, 24}, {m, n + 1, 4 n - 1}], Table[(2 k + 1)/(k + 1), {k, 1, 40}]], ! IntegerQ[#] &];
test = Select[Union[set1, set2], Denominator[#] > 1 &];
rows = Table[With[{l = ms[r], pl = peel[r]},
   {r, AllTrue[FactorInteger[Denominator[r]][[All, 1]], MemberQ[l, #] &], ListQ[pl] && Total[pl] == Total[l],
    If[ListQ[pl], Total[pl] - Total[l], Infinity], ! ListQ[pl] || SuperparticularProduct[pl] == r}], {r, test}];
Print["peeling fell below 1 for ", Count[rows, r_ /; r[[4]] === Infinity], " rationals"];
Print["rationals: ", Length[rows], "; peeling product check: ", AllTrue[rows, Last]];
Print["G1 every denominator prime is in the least-sum list: ", Count[rows, r_ /; r[[2]]], "/", Length[rows], "; first failures ", Take[Select[rows, ! #[[2]] &][[All, 1]], UpTo[6]]];
Print["G2 peeling attains the least sum: ", Count[rows, r_ /; r[[3]]], "/", Length[rows], "; excess when not: ", KeySort@Counts@Select[rows[[All, 4]], # > 0 && # < Infinity &] // Normal // Short];
bad = Select[rows, ! #[[3]] &];
Print["   examples: ", Table[{b[[1]], ms[b[[1]]], peel[b[[1]]]}, {b, Take[Select[bad, #[[4]] < Infinity &], UpTo[4]]}]];
