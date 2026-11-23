Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1;
t = Table[rep[Join[MinSumRep[2^p], MinSumRep[2^q]]]/2^Min[p, q] == 2^Max[p, q] + 2^Abs[p - q] + 1, {p, 1, 25}, {q, 1, 25}];
Print["remainder == 2^max + 2^|p-q| + 1 for all 1<=p,q<=25: ", And @@ Flatten[t]];
Print["rep[A ~Join~ B] == x + y + x y for random lists: ", And @@ Table[With[{A = RandomInteger[{1, 50}, RandomInteger[{1, 5}]], B = RandomInteger[{1, 50}, RandomInteger[{1, 5}]]},
   rep[Join[A, B]] == rep[A] + rep[B] + rep[A] rep[B]], 1000]];
Print["union of min-sum reps = min-sum rep of the product: ", And @@ Flatten@Table[Sort@Join[MinSumRep[2^p], MinSumRep[2^q]] == MinSumRep[2^p + 2^q + 2^(p + q)], {p, 1, 12}, {q, 1, 12}]];
