(* Pre-registered run 11 (README section 19): conditional versus size-matched shuffles of the 2- and 3-coordinates *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
draws = 6;
Do[With[{half = Select[FareySequence[n], 0 < # < 1/2 &]}, Print["N=", n, ": share of a < 1/2 with a common coordinate p >= 5: ", Round[N@Count[commonCoords /@ half, c_ /; Length@KeySelect[c, # >= 5 &] > 0]/Length@half, .01]]], {n, {60, 100}}];
out = {};
Do[With[{n = nr[[1]], reps = nr[[2]], P = v[[2]], name = v[[1]]},
   Module[{sh = If[name === "uncond", coordShuffleMaker[n, P], coordStrataMaker[n, P, name]], res},
    res = Table[SeedRandom[Hash[{"shuffle", n, name, d}]];
      Module[{pts = sh[], act, nul, mk},
       act = lineHistG[pts]; mk = nullCMaker[pts];
       With[{m = mk}, ParallelEvaluate[mk2 = m]];
       nul = With[{h = Hash[{n, name, d}]}, ParallelTable[SeedRandom[Hash[{h, r}]]; lineHistG[mk2[]], {r, reps}, Method -> "FinestGrained"]];
       <|"levels" -> Length@Union@pts[[All, 2]], "longest" -> Max[0, Keys@act[[1]]], "L0" -> N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]|>], {d, draws}];
    Print["N=", n, " shuffle ", name, ": rho per draw ", Round[#["longest"]/#["L0"], .01] & /@ res, " mean ", Round[Mean[#["longest"]/#["L0"] & /@ res], .01],
     " levels ", #["levels"] & /@ res];
    AppendTo[out, <|"N" -> n, "variant" -> name, "P" -> P, "draws" -> res|>];
    Put[out, FileNameJoin[{data, "run11-conditional.m"}]]]],
 {nr, {{60, 40}, {100, 20}}},
 {v, {{"none", {}}, {"uncond", {2, 3}}, {"conditional", {2, 3}}, {"matched", {2, 3}}}}];
CloseKernels[];
