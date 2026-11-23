Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
MinRep[q_?Positive] := First@SortBy[MinimalRep[q, "All" -> True], {Total@#, #} &];
Do[With[{fs = Rest@FareySequence[n]},
  With[{mr = MinRep /@ fs, ms = MinSumRep /@ fs},
   Print[n, ": max length MinRep ", Max[Length /@ mr], ", MinSumRep ", Max[Length /@ ms],
    "; MinSumRep of length > 3: ", Pick[fs, Length /@ ms, _?(# > 3 &)],
    "; prime-only ", Count[fs, q_ /; ! MissingQ@primeOnlyRep[q + 1]], "/", Length[fs]]]], {n, 10, 14}];
Print["MinSumRep[7/12] = ", MinSumRep[7/12], "   MinRep[7/12] = ", MinRep[7/12]];
