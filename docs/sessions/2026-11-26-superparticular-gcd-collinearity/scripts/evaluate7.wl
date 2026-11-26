(* Evaluate run 7 (README section 13): rho(X), H26-H28, additive vs pairwise fit of Delta(X) *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
runs = Get[FileNameJoin[{data, "run7-subsets.m"}]]; pool = {5, 7, 11, 13, 23};
L0[r_] := N@Median[Max[0, Keys@#] & /@ r["null"][[All, 1]]];
rho[r_] := Max[0, Keys@r["actual"][[1]]]/L0[r];
adm[r_] := L0[r]/r["levels"] <= 0.5;
Do[Module[{rs = Select[runs, #["N"] == n &], tab, r0, d, X, fitA, fitP, y, ssT, r2},
   tab = Association[#["X"] -> {rho[#], adm[#], #["levels"], Round[L0[#]/#["levels"], .01]} & /@ rs];
   r0 = tab[{}][[1]];
   Print["N=", n, "  rho(empty)=", Round[r0, .01]];
   Do[Print["  X=", x, " rho ", Round[tab[x][[1]], .01], " Delta ", Round[tab[x][[1]] - r0, .01], " levels ", tab[x][[3]], " L0/levels ", tab[x][[4]], If[tab[x][[2]], "", " (not admissible)"]], {x, Keys@tab}];
   y = (tab[#][[1]] - r0) & /@ Keys@tab; ssT = Total[(y - Mean[y])^2];
   X = Function[x, Join[{1}, Boole[MemberQ[x, #]] & /@ pool]] /@ Keys@tab;
   fitA = LeastSquares[N@X, y]; r2 = 1 - Total[(y - X . fitA)^2]/ssT;
   Print["  additive fit: main effects ", Thread[pool -> Round[Rest@fitA, .01]], "  R^2 ", Round[r2, .001]];
   X = Function[x, Join[{1}, Boole[MemberQ[x, #]] & /@ pool, Boole[SubsetQ[x, #]] & /@ Subsets[pool, {2}]]] /@ Keys@tab;
   fitP = LeastSquares[N@X, y];
   Print["  pairwise fit R^2 ", Round[1 - Total[(y - X . fitP)^2]/ssT, .001], "  interactions ", Thread[Subsets[pool, {2}] -> Round[fitP[[7 ;;]], .01]]];
   Print["  H26 rho(23) - rho(7) = ", Round[tab[{23}][[1]] - tab[{7}][[1]], .01],
    " | H27 Delta(5,11) - Delta(5) - Delta(11) = ", Round[(tab[{5, 11}][[1]] - r0) - (tab[{5}][[1]] - r0) - (tab[{11}][[1]] - r0), .01],
    " admissible ", And @@ (tab[#][[2]] & /@ {{}, {5}, {11}, {5, 11}}),
    " | H28 rho(all five) = ", Round[tab[pool][[1]], .01], " admissible ", tab[pool][[2]]]], {n, {60, 100}}];
