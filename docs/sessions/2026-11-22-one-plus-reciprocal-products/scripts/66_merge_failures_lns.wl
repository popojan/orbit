(* post hoc after 65: which factors fail, and does "replace a subset by its own least-sum list" (local exact moves) fix them *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
ref = <||>;
R0[r_] := Lookup[ref, r, ref[r] = SuperparticularRepresentation[r, Method -> "MinimalSum"]];
pairMoves[l_] := DeleteDuplicates@Flatten[Table[With[{c = l[[i]] l[[j]]/(l[[i]] + l[[j]] + 1)},
      If[IntegerQ[c], {Sort@Append[Delete[l, {{i}, {j}}], c]}, {}]], {i, Length[l]}, {j, i + 1, Length[l]}], 2];
ClearAll[bestPair]; bestPair[l_] := bestPair[l] = With[{m = pairMoves[l]}, If[m === {}, l, First@MinimalBy[bestPair /@ m, Total]]];
(* k-exchange: replace a subset of size <= k by R0 of its product when that is cheaper; iterate to a fixed point *)
lnsMoves[l_, k_] := DeleteDuplicates@Flatten[Map[With[{sub = l[[#]], q = R0[Times @@ (1 + 1/l[[#]])]},
      If[Total[q] < Total[sub], {Sort@Join[Delete[l, List /@ #], q]}, {}]] &, Subsets[Range[Length[l]], {2, Min[k, Length[l]]}]], 1];
lns[l_, k_] := FixedPoint[With[{m = lnsMoves[#, k]}, If[m === {}, #, First@MinimalBy[m, Total]]] &, l];
rs = Select[Union@Flatten@Table[m/n, {n, 1, 12}, {m, n + 1, 2 n}], # <= 2 &];
pairs = Select[Tuples[rs, 2], #[[1]] <= #[[2]] &];
data = {#, Sort@Join[R0[#[[1]]], R0[#[[2]]]], Total@R0[Times @@ #]} & /@ pairs;
fails = Select[data, Total@bestPair[#[[2]]] > #[[3]] &];
Print["pair-merge failures: ", Length[fails], "; factors involved (tally): ", Sort[Tally[Flatten[fails[[All, 1]]]], #1[[2]] > #2[[2]] &]];
Print["failures without 10/9: ", Select[fails, FreeQ[#[[1]], 10/9] &]];
Do[With[{ok = Count[data, d_ /; Total@lns[d[[2]], k] == d[[3]]]}, Print["k = ", k, " exchange (greedy, to fixed point) reaches opt: ", ok, " of ", Length[data]]], {k, 2, 3}];
Print["merge then 2-exchange reaches opt: ", Count[data, d_ /; Total@lns[bestPair[d[[2]]], 2] == d[[3]]], " of ", Length[data]];
Print["10/9 = ", R0[10/9], ", coordinates ", SuperparticularCoordinates[10/9], "; {2,9} -> {3,4}: ", Times @@ (1 + 1/{2, 9}), " = ", Times @@ (1 + 1/{3, 4})];
(* certificate: S(r) >= f+(r) = Sum (q-1) max(e_q, 0) (README §37); a merge result equal to f+ is provably optimal *)
fplus[r_] := Total[KeyValueMap[(#1 - 1) Max[#2, 0] &, SuperparticularCoordinates[r]]];
cert = Count[data, d_ /; Total@bestPair[d[[2]]] == fplus[Times @@ d[[1]]]];
Print["merge result certified optimal by f+: ", cert, " of ", Length[data], "; optimum equals f+ at all: ",
  Count[data, d_ /; d[[3]] == fplus[Times @@ d[[1]]]]];
Print["merge optimal but not certified (f+ < opt): ", Count[data, d_ /; Total@bestPair[d[[2]]] == d[[3]] > fplus[Times @@ d[[1]]]]];
