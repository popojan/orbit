PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
(* Pell-free start: sqrt(D) = (p/q) sqrt((x+1)/(x-1)) with x = (D q^2 + p^2)/(D q^2 - p^2), p/q < sqrt(D).
   SuperparticularSqrt[{x, y}, k] brackets sqrt((x^2-1)/y^2); with y = (x-1) q/p it brackets sqrt(D). *)
cutFrom[d_, p_, q_, k_] := With[{x = (d q^2 + p^2)/(d q^2 - p^2)}, SuperparticularSqrt[{x, (x - 1) q/p}, k]];
Do[With[{p = pq[[1]], q = pq[[2]]}, With[{x = (13 q^2 + p^2)/(13 q^2 - p^2), iv = cutFrom[13, pq[[1]], pq[[2]], 15]},
  Print["p/q = ", p/q, "  x = ", x, "  digits/factor rate log10(x+sqrt(x^2-1)) = ", N[Log10[x + Sqrt[x^2 - 1]], 4],
   "  k=15: digits ", Round@N[-Log10[Max[iv] - Min[iv]]], ", den digits ", IntegerLength@Denominator@Min[iv],
   ", lo^2<13<hi^2 ", Min[iv]^2 < 13 < Max[iv]^2]]], {pq, {{1, 1}, {3, 1}, {7, 2}, {18, 5}}}];
