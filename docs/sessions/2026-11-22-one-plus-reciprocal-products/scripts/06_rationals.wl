Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1;
MinRep[q_?Positive] := First@SortBy[MinimalRep[q, "All" -> True], {Total@#, #} &];
qs = {1/2, 1/3, 2/3, 1/4, 3/4, 2/5, 3/5, 4/5, 2/7, 5/7, 15/7, 15/8};
Print[TableForm[Table[With[{ms = TimeConstrained[MinSumRep[q], 60, $Aborted], mr = TimeConstrained[MinRep[q], 60, $Aborted]},
   {q, mr, Total@mr, ms, Total@ms, repF[q + 1], If[MissingQ@primeOnlyRep[q + 1], "search", "prime-only"], rep[ms] == q}], {q, qs}],
  TableHeadings -> {None, {"q", "MinRep", "sum", "MinSumRep", "sum", "f(q+1)", "how", "ok"}}]];
(* share of reduced m/n in (1,2), n <= 30, that have a prime-only representation *)
fr = Select[Union@Flatten@Table[m/n, {n, 2, 30}, {m, n + 1, 2 n - 1}], # < 2 &];
Print["prime-only share in (1,2), n<=30: ", Count[fr, r_ /; ! MissingQ@primeOnlyRep[r]], " / ", Length[fr]];
