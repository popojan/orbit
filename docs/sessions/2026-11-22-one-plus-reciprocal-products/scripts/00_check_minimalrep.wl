Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1;
b = Association[Rule @@@ Import[FileNameJoin[{DirectoryName[$InputFileName], "../data/b277608.txt"}], "Table"]];
{t, res} = AbsoluteTiming[Table[n -> Length@MinimalProductRep[n], {n, 2, 1000}]];
Print["N<=1000 vs A277608 b-file: mismatches = ", Select[res, b[First@#] =!= Last@# &], ", time ", t, " s"];
Print["roundtrip rep[MinimalRep[q]]==q, primes<200: ", And @@ Table[rep[MinimalRep[p]] == p, {p, Prime@Range[46]}]];
Print["Jan's table: ", Table[{Prime@k, MinimalRep[Prime@k]}, {k, 10}]];
Print["rational q=5/7: ", MinimalRep[5/7], "  all for q=22: ", MinimalRep[22, "All" -> True]];
Print["timing MinimalRep[7602] (excess 5): ", AbsoluteTiming[MinimalRep[7602]]];
