(* Post hoc, descriptive (after probe 12): the set T_p = {t : (p-1) t is below p t - 1 in the lattice}. By D5 the wedge
   points at the minimal height (p-1)/(2 p q) are exactly (k, b) = (p t - 1, p t), q = 2 p t - 1, t in T_p. *)
nmax = 300000; ce[1] = <||>;
Do[With[{p = FactorInteger[m][[1, 1]]}, ce[m] = Merge[{ce[m/p], <|p -> 1|>, ce[p - 1]}, Total]], {m, 2, nmax}];
below[b_, a_] := AllTrue[Normal@ce[b], #[[2]] <= Lookup[ce[a], #[[1]], 0] &];
Do[Module[{ts = Select[Range[Floor[nmax/p]], below[(p - 1) #, p # - 1] &], qs},
   qs = 2 p ts - 1;
   Print["p=", p, ": |T_p| up to t = 10^2, 10^3, 10^4, ", Floor[nmax/p], ": ", {Count[ts, t_ /; t <= 100], Count[ts, t_ /; t <= 1000], Count[ts, t_ /; t <= 10000], Length@ts},
    "   first elements ", Take[ts, 14], "   largest ratio of consecutive q = 2pt-1 beyond q = 400: ", N@Max[Ratios[Select[qs, # >= 400 &]]],
    "   log-log slope of the counting function between t = 10^3 and the end: ", N[Log[Length@ts/Count[ts, t_ /; t <= 1000]]/Log[Floor[nmax/p]/1000]]]], {p, {3, 5, 7, 11, 13}}];
