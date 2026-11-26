(* Evaluate the pre-registered criteria (README section 3) on data/nullC-N*.m *)
dir = DirectoryName[$InputFileName];
runs = Get /@ FileNames["nullC-N*.m", FileNameJoin[{DirectoryName[dir], "data"}]];
z[act_, nul_] := N[(act - Mean[nul])/StandardDeviation[nul]];
pLow[act_, nul_] := N[(1 + Count[nul, x_ /; x <= act])/(Length[nul] + 1)];
pHigh[act_, nul_] := N[(1 + Count[nul, x_ /; x >= act])/(Length[nul] + 1)];
Do[Module[{n = r["N"], a = r["actual"], nl = r["null"]},
   Print["N=", n, " R=", Length@nl];
   Do[With[{act = a[[1, i]], nul = nl[[All, 1, i]]},
     Print["  k>=", i + 2, " generic ", act, " null ", Round[N@Mean@nul, .1], " +- ", Round[N@StandardDeviation@nul, .1],
      " z=", Round[z[act, nul], .01], " pLow=", Round[pLow[act, nul], .001], " pHigh=", Round[pHigh[act, nul], .001],
      " rel=", Round[1 - act/N@Mean@nul, .001],
      " | all z=", Round[z[a[[2, i]], nl[[All, 2, i]]], .01]]], {i, Length@a[[1]]}];
   Print["  longest generic ", a[[3]], " null median ", N@Median@nl[[All, 3]], " null min ", Min@nl[[All, 3]], " max ", Max@nl[[All, 3]]]],
 {r, runs}];
