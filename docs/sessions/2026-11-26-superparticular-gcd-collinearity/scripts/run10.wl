(* Pre-registered run 10 (README section 18): coordinate shuffles inside denominator classes *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
draws = 4;
out = {};
Do[With[{n = nr[[1]], reps = nr[[2]], P = v[[2]], name = v[[1]]},
   Module[{sh = coordShuffleMaker[n, P], res},
    res = Table[SeedRandom[Hash[{"shuffle", n, name, d}]];
      Module[{pts = sh[], act, nul, mk},
       act = lineHistG[pts]; mk = nullCMaker[pts];
       With[{m = mk}, ParallelEvaluate[mk2 = m]];
       nul = With[{h = Hash[{n, name, d}]}, ParallelTable[SeedRandom[Hash[{h, r}]]; lineHistG[mk2[]], {r, reps}, Method -> "FinestGrained"]];
       <|"levels" -> Length@Union@pts[[All, 2]], "longest" -> Max[0, Keys@act[[1]]], "L0" -> N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]|>], {d, draws}];
    Print["N=", n, " shuffle ", name, ": rho per draw ", Round[#["longest"]/#["L0"], .01] & /@ res, " mean ", Round[Mean[#["longest"]/#["L0"] & /@ res], .01],
     " levels ", #["levels"] & /@ res];
    AppendTo[out, <|"N" -> n, "variant" -> name, "P" -> P, "draws" -> res|>];
    Put[out, FileNameJoin[{data, "run10-shuffles.m"}]]]],
 {nr, {{60, 40}, {100, 20}}},
 {v, {{"none", {}}, {"2", {2}}, {"3", {3}}, {"2,3", {2, 3}}, {"5", {5}}, {"7", {7}}, {"11", {11}}, {"p>=5", Select[Prime@Range@30, # >= 5 &]}}}];
CloseKernels[];
