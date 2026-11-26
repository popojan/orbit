(* Pre-registered run 2 (README section 5): full line-length histograms, actual vs null C *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}]; Quiet@CreateDirectory[data];
plan = {{40, 200, 4}, {50, 200, 4}, {60, 200, 4}, {80, 200, 4}, {100, 100, 4}, {120, 100, 4}, {140, 100, 2}};
Do[Module[{n = pl[[1]], reps = pl[[2]], nk = pl[[3]], pts, act, nul, t},
   If[Length@Kernels[] != nk, CloseKernels[]; LaunchKernels[nk]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]]];
   pts = fareyPoints[n]; act = lineHist[pts];
   With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
   (* With injects n: run 1 left it unevaluated on the subkernels *)
   t = First@AbsoluteTiming[nul = With[{n0 = n}, ParallelTable[SeedRandom[1000 n0 + r]; lineHist[mk[]], {r, reps}, Method -> "FinestGrained"]]];
   Put[<|"N" -> n, "points" -> Length@pts, "actual" -> act, "null" -> nul|>,
    FileNameJoin[{data, "hist-N" <> IntegerString[n, 10, 3] <> ".m"}]];
   Print["N=", n, " pts=", Length@pts, " reps=", reps, " (", Round[t], " s) longest generic actual ", Max@Keys@act[[1]],
    " null median ", N@Median[Max@*Keys /@ nul[[All, 1]]]]],
 {pl, plan}];
CloseKernels[];
