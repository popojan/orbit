Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1;
bf = Association@Map[
    With[{n = ToExpression@First@StringSplit[#], l = First@StringCases[#, "global minsum [(" ~~ Shortest[x__] ~~ ")]" :> x]},
      n -> ToExpression["{" <> StringTrim[l, ","] <> "}"]] &,
    ReadList[FileNameJoin[{DirectoryName[$InputFileName], "../data/02_output.txt"}], String]];
Print["vs brute force N<=40, mismatches: ", Select[Keys[bf], MinSumProductRep[#] =!= bf[#] &]];
Print["roundtrip rep[MinSumRep[q]] == q, q<=5000: ", And @@ Table[rep[MinSumRep[q]] == q, {q, 5000}]];
Print["all a+1 prime, q<=5000: ", And @@ Table[AllTrue[MinSumRep[q] + 1, PrimeQ], {q, 5000}]];
Print["last == (largest prime factor of q+1) - 1, q<=5000: ", And @@ Table[Last@MinSumRep[q] == FactorInteger[q + 1][[-1, 1]] - 1, {q, 5000}]];
Print["MinSumRep[32] = ", MinSumRep[32], "   MinSumRep[10^20] length ", Length@MinSumRep[10^20], ", time ", First@AbsoluteTiming[MinSumRep[10^20 + 7]]];
