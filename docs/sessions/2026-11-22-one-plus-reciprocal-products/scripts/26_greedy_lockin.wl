PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* greedy Cantor digits of sqrt(d), exact: a is the least integer with (1+1/a)^2 P^2 < d *)
nextDigit[d_, p_] := Module[{a = Max[1, Floor[1/(N[Sqrt[d]/p, 60 + 3 IntegerLength[Denominator[p]]] - 1)] + 1]},
  While[(1 + 1/a)^2 p^2 >= d, a++];
  While[a > 1 && (1 + 1/(a - 1))^2 p^2 < d, a--];
  a];
lockIn[d_, maxDigits_] := Module[{p = 1, j = 0, a, lk, out = Missing[]},
  While[True,
    lk = (d + p^2)/(d - p^2);
    If[IntegerQ[lk] && lk > 1, out = {j, lk}; Break[]];
    a = nextDigit[d, p]; j++;
    If[IntegerLength[a] > maxDigits, Break[]];
    p = p (1 + 1/a)];
  out];
rows = Table[If[IntegerQ@Sqrt[d], Nothing,
   Module[{lk = lockIn[d, 4000], x1 = PellSolve[d][[1]], per = Length@Last@ContinuedFraction[Sqrt[d]], n},
    If[MissingQ[lk], {d, per, Missing[], Missing[], N@Log10[x1]},
     n = Round[ArcCosh[N[lk[[2]], 50]]/ArcCosh[N[x1, 50]]];
     If[ChebyshevT[n, x1] =!= lk[[2]], n = "?"];
     {d, per, lk[[1]], n, N@Log10[x1]}]]], {d, 2, 200}];
fails = Select[rows, MissingQ[#[[3]]] &];
ok = Select[rows, ! MissingQ[#[[3]]] &];
Print["nonsquare D <= 200: ", Length[rows], "; lock-in found: ", Length[ok], "; none (terms up to 10^4000): ", Length[fails]];
Print["D without lock-in: ", fails[[All, 1]]];
Print["   their period lengths: ", fails[[All, 2]], "  (odd = negative Pell solvable: ", Count[fails[[All, 2]], _?OddQ], ")"];
Print["   period lengths of D with lock-in: odd ", Count[ok[[All, 2]], _?OddQ], ", even ", Count[ok[[All, 2]], _?EvenQ]];
Print["power n of the lock-in Pell solution: ", Counts[ok[[All, 4]]]];
Print["lock-in step j vs period L: ", Counts[ok[[All, 3]]], "; corr(j, L) = ", N@Correlation[ok[[All, 3]], ok[[All, 2]]],
  "; corr(j, log2 log10 x1) = ", N@Correlation[ok[[All, 3]], Log2[ok[[All, 5]] + 1]]];
Print["examples {D, L, j, n, log10 x1}: ", Take[SortBy[ok, -#[[2]] &], 6]];
q = Select[ok, #[[4]] === "?" &][[All, 1]];
Print["D with '?' (lock-in not a power of PellSolve[D]): ", q, "; all non-squarefree: ", AllTrue[q, ! SquareFreeQ[#] &]];
sf = Select[rows, SquareFreeQ[First[#]] &];
Print["squarefree D <= 200: ", Length[sf], ", lock-in ", Count[sf, r_ /; ! MissingQ[r[[3]]]], ", powers n among them: ",
  Counts[Select[sf, ! MissingQ[#[[3]]] &][[All, 4]]]];
