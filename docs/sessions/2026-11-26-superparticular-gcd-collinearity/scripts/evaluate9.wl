(* Evaluate run 9 (README section 17): H33, H34 *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
runs = Get[FileNameJoin[{data, "run9-dose.m"}]];
L0[r_] := N@Median[Max[0, Keys@#] & /@ r["null"][[All, 1]]];
rows = {#["X"], #["sumV"], N[Max[0, Keys@#["actual"][[1]]]/L0[#]], #["levels"], L0[#]/#["levels"] <= 0.5} & /@ runs;
Do[Print[Round[r[[2]], .001], " rho ", Round[r[[3]], .01], " levels ", r[[4]], If[r[[5]], "", " (n. a.)"], "  X=", r[[1]]], {r, SortBy[rows, #[[2]] &]}];
ad = Select[rows, #[[5]] &];
pc[x_, y_, z_] := With[{rxy = Correlation[x, y], rxz = Correlation[x, z], ryz = Correlation[y, z]}, (rxy - rxz ryz)/Sqrt[(1 - rxz^2) (1 - ryz^2)]];
Print["admissible ", Length@ad, " of ", Length@rows];
Print["H33 Spearman(rho, sumV) = ", Round[SpearmanRho[ad[[All, 2]], ad[[All, 3]]], .01], "  (all variants: ", Round[SpearmanRho[rows[[All, 2]], rows[[All, 3]]], .01], ")"];
Print["H34 partial corr(rho, sumV | log levels) = ", Round[pc[ad[[All, 3]], ad[[All, 2]], N@Log@ad[[All, 4]]], .01],
  "   partial corr(rho, log levels | sumV) = ", Round[pc[ad[[All, 3]], N@Log@ad[[All, 4]], ad[[All, 2]]], .01], "   corr(sumV, log levels) = ", Round[Correlation[ad[[All, 2]], N@Log@ad[[All, 4]]], .01]];
