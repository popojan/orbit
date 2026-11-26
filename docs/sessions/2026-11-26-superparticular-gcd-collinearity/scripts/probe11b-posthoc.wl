(* Post hoc (written after the first probe 11 outputs were seen; not pre-registered): on the lines selected by the
   null C replicates, split the exact null C expectation by lattice admissibility of the target (L4): a target t at
   position k can be hit by the actual set only if t is below k ^ (q - k) = s(k), and is hit iff t = s(k). *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "probe11-lib.wl"}]];
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
below[t_, s_] := IntegerQ[t] && t >= 1 && AllTrue[Normal@cc[t], #[[2]] <= Lookup[cc[s], #[[1]], 0] &];
Do[Module[{res = Get[FileNameJoin[{data, "probe11-N" <> IntegerString[n, 10, 3] <> ".m"}]], hd, cls, prep, lines, rows, half},
   hd = halfData[n, "meet"]; cls = classesOf[hd]; prep = prepClasses[hd, cls];
   lines = Select[res[{"meet", "C"}]["pooled"], #["nSel"] >= 2 &];
   (* per line and half: {E, E from admissible targets, E from targets above k, hits, admissible targets, targets that are class values} *)
   half[l_] := Total@Table[With[{cl = prep[[ci]], c = cls[[ci]]}, Total@Table[With[{t = -(l[[1]] cl["ks"][[i]] + l[[3]] cl["q"])/l[[2]], s = hd[[c[[i]], 3]]},
         With[{fr = Lookup[cl["cnt"], t, 0]/cl["n"]}, If[fr == 0, {0, 0, 0, 0, 0, 0}, {fr, If[below[t, s], fr, 0], If[t > cl["ks"][[i]], fr, 0], Boole[t == s], Boole[below[t, s]], 1}]]], {i, cl["n"]}]], {ci, Length@cls}];
   rows = Table[With[{l = ln["line"]}, Join[{ln["family"], ln["act"]}, N[half[l] + half[mirrorLine[l]] + midCount[l] {1, 1, 0, 1, 1, 1}]]], {ln, lines}];
   Print["N=", n, " meet, null C, lines selected by >= 2 replicates: ", Length@rows];
   Print["  medians: actual/E ", Median[#[[2]]/#[[3]] & /@ rows], "   share of E at lattice-admissible targets ", Median[#[[4]]/#[[3]] & /@ rows],
    "   share of E at targets above k ", Median[#[[5]]/#[[3]] & /@ rows], "   hits/admissible targets ", Median[#[[6]]/#[[7]] & /@ rows],
    "   admissible/class-value targets ", Median[#[[7]]/#[[8]] & /@ rows], "   actual/E_admissible ", Median[#[[2]]/#[[4]] & /@ rows]];
   Print["  by family {lines, actual/E, admissible share of E, actual/E_admissible}: ", Association[# -> With[{r = Select[rows, Function[x, x[[1]] === #]]},
        If[r === {}, {0}, {Length@r, Round[Median[#[[2]]/#[[3]] & /@ r], .01], Round[Median[#[[4]]/#[[3]] & /@ r], .01], Round[Median[#[[2]]/#[[4]] & /@ r], .01]}]] & /@ {"P", "A", "B", "O"}]];
   Print["  longest line against the number of rays (half): actual ", {res[{"meet", "actual"}]["max"], res[{"meet", "actual"}]["rays"]},
    Table["  " <> nu <> " " <> ToString[{N@Median[res[{"meet", nu}]["max"]], N@Mean[res[{"meet", nu}]["rays"]]}], {nu, {"C", "S", "CmS", "R", "X"}}]]], {n, {100, 120, 140}}];
