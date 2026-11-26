(* Pre-registered run 12 (README section 20): nulls that keep k mod m, against size-matched random groups *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
out = {};
Do[With[{n = nr[[1]], reps = nr[[2]], m = mm, mode = md},
   Module[{pts = fareyPoints[n], act, nul, mk},
    act = lineHistG[pts]; mk = nullResidueMaker[pts, m, mode];
    With[{f = mk}, ParallelEvaluate[mk3 = f]];
    nul = With[{h = Hash[{n, m, mode}]}, ParallelTable[SeedRandom[Hash[{h, r}]]; lineHistG[mk3[]], {r, reps}, Method -> "FinestGrained"]];
    Print["N=", n, " m=", m, " ", mode, ": longest ", Max[0, Keys@act[[1]]], " L0 ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]],
     " rho ", Round[Max[0, Keys@act[[1]]]/N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]], .01]];
    AppendTo[out, <|"N" -> n, "m" -> m, "mode" -> mode, "actual" -> act, "null" -> nul|>];
    Put[out, FileNameJoin[{data, "run12-residue.m"}]]]],
 {nr, {{60, 80}, {100, 40}}}, {mm, {1, 2, 4, 6, 12, 30}}, {md, {"residue", "matched"}}];
CloseKernels[];
