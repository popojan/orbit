(* Pre-registered control run (twin-control.md, D2): longest generic line and per-line ratio against nulls C and S in the
   Pratt basis (anchor, seeds of probe 11), the random triangular basis and the twin basis.
   Usage: wolframscript -file twin-depletion.wl N [reps]      (test sizes N = 100, 140, reps = 10) *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lines.wl"}]];
n = ToExpression[$ScriptCommandLine[[2]]]; reps = If[Length@$ScriptCommandLine >= 3, ToExpression[$ScriptCommandLine[[3]]], 10];
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
(* {system, chart, nulls, support sign for S, seed base, config index} *)
configs = {{"pratt", "meet", {"C", "S"}, 1, 1100000000, 1}, {"pratt", "med", {"C"}, 0, 1100000000, 2},
   {"rand", "meet", {"C", "S"}, 1, 1200000000, 3}, {"rand", "med", {"C"}, 0, 1200000000, 4},
   {"twin", "join", {"C", "S"}, -1, 1200000000, 5}, {"twin", "meet", {"C", "S"}, 1, 1200000000, 6}, {"twin", "med", {"C"}, 0, 1200000000, 7}};
res = <|"N" -> n, "reps" -> reps|>;
Do[Module[{sys, chart, nulls, sg, base, ci, hd, cls, act, k, sa, prepC, prepS, t0 = AbsoluteTime[]},
   {sys, chart, nulls, sg, base, ci} = cf; hd = halfDataG[sys, chart, n]; cls = classesOf[hd]; act = hd[[All, 3]]; k = hd[[All, 1]];
   prepC = prepClasses[hd, cls]; If[sg != 0, prepS = prepG[hd, cls, sg]];
   sa = lineSummaryG[hd, act];
   res[{sys, chart, "actual"}] = <|"points" -> 2 Length@hd + 1, "max" -> sa["max"], "top" -> sa["top"], "hist" -> sa["hist"], "collisions" -> sa["collisions"],
     "integral" -> N@Mean[Boole[IntegerQ[#]] & /@ act], "distinctValues" -> Length@Union[act], "rays" -> Length@Union[k/act],
     "supportOK" -> If[sg == 0, Missing[], AllTrue[hd, If[sg == 1, #[[3]] <= #[[1]], #[[3]] >= #[[2]] - #[[1]]] &]]|>;
   Print["N=", n, " ", sys, " ", chart, ": points ", 2 Length@hd + 1, ", longest generic ", sa["max"], ", integral values ", Round[res[{sys, chart, "actual"}]["integral"], .001],
    " (", Round[AbsoluteTime[] - t0], " s)"];
   Do[Module[{null = nulls[[ni]], rp, eEx, perRep, actTop, t1 = AbsoluteTime[]},
     rp = Table[SeedRandom[base + 10000000 ci + 1000000 ni + 1000 n + r];
       With[{v = If[null === "C", drawC[hd, cls], drawSG[hd, cls, sg]]}, Append[lineSummaryG[hd, v], <|"moved" -> N@Mean[Unitize[v - act]]|>]], {r, reps}];
     eEx[l_] := N@If[null === "C", eFull[l, prepC, eHalfC], eFull[l, prepS, eHalfSG[sg]]];
     perRep = Table[With[{l = t[[1]]}, <|"line" -> l, "len" -> t[[2]], "act" -> fullCount[l, hd, act], "Eex" -> eEx[l]|>], {r, reps}, {t, rp[[r, "top"]]}];
     actTop = Table[With[{l = t[[1]]}, <|"line" -> l, "family" -> family[l], "act" -> t[[2]], "Eex" -> eEx[l]|>], {t, sa["top"]}];
     res[{sys, chart, null}] = <|"max" -> rp[[All, "max"]], "perRep" -> perRep, "actTop" -> actTop, "moved" -> rp[[All, "moved"]], "hist" -> rp[[All, "hist"]],
       "collisions" -> Total[rp[[All, "collisions"]]]|>;
     Print["   null ", null, " (", Round[AbsoluteTime[] - t1], " s): longest generic, median ", N@Median[rp[[All, "max"]]], " range ", MinMax[rp[[All, "max"]]],
      "; moved ", Round[Mean[rp[[All, "moved"]]], .001]];
     Put[res, FileNameJoin[{data, "twin-depletion-N" <> IntegerString[n, 10, 3] <> ".m"}]]], {ni, Length@nulls}]], {cf, configs}];
