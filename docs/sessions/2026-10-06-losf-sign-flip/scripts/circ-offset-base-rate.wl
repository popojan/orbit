menu[a_, b_, c_] := Module[{v = -b/(2 a), s = -b/a, m = c - b^2/(4 a), V, W},
   V = {v, s, m};
   W = Join[V, Flatten@Table[{x + y, x - y}, {x, V}, {y, V}]];
   DeleteDuplicates@Flatten@Table[{k w, -k w}, {k, {1/2, 1, 2}}, {w, W}]];
hitExact[l_] := MemberQ[l, 5/4] && MemberQ[l, 7/4];
hitMod2[l_] := With[{r = Mod[l, 2]}, MemberQ[r, 5/4] && MemberQ[r, 7/4]];
fam = Flatten[Table[{a, b, c}, {a, 1, 4}, {b, -8, 8}, {c, -8, 8}], 2];
fam = Select[fam, #[[2]] != 0 &];
ms = menu @@@ fam;
Print["family size: ", Length[fam]];
Print["hit rate exact: ", N[Count[ms, _?hitExact]/Length[fam], 3], "   mod 2: ", N[Count[ms, _?hitMod2]/Length[fam], 3]];
Print["losf: exact ", hitExact[menu[2, 3, 2]], "  mod2 ", hitMod2[menu[2, 3, 2]]];
Print["a=2 only: exact ", N[Count[Pick[ms, #[[1]] == 2 & /@ fam], _?hitExact]/Count[fam, {2, _, _}], 3],
  "  mod2 ", N[Count[Pick[ms, #[[1]] == 2 & /@ fam], _?hitMod2]/Count[fam, {2, _, _}], 3]];
(* same menu, other target pairs of odd quarters/eighths, to see that {5/4,7/4} is not special *)
Do[Print["target ", t, " mod2 rate: ", N[Count[ms, l_ /; With[{r = Mod[l, 2]}, SubsetQ[r, t]]]/Length[fam], 3]],
  {t, {{1/4, 3/4}, {1/4, 5/4}, {3/4, 7/4}, {1/3, 2/3}, {1/5, 2/5}}}];
