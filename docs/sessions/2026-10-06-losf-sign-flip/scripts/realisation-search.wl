Q[n_, r2_] := 2 ((r2 - n)/(n - 1))^2 - r2;
ms = {-2, -3/2, -1, -1/2, 1/2, 1, 3/2, 2};
ns = Select[DeleteDuplicates@Flatten@Table[If[a d - b c != 0, Together[(a x + b)/(c x + d)], Nothing],
   {a, -3, 3}, {b, -3, 3}, {c, -3, 3}, {d, -3, 3}], # =!= 1 &];
targets = {{"losf(-x)", 2 x^2 - 3 x + 2}, {"losf(x)", 2 x^2 + 3 x + 2},
   {"(1+x^2)/2", (1 + x^2)/2}, {"1+x^2", 1 + x^2}, {"2(1+x^2)", 2 (1 + x^2)}, {"4(1+x^2)", 4 (1 + x^2)}};
hits = {};
Do[q = Together[Q[n, n^(2 m)]];
  Do[If[Together[q - tg[[2]]] === 0, AppendTo[hits, {tg[[1]], n, m}]], {tg, targets}], {n, ns}, {m, ms}];
realSet[n_] := Reduce[n > 0 && n != 1 && x > 0, x, Reals];
Do[Print[h[[1]], "  n=", h[[2]], "  m=", h[[3]], "  r^2=", Together[h[[2]]^(2 h[[3]])],
   "  real for x>0 on: ", realSet[h[[2]]]], {h, hits}];
Print["total hits: ", Length[hits]];
(* along m=-1/2: Q = losf(1/n) *)
Print["Q(n,-1/2) - losf(1/n): ", Together[Q[n, 1/n] - (2 + 3/n + 2/n^2)]];
Print["losf(-x) - losf(x-3/2): ", Expand[(2 x^2 - 3 x + 2) - (2 (x - 3/2)^2 + 3 (x - 3/2) + 2)]];
(* m=-1/2 isoline range of Q: min of losf(u) over u>0 (n>0) *)
Print["min losf on u>0: ", MinValue[{2 u^2 + 3 u + 2, u > 0}, u], "  global min: ", MinValue[2 u^2 + 3 u + 2, u]];
