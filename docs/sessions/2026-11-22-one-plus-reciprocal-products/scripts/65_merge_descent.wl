(* merge-descent.md: least sum of r1 r2 by merging R(r1) ⊎ R(r2) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
ref = <||>;
R0[r_] := Lookup[ref, r, ref[r] = SuperparticularRepresentation[r, Method -> "MinimalSum"]];
primeOnly[r_] := AllTrue[Values@SuperparticularCoordinates[r], # >= 0 &];

pairMoves[l_] := DeleteDuplicates@Flatten[Table[With[{c = l[[i]] l[[j]]/(l[[i]] + l[[j]] + 1)},
      If[IntegerQ[c], {Sort@Append[Delete[l, {{i}, {j}}], c]}, {}]], {i, Length[l]}, {j, i + 1, Length[l]}], 2];
subsetMoves[l_] := DeleteDuplicates@Flatten[Map[With[{p = Times @@ (1 + 1/l[[#]])},
      If[Numerator[p] - Denominator[p] == 1, {Sort@Append[Delete[l, List /@ #], Denominator[p]]}, {}]] &,
     Subsets[Range[Length[l]], {2, Length[l]}]], 1];
ClearAll[bestPair, bestSub];
bestPair[l_] := bestPair[l] = With[{m = pairMoves[l]}, If[m === {}, l, First@MinimalBy[bestPair /@ m, Total]]];
bestSub[l_] := bestSub[l] = With[{m = subsetMoves[l]}, If[m === {}, l, First@MinimalBy[bestSub /@ m, Total]]];
greedy[l_] := FixedPoint[With[{m = pairMoves[#]}, If[m === {}, #, First@MinimalBy[m, Total]]] &, l];

rs = Select[Union@Flatten@Table[m/n, {n, 1, 12}, {m, n + 1, 2 n}], # <= 2 &];
pairs = Select[Tuples[rs, 2], #[[1]] <= #[[2]] &];
Print["rationals: ", Length[rs], ", pairs: ", Length[pairs]];
tRef = First@AbsoluteTiming[Scan[R0, Union[rs, Times @@@ pairs]]];
res = Table[Module[{r1 = pr[[1]], r2 = pr[[2]], u, s0, sp, ss, sg},
    u = Sort@Join[R0[r1], R0[r2]]; s0 = Total@R0[r1 r2];
    sp = Total@bestPair[u]; ss = Total@bestSub[u]; sg = Total@greedy[u];
    <|"r1" -> r1, "r2" -> r2, "opt" -> s0, "union" -> Total[u], "pair" -> sp, "sub" -> ss, "greedy" -> sg,
      "po" -> primeOnly[r1] && primeOnly[r2]|>], {pr, pairs}];
tMerge = First@AbsoluteTiming[Table[With[{u = Sort@Join[R0[pr[[1]]], R0[pr[[2]]]]}, {bestPair[u], bestSub[u], greedy[u]}], {pr, pairs}]];
cnt[f_] := Count[res, x_ /; f[x]];
Print["union already optimal: ", cnt[#union == #opt &], " of ", Length[res]];
Print["H1 pair-merge exhaustive reaches opt: ", cnt[#pair == #opt &], " (", N[cnt[#pair == #opt &]/Length[res], 3], ")"];
Print["H1 among pairs whose union is not optimal: ", cnt[#union > #opt && #pair == #opt &], " of ", cnt[#union > #opt &]];
Print["H2 subset-merge reaches opt: ", cnt[#sub == #opt &], "; subset better than pair: ", cnt[#sub < #pair &]];
Print["H3 greedy worse than exhaustive pair: ", cnt[#greedy > #pair &], "; greedy reaches opt: ", cnt[#greedy == #opt &]];
Print["any result below opt (bug check): ", cnt[#pair < #opt || #sub < #opt &]];
Print["prime-only pairs: ", cnt[#po &], ", their union optimal: ", cnt[#po && #union == #opt &],
  "; pairs with a negative coordinate: ", cnt[! #po &], ", union not optimal among them: ", cnt[! #po && #union > #opt &]];
fails = Select[res, #sub > #opt &];
Print["first subset-merge failures {r1, r2, union list, merged, opt list}: "];
Do[With[{u = Sort@Join[R0[f["r1"]], R0[f["r2"]]]}, Print[{f["r1"], f["r2"], u, bestSub[u], R0[f["r1"] f["r2"]]}]], {f, Take[fails, UpTo[8]]}];
Print["mean excess of subset merge over opt on failures: ", If[fails === {}, 0, N@Mean[#sub - #opt & /@ fails]]];
Print["timing: reference solver for all ", Length[Union[rs, Times @@@ pairs]], " rationals ", tRef, " s; all merge variants (memoised) ", tMerge, " s"];
