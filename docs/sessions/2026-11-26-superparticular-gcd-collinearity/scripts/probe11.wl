(* Pre-registered probe 11 (lines-null-and-diamonds.md, section 3): stability of the line depletion under four nulls.
   Usage: wolframscript -file probe11.wl N      (N = 100, 120, 140) *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "probe11-lib.wl"}]];
n = ToExpression@Last@$ScriptCommandLine; reps = 20;
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
configs = {{"meet", {"C", "S", "R", "X", "CmS"}}, {"jan", {"C", "R", "CmR"}}};
seedOf[ci_, ni_, r_] := 1100000000 + 10000000 ci + 1000000 ni + 1000 n + r;
massShares[s_, thr_] := N@Join[s["mass"], {Total@KeyValueMap[If[#1 >= thr[[1]], #2 Binomial[#1, 2], 0] &, s["hist"]],
     Total@KeyValueMap[If[#1 >= thr[[2]], #2 Binomial[#1, 2], 0] &, s["hist"]]}]/s["pairs"];
res = <|"N" -> n, "reps" -> reps|>;
Do[Module[{chart = configs[[ci, 1]], hd, cls, prep, act, sa, thr, k},
   hd = halfData[n, chart]; cls = classesOf[hd]; prep = prepClasses[hd, cls]; act = hd[[All, 3]]; k = hd[[All, 1]];
   sa = lineSummary[fullPoints[hd, act]]; thr = {Ceiling[sa["max"]/2], Ceiling[3 sa["max"]/4]};
   res[{chart, "actual"}] = <|"points" -> 2 Length@hd + 1, "max" -> sa["max"], "top" -> sa["top"], "hist" -> sa["hist"], "thr" -> thr,
     "shares" -> massShares[sa, thr], "rays" -> Length@Union[k/act], "aboveSupport" -> N@Mean[Boole[Positive[#]] & /@ (act - k)]|>;
   Print["N=", n, " ", chart, " actual: points ", 2 Length@hd + 1, " longest generic ", sa["max"], " rays(a<1/2) ", Length@Union[k/act]];
   Do[Module[{null = configs[[ci, 2, ni]], draw, rp, eEx, cnt, perRep, pooled, lines, actTop, t0 = AbsoluteTime[]},
     draw = Switch[null, "C", (drawC[hd, cls] &), "S", (drawS[hd, cls] &),
       "R", chainMaker[hd, cls, If[chart === "meet", admRmeet, admRjan], "value"], "X", chainMaker[hd, cls, admX, "ray"],
       (* matched control: null C on a random share theta of each class, theta calibrated to the moved share of S (or R) *)
       _, With[{th = calibrateTheta[hd, cls, Mean[res[{chart, StringDrop[null, 2]}]["moved"]], seedOf[ci, ni, 999]]}, Print["  theta = ", th]; (drawCm[hd, cls, th] &)]];
     rp = Table[SeedRandom[seedOf[ci, ni, r]]; With[{v = draw[]}, Append[lineSummary[fullPoints[hd, v]],
          <|"vals" -> v, "moved" -> N@Mean[Unitize[v - act]], "above" -> N@Mean[Boole[Positive[#]] & /@ (v - k)], "rays" -> Length@Union[k/v]|>]], {r, reps}];
     eEx[l_] := Switch[null, "C", N@eFull[l, prep, eHalfC], "S", N@eFull[l, prep, eHalfS], _, Missing[]];
     cnt[l_, r_] := fullCount[l, hd, rp[[r, "vals"]]];
     (* per replicate: its 10 longest distinct generic lines; actual count against the exact expectation and against
        the Monte Carlo mean over the other replicates *)
     perRep = Table[With[{l = t[[1]]}, <|"line" -> l, "len" -> t[[2]], "act" -> fullCount[l, hd, act], "Eex" -> eEx[l],
          "Emc" -> N@Mean[cnt[l, #] & /@ Complement[Range[reps], {r}]]|>], {r, reps}, {t, rp[[r, "top"]]}];
     lines = Union[Flatten[perRep, 1][[All, "line"]]];
     pooled = Table[With[{selBy = Select[Range[reps], MemberQ[rp[[#, "top"]][[All, 1]], l] &]},
        <|"line" -> l, "family" -> family[l], "act" -> fullCount[l, hd, act], "Eex" -> eEx[l], "nSel" -> Length@selBy,
         "Emc" -> If[reps - Length@selBy >= 5, N@Mean[cnt[l, #] & /@ Complement[Range[reps], selBy]], Missing[]]|>], {l, lines}];
     actTop = Table[With[{l = t[[1]]}, <|"line" -> l, "family" -> family[l], "act" -> t[[2]], "Eex" -> eEx[l], "Emc" -> N@Mean[cnt[l, #] & /@ Range[reps]]|>], {t, sa["top"]}];
     res[{chart, null}] = <|"max" -> rp[[All, "max"]], "perRep" -> perRep, "pooled" -> pooled, "actTop" -> actTop,
       "shares" -> (massShares[#, thr] & /@ rp), "moved" -> rp[[All, "moved"]], "above" -> rp[[All, "above"]], "rays" -> rp[[All, "rays"]],
       "hist" -> rp[[All, "hist"]]|>;
     Print["  null ", null, " (", Round[AbsoluteTime[] - t0], " s): longest generic, median ", N@Median[rp[[All, "max"]]], " range ", MinMax[rp[[All, "max"]]],
      "  moved ", Round[Mean[rp[[All, "moved"]]], .001], "  above support ", Round[Mean[rp[[All, "above"]]], .001], "  rays ", N@Mean[rp[[All, "rays"]]]];
     Put[res, FileNameJoin[{data, "probe11-N" <> IntegerString[n, 10, 3] <> ".m"}]]], {ni, Length@configs[[ci, 2]]}]], {ci, Length@configs}];
