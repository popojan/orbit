(* Pre-registered run 9 (README section 17): out-of-sample dose-response at N = 80 *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
data = FileNameJoin[{DirectoryName[dir], "data"}];
n = 80; reps = 60; pool = Select[Prime@Range@20, 5 <= # <= n/2 &];
cp[a_, p_] := With[{u = Lookup[co[a], p, 0], v = Lookup[co[1 - a], p, 0]}, If[u v > 0, Sign[u] Min[Abs[u], Abs[v]], 0]];
cls = Select[GatherBy[Select[FareySequence[n], 0 < # < 1 &], Denominator], Length@# > 1 &];
V = Association@Table[p -> N[Total[(Length[#] Variance[N[cp[#1, p] & /@ #]]) & /@ cls]/Total[Length /@ cls]], {p, pool}];
Print["V at N=80: ", Round[V, .001]];
(* removed sets: empty, all of the pool, and 24 random subsets, fixed seed *)
SeedRandom[20261126]; xs = Join[{{}, pool}, DeleteDuplicates@Table[Sort@RandomSample[pool, RandomInteger[{1, Length@pool - 1}]], {24}]];
LaunchKernels[4]; ParallelEvaluate[Get[FileNameJoin[{dir, "collinear.wl"}]]];
out = {};
Do[Module[{keep = Function[p, p > 3 && ! MemberQ[x, p]], pts, act, nul, lv, sv},
   sv = Total@KeyValueMap[If[! MemberQ[x, #1], #2, 0] &, V];
   pts = {#, gVar[#, keep]} & /@ Select[FareySequence[n], 0 < # < 1 &]; lv = Length@Union@pts[[All, 2]];
   act = lineHistG[pts];
   With[{p = pts}, ParallelEvaluate[mk = nullCMaker[p]]];
   nul = With[{h = Hash[x]}, ParallelTable[SeedRandom[Hash[{n, r, h}]]; lineHistG[mk[]], {r, reps}, Method -> "FinestGrained"]];
   Print["X=", x, " sumV ", Round[sv, .001], " levels ", lv, " longest ", Max[0, Keys@act[[1]]], " L0 ", N@Median[Max[0, Keys@#] & /@ nul[[All, 1]]]];
   AppendTo[out, <|"N" -> n, "X" -> x, "sumV" -> sv, "levels" -> lv, "actual" -> act, "null" -> nul|>];
   Put[out, FileNameJoin[{data, "run9-dose.m"}]]], {x, xs}];
CloseKernels[];
