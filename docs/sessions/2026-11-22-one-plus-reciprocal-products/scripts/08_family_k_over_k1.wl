Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
MinRep[q_?Positive] := First@SortBy[MinimalRep[q, "All" -> True], {Total@#, #} &];
msub[a_, b_] := Module[{c = Counts[a] , d = Counts[b]},
  If[AllTrue[Keys[d], Lookup[c, #, 0] >= d[#] &],
    Sort@Flatten[KeyValueMap[ConstantArray[#1, #2] &, Select[Merge[{c, -d}, Total], # > 0 &]]], Missing[]]];
rows = Table[With[{q = k/(k + 1)}, With[{ms = TimeConstrained[MinSumRep[q], 60, $Aborted], d = msub[MinSumRep[2 k], MinSumRep[k]]},
  {k, q + 1, MinRep[q], ms, MinSumRep[2 k], MinSumRep[k], d, If[MissingQ[d], "-", d === ms]}]], {k, 1, 20}];
Print[TableForm[rows, TableHeadings -> {None, {"k", "q+1", "MinRep", "MinSumRep", "MSR[2k]", "MSR[k]", "MSR[2k]\\MSR[k]", "equal"}}]];
Print["containment for k<=2000: ", Select[Range[2000], ! MissingQ@msub[MinSumRep[2 #], MinSumRep[#]] &]];
