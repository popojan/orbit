(* Pre-registered probe 8 (README section 28): actual vs exact null expectation on the null's longest lines, meet chart *)
dir = DirectoryName[$InputFileName]; Get[FileNameJoin[{dir, "collinear.wl"}]];
n = 300; pts = {#, gMeet[#]} & /@ Select[FareySequence[n], 0 < # < 1 &];
(* per class q: multiset of sgcd values m q *)
nq = GroupBy[pts, Denominator[#[[1]]] &, Counts[#[[All, 2]] Denominator[#[[1, 1]]]] &];
sz = Total /@ nq;
topLines[ps_, t_] := Module[{cod, m, M, B, ty, sel},
  {cod, m, M, B} = lineTable[ps]; ty = lineTypes[cod, M, B];
  sel = Pick[Range@Length@cod, 1 - Unitize[ty - 4], 1];
  Take[IntegerDigits[cod[[sel]], B, 3][[Ordering[-m[[sel]]]]] - M, UpTo[t]]];
(* line l1 a + l2 m + l3 = 0: target sgcd = m q = -(l1 k + l3 q)/l2 *)
actualCount[l_] := Count[pts, p_ /; l . {p[[1]], p[[2]], 1} == 0];
nullE[l_] := Total[With[{k = Numerator[#[[1]]], q = Denominator[#[[1]]]}, With[{t = -(l[[1]] k + l[[3]] q)/l[[2]]},
      Lookup[nq[q], t, 0]/sz[q]]] & /@ pts] // N;
SeedRandom[808]; nullPts = nullCMaker[pts][];
lnull = topLines[nullPts, 20]; lact = topLines[pts, 20];
rn = {actualCount[#], nullE[#]} & /@ lnull; ra = {actualCount[#], nullE[#]} & /@ lact;
Print["null's 20 longest generic lines: {actual, null E}: ", Round[rn, .1]];
Print["  median actual/E = ", Median[#[[1]]/#[[2]] & /@ rn], "   mean = ", Mean[#[[1]]/#[[2]] & /@ rn]];
Print["actual's 20 longest generic lines: {actual, null E}: ", Round[ra, .1]];
Print["  median actual/E = ", Median[#[[1]]/#[[2]] & /@ ra]];
Print["lengths in that null replicate of its top lines: ", Count[nullPts, p_ /; # . {p[[1]], p[[2]], 1} == 0] & /@ Take[lnull, 5]];
