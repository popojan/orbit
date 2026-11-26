(* Pre-registered run 4 (README section 10): the lattice-meet chart (a, meet(a, 1 - a)), single kernel *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
res = Table[With[{n = nr[[1]], reps = nr[[2]]}, Module[{pts = {#, gMeet[#]} & /@ Select[FareySequence[n], 0 < # < 1 &], act, mk, nul},
     Print["N=", n, " Den meet | Den a: ", AllTrue[pts, Divisible[Denominator[#[[1]]], Denominator[#[[2]]]] &], " levels ", Length@Union@pts[[All, 2]]];
     act = lineHist[pts]; mk = nullCMaker[pts];
     nul = Table[SeedRandom[Hash[{"meet", n, r}]]; lineHist[mk[]], {r, reps}];
     Print["  longest generic actual ", Max[0, Keys@act[[1]]], " null median ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]];
     <|"N" -> n, "actual" -> act, "null" -> nul|>]], {nr, {{60, 100}, {100, 50}}}];
Put[res, FileNameJoin[{data, "run4-meet.m"}]];
