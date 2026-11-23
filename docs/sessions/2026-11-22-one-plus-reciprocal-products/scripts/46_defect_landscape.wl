PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = If[r == 1, {}, SuperparticularRepresentation[r, Method -> "MinimalSum", "Solver" -> "ILP"]];
fOf[r_] := Total@KeyValueMap[(#1 - 1) #2 &, SuperparticularCoordinates[r]];
dft[r_] := Total[ms[r]] - fOf[r];
price[p_] := dft[2^Ceiling[Log2[p]]/p];
qs = Rest@FareySequence[30];
rows = Table[With[{r = 1 + q}, {q, Denominator[r], dft[r], AllTrue[Values@SuperparticularCoordinates[r], NonNegative]}], {q, qs}];
Print["Farey 30: ", Length[rows], " fractions; D = 0 exactly for prime-only: ", AllTrue[rows, (#[[3]] == 0) == #[[4]] &],
  " (prime-only ", Count[rows, r_ /; r[[4]]], ")"];
byDen = GroupBy[rows, #[[2]] &, Max[#[[All, 3]]] &];
primeDen = Select[Keys[byDen], PrimeQ];
Print["K8 prime denominators n: max_m D vs price P(n): ", Table[{n, byDen[n], price[n]}, {n, Sort@primeDen}]];
Print["   equality in ", Count[primeDen, n_ /; byDen[n] == price[n]], " of ", Length[primeDen], "; max D above price in ", Count[primeDen, n_ /; byDen[n] > price[n]]];
Print["composite denominators, max D: ", KeySort@KeySelect[byDen, ! PrimeQ[#] &]];
Export[FileNameJoin[{DirectoryName[$InputFileName], "..", "data", "46_landscape.csv"}], Prepend[rows[[All, {1, 2, 3}]] /. q_Rational :> ToString[q, InputForm], {"q", "denominator", "defect"}]];
