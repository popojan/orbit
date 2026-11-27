(* Control study: line statistics of a chart with rational values, nulls C and S with exact expectations.
   Reuses probe11-lib.wl (drawC, classesOf, seqSample, canonLine, family, halfCount, fullCount, eHalfC, eFull, pairHash). *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "probe11-lib.wl"}]];
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lib.wl"}]];
(* half chart of a system: rows {k, q, v}, a = k/q < 1/2, v = q * value (rational in general) *)
halfDataG[s_, chart_, n_] := With[{far = Select[FareySequence[n], 0 < # < 1/2 &]},
   Transpose[{Numerator[far], Denominator[far], chartValue[s, chart] @@@ Transpose[{Numerator[far], Denominator[far]}]}]];
(* integer homogeneous coordinates [k : v : q] of the half, the point a = 1/2 (value 1/2 in every chart), and the mirror half *)
homAll[hd_, vals_] := With[{d = Denominator[vals], k = hd[[All, 1]], q = hd[[All, 2]]},
   Join[Transpose[{k d, vals d, q d}], {{1, 1, 2}}, Transpose[{(q - k) d, vals d, q d}]]];
pairOfIndex[t_, n_] := Module[{i = Max[1, Floor[n - 1/2 - Sqrt[(n - 1/2)^2 - 2 (t - 1)]]]},
   While[(i - 1) n - i (i - 1)/2 >= t, i--]; While[i n - i (i + 1)/2 < t, i++]; {i, i + t - ((i - 1) n - i (i - 1)/2)}];
(* generic lines (not through (0,0) or (1,0), not horizontal) with >= 3 points: lengths, and the ten longest distinct
   canonical lines among all lines at least as long as the 60th longest (ties included, so the choice is deterministic) *)
lineSummaryG[hd_, vals_] := Module[{H = homAll[hd, vals], n, codes, ord, s, br, len, big, len3, m, ty, gen, gm, gpos, thr, sel, lines, top, bad},
   n = Length@H; If[Max[Abs[H]] > 10^9, Print["coordinates too large for machine cross products: ", Max[Abs[H]]]; Abort[]];
   codes = pairHash[Developer`ToPackedArray[H]]; ord = Ordering[codes]; s = codes[[ord]];
   br = Join[Flatten@SparseArray[Unitize@Differences[s]]["NonzeroPositions"], {Length@s}];
   (* a line with m points is a run of m(m-1)/2 equal codes; runs of one pair are dropped first; a run of non-triangular length is a hash collision *)
   len = Differences@Prepend[br, 0]; big = Flatten@SparseArray[Unitize[len - 1]]["NonzeroPositions"]; len3 = len[[big]];
   m = Round[(1 + Sqrt[1. + 8 len3])/2]; bad = Total[Unitize[Quotient[m (m - 1), 2] - len3]];
   ty = 1 + BitAnd[s[[br[[big]]]], 3]; gen = Flatten@SparseArray[1 - Unitize[ty - 4]]["NonzeroPositions"];
   gm = m[[gen]]; gpos = ord[[br[[big[[gen]]]]]];
   If[gm === {}, Return[<|"max" -> 0, "top" -> {}, "hist" -> <||>, "collisions" -> bad|>]];
   thr = If[Length@gm > 60, RankedMax[gm, 60], Min[gm]];
   sel = Pick[Range[Length@gm], UnitStep[gm - thr], 1]; If[Length@sel > 3000, sel = With[{s2 = Pick[Range[Length@gm], UnitStep[gm - thr - 1], 1]}, If[s2 === {}, Take[sel, 3000], s2]]];
   lines = Table[With[{ij = pairOfIndex[gpos[[i]], n]}, {canonLine[Cross[H[[ij[[1]]]], H[[ij[[2]]]]]], gm[[i]]}], {i, sel}];
   top = Take[DeleteDuplicatesBy[SortBy[lines, {-#[[2]], #[[1]]} &], First], UpTo[10]];
   <|"max" -> Max[gm], "top" -> top, "hist" -> KeySort@Counts[gm], "collisions" -> bad|>];
(* null S with a support bound: admissible iff sg*value <= sg*bound(k, q); sg = 1, bound k (value <= k) or sg = -1, bound q - k
   (value >= q - k). Positions in increasing k have nested admissible sets, so the sequential sampler is uniform (lines-null-and-diamonds 2) *)
drawSG[hd_, cls_, sg_] := Module[{v = hd[[All, 3]]}, Do[v[[c]] = sg seqSample[sg If[sg == 1, hd[[c, 1]], hd[[c, 2]] - hd[[c, 1]]], sg hd[[c, 3]]], {c, cls}]; v];
prepG[hd_, cls_, sg_] := Table[Module[{ks = hd[[c, 1]], q = hd[[c[[1]], 2]], vs = hd[[c, 3]], bs, sv, d},
    bs = sg If[sg == 1, ks, q - ks]; sv = Sort[sg vs]; d = Table[LengthWhile[sv, # <= bs[[i]] &] - i + 1, {i, Length@ks}];
    <|"q" -> q, "ks" -> ks, "bs" -> bs, "cnt" -> Counts[vs], "n" -> Length@ks, "d" -> d|>], {c, cls}];
eHalfSG[sg_][{l1_, l2_, l3_}, prep_] := Total[With[{cl = #}, Module[{ks = cl["ks"], bs = cl["bs"], d = cl["d"], t, mult, j0},
      Total@Table[t = -(l1 ks[[i]] + l3 cl["q"])/l2; mult = Lookup[cl["cnt"], t, 0];
        If[mult == 0 || sg t > bs[[i]], 0, j0 = LengthWhile[bs, # < sg t &] + 1;
         mult Product[1 - 1/d[[j]], {j, j0, i - 1}]/d[[i]]], {i, Length@ks}]]] & /@ prep];
