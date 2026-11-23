PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
greedyPell[d_, x1_] := Module[{p = 1, j = 0, a, lk, prec = 0, res = Missing[]},
  While[True,
    lk = (d + p^2)/(d - p^2);
    If[IntegerQ[lk] && lk > 1, res = lk; Break[]];
    prec = 30 + 2 IntegerLength[Denominator[p]];
    a = Max[1, Floor[1/(N[Sqrt[d], prec]/p - 1)] + 1];
    While[(1 + 1/a)^2 p^2 >= d, a++]; While[a > 1 && (1 + 1/(a - 1))^2 p^2 < d, a--];
    j++; If[a > x1^2, Break[]];
    p = p (1 + 1/a)];
  {res, j, prec}];
cfPell[d_] := Module[{cf = ContinuedFraction[Sqrt[d]], l, c},
  l = Length@Last@cf; c = Convergents[Join[{First@cf}, Flatten@ConstantArray[Last@cf, 2]], If[OddQ[l], 2 l, l]];
  Numerator@Last@c];
rate[d_] := With[{s = Floor[Sqrt[d]]}, N@Log10[(d + s^2)/(d - s^2) + Sqrt[((d + s^2)/(d - s^2))^2 - 1]]];
rows = Table[If[! SquareFreeQ[d] || IntegerQ@Sqrt[d], Nothing,
   Module[{tP, x1y1, tG, g, tC, xc},
    {tP, x1y1} = AbsoluteTiming[PellSolve[d]];
    {tG, g} = AbsoluteTiming[greedyPell[d, x1y1[[1]]]];
    {tC, xc} = AbsoluteTiming[cfPell[d]];
    {d, Length@Last@ContinuedFraction[Sqrt[d]], IntegerLength[x1y1[[1]]], ! MissingQ[g[[1]]], g[[2]], g[[3]], tP, tG, tC,
     xc == x1y1[[1]], g[[1]] === x1y1[[1]] || MissingQ[g[[1]]], N@Log2[Log10[x1y1[[1]] + 0.] / rate[d]]}]], {d, 2, 3000}];
Print["squarefree nonsquare D <= 3000: ", Length[rows], "; CF method agrees with PellSolve: ", AllTrue[rows, #[[10]] &],
  "; lock-in value is x1 whenever found: ", AllTrue[rows, #[[11]] &]];
bins = {{2, 500}, {500, 1000}, {1000, 2000}, {2000, 3001}};
Do[With[{s = Select[rows, b[[1]] <= #[[1]] < b[[2]] &]}, Print["C4 share of lock-in in ", b, ": ", Count[s, r_ /; r[[4]]], "/", Length[s], " = ", N[Count[s, r_ /; r[[4]]]/Length[s], 3]]], {b, bins}];
lk = Select[rows, #[[4]] &];
Print["locked D where the lock-in value is not x1: ", Select[rows, ! #[[11]] &][[All, {1, 2, 3}]], " {D, L, digits x1}"];
Print["C1 is structural: at lock-in P_j = (x1-1)/y1, so the greedy has resolved sqrt(D) to the size of y1."];
Print["C2 j - log2(log10 x1 / rate): ", KeySort@Counts@Round[lk[[All, 5]] - lk[[All, 12]]], "  (greedy steps minus doublings saved by Pell)"];
byDigits = GroupBy[rows, Min[#[[3]], 12] &];
Print["lock-in share by digits of x1 (12 = 12 or more): ", KeySort@Map[N[Count[#, r_ /; r[[4]]]/Length[#], 2] -> Length[#] &, byDigits]];
Print["largest x1 among locked: ", MaximalBy[lk, #[[3]] &][[1, {1, 2, 3}]], " {D, L, digits}; digits of x1 over all D: max ", Max[rows[[All, 3]]], ", median ", Median[rows[[All, 3]]]];
Print["times on locked D with x1 >= 10^9 (ms, median): greedy ", N[Median[1000 #[[All, 8]]], 3], ", PellSolve ", N[Median[1000 #[[All, 7]]], 3], ", CF ", N[Median[1000 #[[All, 9]]], 3], "; n = ", Length[#]] &@Select[lk, #[[3]] >= 10 &];
