PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* Does the greedy Cantor expansion of sqrt(D) become Chebyshev (a_{k+1} = 2 a_k^2 - 1)? *)
Do[With[{c = CantorProductExpansion[Sqrt[d], 9]},
  Print["D=", d, ": ", Short[c, 4]];
  Print["   a_{k+1} == 2 a_k^2 - 1 at k = ", Flatten@Position[MapThread[#2 == 2 #1^2 - 1 &, {Most[c], Rest[c]}], True],
   ";  Pell x = ", PellSolve[d][[1]]]], {d, {2, 3, 5, 7, 13, 61}}];
(* Jan's example: SuperparticularSqrt[13, 10] *)
iv = SuperparticularSqrt[13, 10];
Print["SuperparticularSqrt[13,10]: correct digits of lower end ", N[-Log10[Sqrt[13] - Min[iv]], 10],
  "; width ", N[Log10[Max[iv] - Min[iv]], 10], "; predicted 2^10 log10(x+sqrt(x^2-1)), x=7/6: ", N[2^10 Log10[7/6 + Sqrt[13]/6], 6]];
Print["N[iv - Sqrt[13]] = ", N[iv - Sqrt[13]]];
