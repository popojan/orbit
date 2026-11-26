(* Pre-registered run 5 (README section 11): g restricted to primes p > c N, actual vs null C *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
vars[n_] := {{"p>N/8", # > n/8 &}, {"p>N/6", # > n/6 &}, {"p>N/4", # > n/4 &}, {"p>N/3", # > n/3 &}, {"p>N/2", # > n/2 &}};
res = Table[With[{n = nr[[1]], reps = nr[[2]], name = v[[1]], keep = v[[2]]},
    Module[{pts = {#, gVar[#, keep]} & /@ Select[FareySequence[n], 0 < # < 1 &], act, nul},
     act = lineHistG[pts];
     With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
     nul = With[{n0 = n, h = Hash[name]}, ParallelTable[SeedRandom[Hash[{n0, r, h}]]; lineHistG[mk[]], {r, reps}, Method -> "FinestGrained"]];
     Print["N=", n, " ", name, ": levels ", Length@Union@pts[[All, 2]], " longest actual ", Max[0, Keys@act[[1]]],
      " null median ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]];
     <|"N" -> n, "variant" -> name, "levels" -> Length@Union@pts[[All, 2]], "actual" -> act, "null" -> nul|>]],
   {nr, {{60, 100}, {100, 50}}}, {v, vars[nr[[1]]]}];
Put[Flatten@res, FileNameJoin[{data, "run5-cutoffs.m"}]];
CloseKernels[];
