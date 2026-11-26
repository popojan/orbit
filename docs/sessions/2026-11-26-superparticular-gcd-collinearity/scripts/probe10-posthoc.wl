(* Post hoc to probe 10 (README section 33): 2-adic strata of Y by v_2(c) on the census lines (N = 6000). Not pre-registered. *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
pts = Get[FileNameJoin[{data, "probe10-census6000.m"}]];
v2[r_] := IntegerExponent[Numerator[r["c"]], 2] - IntegerExponent[Denominator[r["c"]], 2];
s2[{bb_, dd_}] := Which[EvenQ[bb], "inf", EvenQ[dd], "one", True, "zero"];
kind[r_] := Which[r["par"] == {"o", "o"}, "odd-odd", r["par"][[1]] == "e", "X even", True, "Y even, Y in S_" <> s2[r["py"]]];
keys = {"odd-odd", "Y even, Y in S_inf", "Y even, Y in S_zero", "Y even, Y in S_one", "X even"};
Print["v_2(c): lines, points, mean points per line, shares of ", keys];
Do[With[{r = Select[pts, v2[#] == v &]}, If[r =!= {}, With[{cc = Counts[kind /@ r], nl = Length@Union[#c & /@ r]},
     Print["  ", v, ": ", nl, " ", Length[r], " ", Round[N[Length[r]/nl], .1], " ", Round[N[Lookup[cc, #, 0]/Length[r]], .001] & /@ keys]]]], {v, -3, 6}];
(* odd-odd points: admissible stock. share of odd-odd points at v = 0 (odd u, w) whose X has alpha(X) = v_2(B_X) >= v + 1 *)
oo0 = Select[pts, v2[#] == 0 && #par == {"o", "o"} &];
Print["odd-odd points of the lines with v_2(c) = 0: share with v_2(B_X) >= v + 1, v = 1..6: ", Table[Round[N@Count[oo0, r_ /; IntegerExponent[r["px"][[1]], 2] >= v + 1]/Length[oo0], .01], {v, 6}],
  ";  with v_2(B_Y) >= v + 1: ", Table[Round[N@Count[oo0, r_ /; IntegerExponent[r["py"][[1]], 2] >= v + 1]/Length[oo0], .01], {v, 6}]];
(* types at l || u and l || w: share of the family with l in the B-ratio *)
strat[l_][{bb_, dd_}] := Which[Divisible[bb, l], "inf", Divisible[dd, l], "one", Divisible[bb + dd, l], "zero", True, "star"];
Do[With[{ru = Select[pts, ! IntegerQ[#c] && IntegerExponent[Numerator[#c], l] == 1 &], rw = Select[pts, ! IntegerQ[#c] && IntegerExponent[Denominator[#c], l] == 1 &]},
   Print["  l = ", l, ": l || u: share of points with X in S_inf (l in B_X/B_Y) ", Round[N@Count[ru, r_ /; strat[l][r["px"]] == "inf"]/Length[ru], .001],
    ";  l || w: share with Y in S_inf (l in B_Y/B_X) ", Round[N@Count[rw, r_ /; strat[l][r["py"]] == "inf"]/Length[rw], .001]]], {l, {3, 5, 7, 11, 13}}];
