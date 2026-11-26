(* Pre-registered probe 12 (lines-null-and-diamonds.md, section 5): tip gap of the diamond above (1/2, (p-1)/(2p)).
   Wedge W_p: x <= p/(p-1) and y <= p/(p-1), i.e. p s >= (p-1) b for a = k/q < 1/2, b = q - k, s = sgcd(k, b).
   Height h = s/q - (p-1)/(2p) = (2 p s - (p-1) q)/(2 p q). In the wedge h >= r j/(2 q), j = b - k, r = (p-1)/p,
   so a scan over j <= J finds every wedge point with h < r (J+1)/(2 N). *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
nmax = 256000; ndeep = 32000; jShallow = 60; jDeep = 2000; ps = {3, 5, 7};
nlist = 500 2^Range[0, 9];
(* built through down values: element-wise assignment into a list of 258000 associations was quadratic (run killed
   after 21 min without output; change before any result was seen) *)
ce[1] = <||>;
Do[With[{p = FactorInteger[m][[1, 1]]}, ce[m] = Merge[{ce[m/p], <|p -> 1|>, ce[p - 1]}, Total]], {m, 2, nmax + jDeep}];
cs = ce /@ Range[nmax + jDeep];
Print["coordinates agree with the paclet on n <= 300: ", AllTrue[Range[2, 300], KeySort[cs[[#]]] === KeySort[SuperparticularCoordinates[#]] &]];
e2 = Developer`ToPackedArray[Lookup[#, 2, 0] & /@ cs];
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
(* x < 2 and y < 2 need e_2(k) = e_2(b): a necessary condition for every wedge, p >= 3 *)
pts = Reap[Do[With[{b = k + j}, If[k + b <= nmax && e2[[k]] == e2[[b]] && CoprimeQ[k, j],
       With[{s = sg[k, b]}, Do[If[p s >= (p - 1) b, Sow[{p, k + b, k, b, s, Boole[p s > (p - 1) b]}]], {p, ps}]]]],
     {k, 1, nmax/2}, {j, 1, If[2 k + 1 <= ndeep, jDeep, jShallow]}]][[2]];
pts = If[pts === {}, {}, pts[[1]]];
Print["wedge points found: ", Length@pts, "  per p: ", Counts[pts[[All, 1]]]];
h[{p_, q_, k_, b_, s_, i_}] := (2 p s - (p - 1) q)/(2 p q);
best[p_, n_, interior_] := With[{c = Select[pts, #[[1]] == p && #[[2]] <= n && (! interior || #[[6]] == 1) &]},
   If[c === {}, Missing[], First@MinimalBy[c, h]]];
certified[pt_, n_] := With[{p = pt[[1]]}, h[pt] < (p - 1)/p (If[n <= ndeep, jDeep, jShallow] + 1)/(2 n)];
out = <||>;
Do[Module[{rows, fit},
   rows = Table[With[{pt = best[p, n, int]}, If[MissingQ[pt], {n, Missing[]},
       {n, h[pt], pt, certified[pt, n], SuperparticularAddress[pt[[3]]/pt[[5]]], SuperparticularAddress[pt[[4]]/pt[[5]]]}]], {n, nlist}];
   Print["--- p = ", p, If[int, "  interior points only (x, y < p/(p-1))", "  closed wedge"], " ---"];
   Do[If[Length[r] > 2, Print["N=", r[[1]], "  G=", N[r[[2]]], "  p N G=", N[p r[[1]] r[[2]]], "  point k/q=", r[[3, 3]], "/", r[[3, 2]], " s=", r[[3, 5]],
       "  (X, Y)=", {r[[5]], r[[6]]}, "  numerator 2ps-(p-1)q=", 2 p r[[3, 5]] - (p - 1) r[[3, 2]], If[r[[4]], "", "  NOT CERTIFIED"]],
      Print["N=", r[[1]], "  none found"]], {r, rows}];
   With[{ok = Select[rows, Length[#] > 2 && #[[4]] &]}, If[Length@ok >= 3,
     fit = Fit[N@Log[ok[[All, {1, 2}]]], {1, x}, x]; Print["log-log slope over ", Length@ok, " certified N: ", Coefficient[fit, x]]]];
   out[{p, int}] = rows], {p, ps}, {int, {False, True}}];
Put[out, FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data", "probe12-tipgap.m"}]];
