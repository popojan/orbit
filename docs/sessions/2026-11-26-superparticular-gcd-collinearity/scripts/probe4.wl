(* Pre-registered probe 4 (README section 22): are the long meet-chart lines made of Dickson rays? *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
T = SuperparticularAddress;
n = 100; pts = {#, gMeet[#]} & /@ Select[FareySequence[n], 0 < # < 1 &];
toXY[{a_, m_}] := {T[a/m], T[(1 - a)/m]};
(* generic lines with >= mmin points, as lists of points *)
lines[ps_, mmin_] := Module[{cod, m, M, B, ty, sel, L, H = hom[ps], P},
  {cod, m, M, B} = lineTable[ps]; ty = lineTypes[cod, M, B];
  sel = Pick[Range@Length@cod, (1 - Unitize[ty - 4]) UnitStep[m - mmin], 1];
  L = IntegerDigits[cod[[sel]], B, 3] - M; P = Transpose[Unitize[H . Transpose[L]]];
  SortBy[Table[ps[[Flatten@Position[P[[i]], 0]]], {i, Length@L}], -Length@# &]];
top = Take[lines[pts, 6], UpTo[20]];
(* a point j is a Dickson descendant of i if X_j/X_i and Y_j/Y_i are both primes *)
desc[xy_] := Table[AnyTrue[Delete[Range@Length@xy, j], With[{u = xy[[j, 1]]/xy[[#, 1]], v = xy[[j, 2]]/xy[[#, 2]]}, IntegerQ[u] && IntegerQ[v] && PrimeQ[u] && PrimeQ[v]] &], {j, Length@xy}];
res = Table[With[{xy = toXY /@ l}, {Length@l, Count[desc[xy], True]}], {l, top}];
Print["top generic lines (meet chart, N = 100): {points, Dickson descendants}: ", res];
Print["share of points on the top lines that are Dickson descendants of another point on their line: ", N[Total@res[[All, 2]]/Total@res[[All, 1]]]];
Print["example line as (X, Y): ", toXY /@ First@top];
