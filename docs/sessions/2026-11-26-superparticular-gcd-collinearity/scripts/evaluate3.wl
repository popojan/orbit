(* Evaluate runs 3 and 4 (README sections 9, 10): rho, evaluable, crossover k*, sign pattern *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
cumD[h_, k_] := Total[Join[{0}, Select[Normal@h, #[[1]] >= k &][[All, 2]]]];
report[label_, n_, levels_, act_, nul_] := Module[{ha = act[[1]], hn = nul[[All, 1]], L0, la, km, da, dn, ks, kstar, pat},
  L0 = N@Median[Max[0, Keys@#] & /@ hn]; la = Max[0, Keys@ha]; km = Max[3, Max[Max[0, Keys@#] & /@ hn]];
  da = Table[cumD[ha, k], {k, 3, km}]; dn = Table[N@Mean[cumD[#, k] & /@ hn], {k, 3, km}];
  ks = Pick[Range[3, km], UnitStep[dn - 1], 1];
  kstar = SelectFirst[Range[3, km], Function[k, AllTrue[Select[ks, # >= k &], da[[# - 2]] < dn[[# - 2]] &]], Missing[]];
  pat = StringJoin[If[dn[[# - 2]] < 1, ".", Which[da[[# - 2]] > dn[[# - 2]], "+", da[[# - 2]] < dn[[# - 2]], "-", True, "="]] & /@ Range[3, Min[km, 30]]];
  Print[label, " N=", n, " levels ", levels, " evaluable ", L0 <= 0.75 levels, " | longest ", la, " L0 ", L0, " rho ", Round[la/L0, .01],
   " | k* ", kstar, " u* ", If[MissingQ[kstar], "-", Round[kstar/L0, .01]], " | pattern ", pat]];
If[FileExistsQ[#], Do[report[r["variant"], r["N"], r["levels"], r["actual"], r["null"]], {r, Get[#]}]] &@FileNameJoin[{data, "run3-variants.m"}];
(* run 4 did not store the level counts; they are printed in its log: 256 (N = 60), 598 (N = 100) *)
meetLevels = <|60 -> 256, 100 -> 598|>;
If[FileExistsQ[#], Do[report["meet", r["N"], meetLevels[r["N"]], r["actual"], r["null"]], {r, Get[#]}]] &@FileNameJoin[{data, "run4-meet.m"}];
