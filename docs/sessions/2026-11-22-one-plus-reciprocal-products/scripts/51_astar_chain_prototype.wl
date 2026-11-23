PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
fPlus[x_] := Total@KeyValueMap[(#1 - 1) Max[#2, 0] &, SuperparticularCoordinates[x]];
eInt[c_] := eInt[c] = SuperparticularCoordinates[c];               (* memoised integer coordinates *)
fPlusQuot[goal_, c_] := With[{eg = eInt[goal], ec = eInt[c]},
  Total[(#1 - 1) Max[Lookup[eg, #1, 0] - Lookup[ec, #1, 0], 0] & /@ Keys[eg]]];   (* only primes of goal can be positive *)
hOf[c_, goal_] := If[c == goal, 0, Max[fPlusQuot[goal, c], Ceiling[1/(goal/c - 1)]]];
(* chain search with an admissible heuristic (A*, reopening allowed); returns {cost, list, expanded} *)
chainAStar[n_, m_, t_, cap_, useH_] := Module[{s = n t, goal = m t, pq = CreateDataStructure["PriorityQueue"], dist = <||>, prev = <||>,
    item, cost, len, c, nn, a, nd, nl, path, x, h, expanded = 0},
  h[y_] := h[y] = If[useH, hOf[y, goal], 0];
  dist[s] = {0, 0}; pq["Push", {-h[s], 0, 0, s}];
  While[! pq["EmptyQ"],
    item = pq["Pop"]; {cost, len, c} = {-item[[3]] , -item[[2]], item[[4]]};
    If[{cost, len} =!= dist[c], Continue[]];
    expanded++;
    If[c == goal, path = {}; x = c; While[x != s, AppendTo[path, prev[x][[1]]]; x = prev[x][[2]]]; Return[{cost, Sort[path], expanded}, Module]];
    If[cost + h[c] > cap, Continue[]];
    Do[nn = c + g; If[nn > goal, Break[]];
      a = c/g; nd = cost + a; nl = len + 1;
      (* cheap direct bound first, the positive-part bound only for survivors *)
      If[nd + If[nn == goal, 0, Ceiling[1/(goal/nn - 1)]] <= cap && nd + h[nn] <= cap &&
          (! KeyExistsQ[dist, nn] || OrderedQ[{{nd, nl}, dist[nn]}] && {nd, nl} =!= dist[nn]),
        dist[nn] = {nd, nl}; prev[nn] = {a, c}; pq["Push", {-(nd + h[nn]), -nl, -nd, nn}]], {g, Divisors[c]}]];
  {Infinity, {}, expanded}];
best[r_, tmax_, useH_] := Module[{n = Denominator[r], m = Numerator[r], cap, b = {Infinity, {}, 0}, tot = 0, res},
  cap = (n + m - 1) (m - n)/2;
  Do[res = chainAStar[n, m, t, cap, useH]; tot += res[[3]]; If[res[[1]] < b[[1]], b = res; cap = res[[1]]], {t, 1, tmax}];
  {b[[1]], b[[2]], tot}];
set = Select[Union@Join[Flatten@Table[m/n, {n, 2, 24}, {m, n + 1, 4 n - 1}], 1 + Rest@FareySequence[30]], ! IntegerQ[#] &];
lb = Select[set, Total[SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Chain"]] < fPlus[#] &];
Print["A1: rationals ", Length[set], ", S < f+ in ", Length[lb], " (must be 0)"];
SeedRandom[1123]; sample = RandomSample[set, 250];
Print["A2: A* = Dijkstra on 250: ", AllTrue[sample, best[#, 12, True][[1]] == best[#, 12, False][[1]] &]];
Do[With[{d = AbsoluteTiming[best[r, 12, False]], h = AbsoluteTiming[best[r, 12, True]]},
   Print["A3 ", r, ": Dijkstra ", Round[d[[1]], 0.01], " s, expanded ", d[[2, 3]], " | A* ", Round[h[[1]], 0.01], " s, expanded ", h[[2, 3]], " | sums ", d[[2, 1]], " ", h[[2, 1]]]],
  {r, {1001/997, 10007/9973, 123457/98765}}];
