PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = If[r == 1, {}, SuperparticularRepresentation[r, Method -> "MinimalSum", "Solver" -> "ILP"]];
(* only odd primes are peeled: the factor 3/2 changes the coordinates by e(2) - e(3) = {3: -1} and leaves e_2 as it
   was, so a negative e_2 cannot be peeled (it loops 2 <-> 3); then peeling fails *)
seedPeel[r0_] := Module[{e = SuperparticularCoordinates[r0], out = {}, negs, p},
  While[(negs = Select[Keys@Select[e, Negative], OddQ]) =!= {},
    p = Max[negs]; AppendTo[out, p];
    e = DeleteCases[Merge[{e, SuperparticularCoordinates[p/(p + 1)]}, Total], 0]];   (* e + e(p) - e(p+1) *)
  If[Lookup[e, 2, 0] < 0, $Failed, Sort@Join[out, SuperparticularRepresentation[FromSuperparticularCoordinates[e], Method -> "Signed"]]]];
set1 = (1 + #) & /@ Rest@FareySequence[30];
set2 = Select[Union@Join[Flatten@Table[m/n, {n, 1, 24}, {m, n + 1, 4 n - 1}], Table[(2 k + 1)/(k + 1), {k, 1, 40}]], ! IntegerQ[#] &];
test = Select[Union[set1, set2], Denominator[#] > 1 &];
rows = Table[With[{l = ms[r], pl = seedPeel[r]}, {r, ! ListQ[pl] || SuperparticularProduct[pl] == r, If[ListQ[pl], Total[pl] - Total[l], Infinity], l, pl}], {r, test}];
Print["rationals ", Length[rows], "; valid list whenever it ends: ", AllTrue[rows, #[[2]] &], "; stuck at a negative 2-coordinate: ", Count[rows, r_ /; r[[3]] === Infinity]];
Print["G3 seed peeling attains the least sum: ", Count[rows, r_ /; r[[3]] == 0], "/", Length[rows],
  "; excess distribution ", KeySort@Counts[rows[[All, 3]]]];
Print["   128/117: peel ", seedPeel[128/117], " vs least ", ms[128/117]];
Print["   worst cases {r, least, peel}: ", Take[SortBy[Select[rows, 0 < #[[3]] < Infinity &], -#[[3]] &][[All, {1, 4, 5}]], UpTo[4]]];
