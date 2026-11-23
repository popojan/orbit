PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
sr[r_, sv_] := SuperparticularRepresentation[r, Method -> "MinimalSum", "Solver" -> sv];
set = Select[Union@Join[Flatten@Table[m/n, {n, 2, 24}, {m, n + 1, 4 n - 1}], 1 + Rest@FareySequence[30]], ! IntegerQ[#] &];
SeedRandom[1123]; sample = RandomSample[set, 250];
Print["H1: Hybrid = ILP = Chain (sums) on 250: ", AllTrue[sample, Total[sr[#, "Hybrid"]] == Total[sr[#, "ILP"]] == Total[sr[#, "Chain"]] &]];
tab = Table[k + 31/61, {k, 1, 10}];
Do[Print["H2 Jan's table, ", sv, ": ", Round[First@AbsoluteTiming[sr[#, sv] & /@ tab], 0.001], " s"], {sv, {"ILP", "Chain", "Hybrid"}}];
Do[Print["H2 ", r, ": ", Table[sv -> Round[First@AbsoluteTiming[sr[r, sv]], 0.001], {sv, {"ILP", "Chain", "Hybrid"}}]], {r, {1001/997, 10007/9973, 123457/98765}}];
