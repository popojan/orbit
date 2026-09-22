(* 02_refined_constant.wl -- post-hoc refinement of H1, predicted by Theorem [Exact jump]:
   if the best one-sided rational rs = ps/qs dominates the increment, then
     log(1/D(eps)) = qs log(1/mu(a)) + (3/2) log qs + log( sqrt(2 pi a (a+1)) / C(a) ) + o(1),
   since D ~ J(rs) = C^-(rs) mu(rs)^qs qs^(-3/2) / sqrt(2 pi a (a+1)) (1 + O(1/qs)),
   C^-(rs) = C(a) + o(1), mu(rs)^qs = mu(a)^qs (1 + O(1/qs)) for bounded type.
   Written after seeing 01_output.txt (the constant was matched by hand first).
   NB: an asterisk followed by a parenthesis inside a comment ends the comment -- avoid it. *)
<< Orbit`
prec = 60;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
qMin[lo_, hi_] := Module[{q = 1}, While[Floor[hi q] <= lo q, q++]; q];
qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q];
pRange[n_, m1_, m2_] := Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, m1 + 1, m2}];
increment[a_, eps_, side_, cA_] := Module[{x = a + side eps, q, nmax, s = 0, f1, f2, dd},
  q = If[side < 0, qMin[x, a], qMinRight[a, x]];
  nmax = q + Ceiling[10 Log[10]/Log[1/mu[N[a]]]] + 400;
  Do[f1 = Floor[a n]; f2 = Floor[x n];
   If[f1 != f2, s += N[pRange[n, Min[f1, f2], Max[f1, f2]], prec]/n], {n, 1, nmax}];
  dd = If[side < 0, cA (1 - Exp[-s]), cA (Exp[s] - 1)];
  {q, -Log[dd]}];
Print["alpha   side   q*    log(1/D) - q* log(1/mu) - (3/2) log q*    predicted log(sqrt(2 pi a(a+1))/C(a))    difference"];
Do[Module[{a = al, cA, lm, pred},
   cA = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec];
   lm = Log[1/mu[N[al, prec]]];
   pred = Log[Sqrt[2 Pi N[al, prec] (N[al, prec] + 1)]/cA];
   Do[Module[{r = increment[al, eps, side, cA], obs},
     obs = r[[2]] - r[[1]] lm - 3/2 Log[r[[1]]];
     Print["  ", al, "   ", side, "   ", r[[1]], "    ", N[obs, 6], "    ", N[pred, 6], "    ", N[obs - pred, 3]]],
    {side, {-1, 1}}, {eps, {10^-6, 10^-7}}]],
  {al, {GoldenRatio, Sqrt[2], E}}];
