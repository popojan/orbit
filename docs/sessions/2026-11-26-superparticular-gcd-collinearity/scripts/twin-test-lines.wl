(* debug/test of twin-lines.wl at N = 30, 40 (well below the test sizes 100, 140): the hash-based line table against
   the pair-code table of collinear.wl on the Pratt charts; the generalised S expectation against the original *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lines.wl"}]];
Do[Module[{hdO = halfData[n, If[ch === "meet", "meet", "jan"]], hdG, cls, sO, sG, v},
   hdG = halfDataG["pratt", ch, n]; cls = classesOf[hdG];
   Print["N=", n, " pratt ", ch, ": half data equal to probe11-lib: ", hdO === hdG];
   SeedRandom[5]; v = drawC[hdG, cls];
   Do[sO = lineSummary[fullPoints[hdG, w]]; sG = lineSummaryG[hdG, w];
    Print["   max ", {sO["max"], sG["max"]}, " hist equal ", sO["hist"] === sG["hist"], " top equal ", sO["top"] === sG["top"], " collisions ", sG["collisions"]], {w, {hdG[[All, 3]], v}}];
   If[ch === "meet", With[{pO = prepClasses[hdG, cls], pG = prepG[hdG, cls, 1], ls = lineSummaryG[hdG, v]["top"][[All, 1]]},
     Print["   E_S general == original on the null's top lines: ", (eFull[#, pG, eHalfSG[1]] & /@ ls) === (eFull[#, pO, eHalfS] & /@ ls)];
     SeedRandom[9]; With[{a = drawS[hdG, cls]}, SeedRandom[9]; Print["   drawSG == drawS: ", a === drawSG[hdG, cls, 1]]]]]], {n, {30, 40}}, {ch, {"meet", "med"}}];
(* twin charts at N = 30: sizes only (timing, coordinate size, support of the join chart) *)
Do[Module[{hd = halfDataG[s, ch, 30], t}, t = First@AbsoluteTiming[lineSummaryG[hd, hd[[All, 3]]]];
   Print[s, " ", ch, " N=30: points ", 2 Length@hd + 1, ", integral values ", Count[hd[[All, 3]], _Integer], ", max |H| ", Max[Abs[homAll[hd, hd[[All, 3]]]]], ", time ", t,
    ", support v <= k: ", AllTrue[hd, #[[3]] <= #[[1]] &], ", v >= q - k: ", AllTrue[hd, #[[3]] >= #[[2]] - #[[1]] &]]], {s, {"twin", "rand"}}, {ch, {"meet", "join", "med"}}];
(* null S of the join chart (sg = -1): exact expectation against Monte Carlo on the class q = 23, 29 of the twin *)
Module[{hd = Select[halfDataG["twin", "join", 29], MemberQ[{23, 29}, #[[2]]] &], cls, prep, ls, mc},
  cls = classesOf[hd]; prep = prepG[hd, cls, -1]; SeedRandom[3];
  mc = Table[drawSG[hd, cls, -1], {4000}];
  Print["join chart null S: all draws admissible: ", AllTrue[mc, AllTrue[Transpose[{hd, #}], #[[2]] >= #[[1, 2]] - #[[1, 1]] &] &], "; moved share ", N@Mean[Mean[Unitize[# - hd[[All, 3]]]] & /@ mc]];
  ls = {{1, -1, 1}, {2, -1, 0}, {3, -2, 1}, {1, -2, 2}};
  Print["   lines ", ls, ": exact E ", N[eHalfSG[-1][#, prep] & /@ ls], "  Monte Carlo ", N[Function[l, Mean[halfCount[l, hd, #] & /@ mc]] /@ ls]]];
