(* Evaluate run 8 (README section 15) *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
runs = Get[FileNameJoin[{data, "run8-sufficiency.m"}]];
L0[r_] := N@Median[Max[0, Keys@#] & /@ r["null"][[All, 1]]];
Do[With[{n = r["N"]}, Print["N=", n, " add=", r["X"], " levels ", r["levels"], " L0/levels ", Round[L0[r]/r["levels"], .01],
    If[L0[r]/r["levels"] <= 0.5, "", " (not admissible)"], " longest ", Max[0, Keys@r["actual"][[1]]], " L0 ", L0[r],
    " rho ", Round[Max[0, Keys@r["actual"][[1]]]/L0[r], .01]]], {r, runs}];
