Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1;
op[x_, y_] := x + y + x y;
(* 1. union of min-sum reps of rationals vs min-sum rep of x (+) y *)
Print["x=1/3, y=1/2: union ", Sort@Join[MinSumRep[1/3], MinSumRep[1/2]], "  MinSumRep[x(+)y] = MinSumRep[", op[1/3, 1/2], "] = ", MinSumRep[op[1/3, 1/2]]];
qs = Rest@FareySequence[7];
po = Select[qs, ! MissingQ@primeOnlyRep[# + 1] &];
fails[set_] := Select[Tuples[set, 2], With[{u = Sort@Join[MinSumRep[#[[1]]], MinSumRep[#[[2]]]]}, Total[u] != Total@MinSumRep[op @@ #]] &];
Print["Farey 7 pairs, both prime-only: ", Length[Tuples[po, 2]], " pairs, union not minimal: ", Length@fails[po]];
Print["Farey 7 all pairs: ", Length[Tuples[qs, 2]], " pairs, union not minimal: ", Length@fails[qs]];
(* 2. coordinates in the basis p/(p-1): r = Prod (p/(p-1))^e_p, e_p in Z *)
coords[r_] := Module[{ps, e = <||>, m},
  ps = Reverse@Prime@Range@PrimePi@Max[2, FactorInteger[Numerator[r]][[All, 1]], FactorInteger[Denominator[r]][[All, 1]]];
  Do[m = IntegerExponent[Numerator[r], q] - IntegerExponent[Denominator[r], q] + Total[KeyValueMap[#2 IntegerExponent[#1 - 1, q] &, e]];
    If[m != 0, e[q] = m], {q, ps}]; e];
Print["coords[4/3] = ", coords[4/3], "  coords[20/9] = ", coords[20/9], "  coords[1/2] = ", coords[1/2]];
Print["roundtrip on 2000 random rationals: ", And @@ Table[With[{r = RandomInteger[{1, 10^4}]/RandomInteger[{1, 10^4}]}, Times @@ KeyValueMap[(#1/(#1 - 1))^#2 &, coords[r]] == r], 2000]];
(* 3. superparticular decompositions of 4/3 into three factors (Ptolemy-type tetrachords) *)
t = repSearch[4/3, 3, 1, True];
Print["4/3 as three superparticulars: ", Length[t], " lists: ", (#+1)/# & /@ t];
