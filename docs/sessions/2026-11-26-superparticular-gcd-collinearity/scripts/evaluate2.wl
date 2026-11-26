(* Evaluate H6-H8 (README section 5) on data/hist-N*.m *)
dir = DirectoryName[$InputFileName];
runs = Get /@ FileNames["hist-N*.m", FileNameJoin[{DirectoryName[dir], "data"}]];
cum[h_, k_] := Total@Select[Normal@h, #[[1]] >= k &][[All, 2]] /. Total[{}] -> 0;
cumD[h_, k_] := Total[Join[{0}, Select[Normal@h, #[[1]] >= k &][[All, 2]]]];
Do[Module[{n = r["N"], ha = r["actual"][[1]], hn = r["null"][[All, 1]], L0, la, km, da, dn, sd, ks, kstar},
   L0 = N@Median[Max@*Keys /@ hn]; la = Max@Keys@ha; km = Max[Max@*Keys /@ hn];
   da = Table[cumD[ha, k], {k, 3, km}]; dn = Table[N@Mean[cumD[#, k] & /@ hn], {k, 3, km}];
   sd = Table[N@StandardDeviation[cumD[#, k] & /@ hn], {k, 3, km}];
   ks = Pick[Range[3, km], UnitStep[dn - 1], 1];
   kstar = SelectFirst[Range[3, km], Function[k, AllTrue[Select[ks, # >= k &], da[[# - 2]] < dn[[# - 2]] &]]];
   Print["N=", n, " L0=", L0, " longest actual ", la, " ratio ", Round[la/L0, .001], " | k*=", kstar, " u*=", Round[kstar/L0, .001],
    " | rel D4 ", Round[1 - da[[2]]/dn[[2]], .001], " (z ", Round[(da[[2]] - dn[[2]])/sd[[2]], .1], ")"];
   Print["   sign of (actual - null) for k=3..", Min[km, 30], ": ", StringJoin[If[dn[[# - 2]] < 1, ".", If[da[[# - 2]] > dn[[# - 2]], "+", "-"]] & /@ Range[3, Min[km, 30]]]];
   Print["   rel by u-bin {u, 1-act/null}: ", Table[With[{k = Max[3, Round[u L0]]}, If[k <= km && dn[[k - 2]] >= 1, {u, Round[1 - da[[k - 2]]/dn[[k - 2]], .01]}, Nothing]], {u, 0.1, 0.8, 0.1}]]],
 {r, runs}];
