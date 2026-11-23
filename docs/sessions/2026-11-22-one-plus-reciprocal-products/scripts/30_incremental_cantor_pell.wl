PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
greedyDigit[d_, p_] := Module[{a = Max[1, Floor[1/(N[Sqrt[d], 40 + 2 IntegerLength[Denominator[p]]]/p - 1)] + 1]},
  While[(1 + 1/a)^2 p^2 >= d, a++]; While[a > 1 && (1 + 1/(a - 1))^2 p^2 < d, a--]; a];
incremental[d_] := Module[{p = 1, j = 0, hit = Missing[]},
  While[MissingQ[hit] && j < 40,
    p = p (1 + 1/greedyDigit[d, p]); j++;
    hit = SelectFirst[Convergents[p], Numerator[#]^2 - d Denominator[#]^2 == 1 &, Missing[]]];
  {j, Numerator[hit]}];
rows = Table[If[! SquareFreeQ[d] || IntegerQ@Sqrt[d], Nothing,
   Module[{x1, y1, inc, reg},
    {x1, y1} = PellSolve[d]; inc = incremental[d]; reg = N@Log[x1 + y1 Sqrt[d]];
    {d, inc[[1]], inc[[2]] == x1, reg, N@Log2[reg], Ceiling@N@Log2[Sqrt[d] Log[d]]}]], {d, 2, 3000}];
Print["squarefree D <= 3000: ", Length[rows], "; incremental method returns x1: ", Count[rows, r_ /; r[[3]]], "/", Length[rows]];
Print["J1 j* - log2 R: ", KeySort@Counts@Round[rows[[All, 2]] - rows[[All, 5]]], "; corr(j*, log2 R) = ", N@Correlation[rows[[All, 2]], rows[[All, 5]]]];
Print["   j* by D-range: ", Map[{#[[1]], MinMax@Select[rows, Function[r, #[[1]] <= r[[1]] < #[[2]]]][[All, 2]]} &, {{2, 100}, {100, 1000}, {1000, 3001}}]];
Print["J2 bound - j* with bound = Ceiling[log2(sqrt(D) ln D)]: ", KeySort@Counts[rows[[All, 6]] - rows[[All, 2]]]];
Print["   largest overshoot at D = ", MaximalBy[rows, #[[6]] - #[[2]] &][[1 ;; UpTo[6], {1, 2, 4}]], " {D, j*, R}"];
big = TakeLargestBy[rows, #[[4]] &, 5];
Do[With[{d = r[[1]]}, Module[{tI, tP, tC},
   tI = First@AbsoluteTiming[Do[incremental[d], {5}]]/5; tP = First@AbsoluteTiming[Do[PellSolve[d], {5}]]/5;
   tC = First@AbsoluteTiming[Do[Numerator@Last@Convergents[Sqrt[d], 2 Length@Last@ContinuedFraction[Sqrt[d]]], {5}]]/5;
   Print["J3 D=", d, " R=", NumberForm[r[[4]], 4], " j*=", r[[2]], ": incremental ", NumberForm[1000 tI, 3], " ms, PellSolve ", NumberForm[1000 tP, 3], " ms, exact CF ", NumberForm[1000 tC, 3], " ms"]]], {r, big}];
