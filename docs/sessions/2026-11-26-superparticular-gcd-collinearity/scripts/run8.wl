(* Pre-registered run 8 (README section 15): sufficiency, single small primes added to {p > 13} *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
adds = {{}, {5}, {7}, {11}, {13}, {5, 7}, {5, 11}, "full"};
out = {};
Do[With[{n = nr[[1]], reps = nr[[2]], nk = nr[[3]], xs = x},
   Module[{keep = If[xs === "full", Function[p, p > 3], Function[p, p > 13 || MemberQ[xs, p]]], pts, act, nul, lv},
    If[Length@Kernels[] != nk, CloseKernels[]; LaunchKernels[nk]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]]];
    pts = {#, gVar[#, keep]} & /@ Select[FareySequence[n], 0 < # < 1 &]; lv = Length@Union@pts[[All, 2]];
    act = lineHistG[pts];
    With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
    nul = With[{n0 = n, h = Hash[xs]}, ParallelTable[SeedRandom[Hash[{n0, r, h}]]; lineHistG[mk[]], {r, reps}, Method -> "FinestGrained"]];
    Print["N=", n, " add=", xs, " levels ", lv, " longest ", Max[0, Keys@act[[1]]], " L0 ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]];
    AppendTo[out, <|"N" -> n, "X" -> xs, "levels" -> lv, "actual" -> act, "null" -> nul|>];
    Put[out, FileNameJoin[{data, "run8-sufficiency.m"}]]]],
 {nr, {{60, 80, 4}, {100, 40, 4}, {140, 30, 3}}}, {x, adds}];
CloseKernels[];
