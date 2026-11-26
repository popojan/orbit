(* Pre-registered run 6 (README section 12): single primes removed from {p > 3}, actual vs null C *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
vars = {{"p>3", # > 3 &}, {"p>3 no 5", # > 3 && # != 5 &}, {"p>3 no 7", # > 3 && # != 7 &}, {"p>3 no 11", # > 3 && # != 11 &}, {"p>3 no 13", # > 3 && # != 13 &}, {"p>13", # > 13 &}};
res = Table[With[{n = nr[[1]], reps = nr[[2]], name = v[[1]], keep = v[[2]]},
    Module[{pts = {#, gVar[#, keep]} & /@ Select[FareySequence[n], 0 < # < 1 &], act, nul},
     act = lineHistG[pts];
     With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
     nul = With[{n0 = n, h = Hash[name]}, ParallelTable[SeedRandom[Hash[{n0, r, h}]]; lineHistG[mk[]], {r, reps}, Method -> "FinestGrained"]];
     Print["N=", n, " ", name, ": levels ", Length@Union@pts[[All, 2]], " longest actual ", Max[0, Keys@act[[1]]],
      " null median ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]];
     <|"N" -> n, "variant" -> name, "levels" -> Length@Union@pts[[All, 2]], "actual" -> act, "null" -> nul|>]],
   {nr, {{60, 100}, {100, 50}}}, {v, vars}];
Put[Flatten@res, FileNameJoin[{data, "run6-removals.m"}]];
CloseKernels[];
