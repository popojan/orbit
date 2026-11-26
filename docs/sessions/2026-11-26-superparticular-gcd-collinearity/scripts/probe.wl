(* Pre-registered probes (README section 6): residue classes on long lines, concurrency of the top lines *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
(* generic lines with >= mmin points as integer coefficient vectors, with their points' (k, q) *)
longLines[pts_, mmin_] := Module[{cod, m, M, B, ty, sel, L, H = hom[pts], P},
  {cod, m, M, B} = lineTable[pts]; ty = lineTypes[cod, M, B];
  sel = Pick[Range@Length@cod, (1 - Unitize[ty - 4]) UnitStep[m - mmin], 1];
  L = IntegerDigits[cod[[sel]], B, 3] - M;
  P = Transpose[Unitize[H . Transpose[L]]];
  {L, m[[sel]], Table[H[[Flatten@Position[P[[i]], 0], {1, 3}]], {i, Length@L}]}];
cls2[kq_] := Length@Union[Mod[kq, 2]];
cls3[kq_] := Length@Union[Mod[kq, 3]];
(* mean number of occupied classes per line length m *)
occ[ll_, f_] := GroupBy[Transpose[{ll[[2]], f /@ ll[[3]]}], First -> Last, N@*Mean];
(* most lines of the top-T through one point (projective intersection of line pairs) *)
conc[L_, T_] := Module[{top = Take[L, UpTo[T]], pts},
  pts = DeleteCases[With[{c = Cross @@ #}, If[c == {0, 0, 0}, Nothing, c/(GCD @@ c) Sign[First@DeleteCases[c, 0]]]] & /@ Subsets[top, {2}], Nothing];
  If[pts === {}, 1, With[{t = Max@Values@Counts[pts]}, (1 + Sqrt[1 + 8 t])/2]]];
topSorted[ll_] := ll[[1, Ordering[-ll[[2]]]]];
Do[With[{n = nr[[1]], reps = nr[[2]], mmin = nr[[3]]}, Module[{pts = fareyPoints[n], mk, act, nul, ca, cn},
   mk = nullCMaker[pts]; act = longLines[pts, mmin];
   SeedRandom[77 n]; nul = Table[longLines[mk[], mmin], {reps}];
   Print["N=", n, " long lines (m>=", mmin, "): actual ", Length@act[[2]], ", null mean ", N@Mean[Length /@ nul[[All, 2]]]];
   Do[Module[{a2, a3, n2, n3},
      a2 = Select[Transpose[{act[[2]], cls2 /@ act[[3]]}], #[[1]] == m &][[All, 2]];
      a3 = Select[Transpose[{act[[2]], cls3 /@ act[[3]]}], #[[1]] == m &][[All, 2]];
      n2 = Flatten@Table[Select[Transpose[{r[[2]], cls2 /@ r[[3]]}], #[[1]] == m &][[All, 2]], {r, nul}];
      n3 = Flatten@Table[Select[Transpose[{r[[2]], cls3 /@ r[[3]]}], #[[1]] == m &][[All, 2]], {r, nul}];
      If[Length@a2 > 0 && Length@n2 > 0,
       Print["  m=", m, ": lines actual ", Length@a2, " null/rep ", N[Length@n2/reps],
        " | mod-2 classes (of 3) mean actual ", Round[N@Mean@a2, .01], " null ", Round[N@Mean@n2, .01], " tally actual ", Sort@Tally@a2,
        " | mod-3 classes (of 8) actual ", Round[N@Mean@a3, .01], " null ", Round[N@Mean@n3, .01]]]], {m, mmin, 40}];
   ca = conc[topSorted[act], 20]; cn = conc[topSorted[#], 20] & /@ nul;
   Print["  concurrency of top-20 lines: actual ", ca, "  null median ", N@Median@cn, "  null 95% ", Quantile[cn, 0.95]];
   Print["  top actual lines {l1,l2,l3} (l1 a + l2 g + l3 = 0) and m: ", Take[Transpose[{topSorted[act], Sort[act[[2]], Greater]}], UpTo[8]]]]],
 {nr, {{80, 60, 8}, {100, 30, 10}}}];
