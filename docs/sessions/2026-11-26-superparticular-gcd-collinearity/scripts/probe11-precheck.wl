(* Probe 11 method checks, run BEFORE the pre-registration commit; no actual-versus-null line statistic is computed here.
   (1) null S: number of admissible labelled permutations = Product d_i and exact marginals, by brute force;
   (2) exact null expectations (C, S) against Monte Carlo on fixed lines; (3) swap chains R, X: share of moved values *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "probe11-lib.wl"}]];
hd = halfData[19, "meet"]; cls = classesOf[hd]; prep = prepClasses[hd, cls];
Do[Module[{c = cls[[ci]], ks, vs, n, perms, ok, d, marg, form},
   ks = hd[[c, 1]]; vs = hd[[c, 3]]; n = Length@ks;
   If[4 <= n <= 9,
    perms = Select[Permutations[Range[n]], AllTrue[Range[n], Function[i, vs[[#[[i]]]] <= ks[[i]]]] &];
    d = prep[[ci]]["d"];
    (* marginal: P(position i carries value t), labelled permutations uniform *)
    marg = Table[Count[perms, p_ /; vs[[p[[i]]]] == t]/Length[perms], {i, n}, {t, Union@vs}];
    form = Table[If[t > ks[[i]], 0, Count[vs, t] Product[1 - 1/d[[j]], {j, LengthWhile[ks, # < t &] + 1, i - 1}]/d[[i]]], {i, n}, {t, Union@vs}];
    Print["q=", hd[[c[[1]], 2]], " n=", n, " values ", vs, ": admissible perms ", Length@perms, " = Product d: ", Times @@ d,
     "  marginals exact: ", marg === form]]], {ci, Length@cls}];
(* sampler frequencies on one class against the uniform law *)
With[{c = SelectFirst[cls, Length[#] == 6 &]}, Module[{ks = hd[[c, 1]], vs = hd[[c, 3]], tal, nperm},
   SeedRandom[1]; tal = Counts[Table[seqSample[ks, vs], {60000}]];
   nperm = Length@Select[Permutations[vs], AllTrue[Range@Length@ks, Function[i, #[[i]] <= ks[[i]]]] &];
   Print["class ks=", ks, " vs=", vs, ": distinct outcomes sampled ", Length@tal, " of ", nperm, " possible; min/max relative frequency x outcomes: ",
    N@{Min[tal], Max[tal]} Length[tal]/60000, " (with repeated values the outcomes are not equiprobable)"]]];
(* (2) expectations vs Monte Carlo, N = 40, lines chosen by formula, not by data *)
hd = halfData[40, "meet"]; cls = classesOf[hd]; prep = prepClasses[hd, cls];
lines = normLine /@ {{3, -1, -1}, {1, 1, -1/2}, {2, -3, 0} + {0, 0, 1/3}, {4, -2, -1}, {-2, -1, 1}};
SeedRandom[2]; mcC = Table[drawC[hd, cls], {4000}]; mcS = Table[drawS[hd, cls], {4000}];
Do[Print["line ", l, ": exact E_C ", N@eFull[l, prep, eHalfC], " MC ", N@Mean[fullCount[l, hd, #] & /@ mcC],
   "   exact E_S ", N@eFull[l, prep, eHalfS], " MC ", N@Mean[fullCount[l, hd, #] & /@ mcS], "   actual ", fullCount[l, hd, hd[[All, 3]]]], {l, lines}];
Print["null S respects v <= k: ", AllTrue[mcS[[;; 200]], AllTrue[hd[[All, 1]] - #, NonNegative] &],
  "; null C share of v > k: ", N@Mean[Flatten[Boole[Positive[# - hd[[All, 1]]]] & /@ mcC[[;; 200]]]]];
(* (3) swap chains at N = 100: share of positions whose value differs from the actual one, 200 n and 800 n proposals *)
Do[Module[{h = halfData[100, chart], cl, mk, v},
   cl = classesOf[h];
   Do[mk = chainMaker[h, cl, nf[[2]], nf[[3]]];
    Do[mcmcSteps = st; SeedRandom[3]; v = mk[];
     Print[chart, " null ", nf[[1]], " steps ", st, " n: share of moved values ", N@Mean[Unitize[v - h[[All, 3]]]],
      "  distinct rays k/v: ", Length@Union[h[[All, 1]]/v], " (actual ", Length@Union[h[[All, 1]]/h[[All, 3]]], ")",
      If[nf[[1]] === "R" && chart === "meet", "  all v below k: " <> ToString@AllTrue[Range@Length@v, AllTrue[Normal@cc[v[[#]]], Function[e, e[[2]] <= Lookup[cc[h[[#, 1]]], e[[1]], 0]]] &], ""],
      If[nf[[1]] === "X", "  integer values: " <> ToString@AllTrue[v, IntegerQ] <> ", ray multiset kept: " <> ToString[Sort[h[[All, 1]]/v] === Sort[h[[All, 1]]/h[[All, 3]]]], ""]], {st, {200, 800}}],
    {nf, If[chart === "meet", {{"R", admRmeet, "value"}, {"X", admX, "ray"}}, {{"R", admRjan, "value"}}]}];
   SeedRandom[4]; Print[chart, " null C: share of moved values ", N@Mean[Unitize[drawC[h, cl] - h[[All, 3]]]],
    If[chart === "meet", "; null S: " <> ToString@N@Mean[Unitize[drawS[h, cl] - h[[All, 3]]]], ""]]], {chart, {"meet", "jan"}}];
