(* Pre-registered run 7 (README section 13): all subsets X of {5, 7, 11, 13, 23} removed from {p > 3} *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
pool = {5, 7, 11, 13, 23};
out = {};
Do[With[{n = nr[[1]], reps = nr[[2]], xs = x},
   Module[{keep = Function[p, p > 3 && ! MemberQ[xs, p]], pts, act, nul, lv},
    pts = {#, gVar[#, keep]} & /@ Select[FareySequence[n], 0 < # < 1 &]; lv = Length@Union@pts[[All, 2]];
    act = lineHistG[pts];
    With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
    nul = With[{n0 = n, h = Hash[xs]}, ParallelTable[SeedRandom[Hash[{n0, r, h}]]; lineHistG[mk[]], {r, reps}, Method -> "FinestGrained"]];
    Print["N=", n, " X=", xs, " levels ", lv, " longest ", Max[0, Keys@act[[1]]], " L0 ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]];
    AppendTo[out, <|"N" -> n, "X" -> xs, "levels" -> lv, "actual" -> act, "null" -> nul|>];
    Put[out, FileNameJoin[{data, "run7-subsets.m"}]]]],
 {nr, {{60, 80}, {100, 40}}}, {x, Subsets[pool]}];
CloseKernels[];
