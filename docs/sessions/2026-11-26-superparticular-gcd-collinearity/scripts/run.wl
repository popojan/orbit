(* Pre-registered run (README section 3): actual vs null C line counts, 4 parallel kernels *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}]; Quiet@CreateDirectory[data];
LaunchKernels[4];
ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
kmax = 8;
plan = {{30, 200}, {40, 200}, {50, 200}, {60, 200}, {80, 200}, {100, 100}, {120, 100}};
Do[Module[{n = nr[[1]], reps = nr[[2]], pts, act, nul, t},
   pts = fareyPoints[n]; act = lineStats[pts, kmax];
   With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
   t = First@AbsoluteTiming[nul = ParallelTable[SeedRandom[1000 n + r]; lineStats[mk[], kmax], {r, reps}, Method -> "FinestGrained"]];
   Put[<|"N" -> n, "points" -> Length@pts, "k" -> Range[3, kmax], "actual" -> act, "null" -> nul|>,
    FileNameJoin[{data, "nullC-N" <> IntegerString[n, 10, 3] <> ".m"}]];
   Print["N=", n, " pts=", Length@pts, " reps=", reps, " (", Round[t], " s)"];
   Print["  generic actual ", act[[1]], "  null mean ", Round[N@Mean@nul[[All, 1]], .1], "  sd ", Round[N@StandardDeviation@nul[[All, 1]], .1]];
   Print["  all     actual ", act[[2]], "  null mean ", Round[N@Mean@nul[[All, 2]], .1], "  sd ", Round[N@StandardDeviation@nul[[All, 2]], .1]];
   Print["  longest generic actual ", act[[3]], "  null median ", N@Median@nul[[All, 3]]]],
 {nr, plan}];
CloseKernels[];
