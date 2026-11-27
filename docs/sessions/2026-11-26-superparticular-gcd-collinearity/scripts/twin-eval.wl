(* Evaluation of the control runs by the pre-registered criteria of twin-control.md (H66-H82); written before the runs *)
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
rnd[x_] := x /. r_?NumericQ :> If[IntegerQ[r], r, N[Round[r, 1/1000]]];
verdict[conf_, fals_] := Which[conf, "CONFIRMED", fals, "FALSIFIED", True, "INCONCLUSIVE"];
ns = {100, 140};
(* ---------- depletion ---------- *)
R = AssociationMap[Get[FileNameJoin[{data, "twin-depletion-N" <> IntegerString[#, 10, 3] <> ".m"}]] &, ns];
A = AssociationMap[Get[FileNameJoin[{data, "probe11-N" <> IntegerString[#, 10, 3] <> ".m"}]] &, ns];
reps = R[100]["reps"];
rho[n_, sys_, ch_, nu_] := R[n][{sys, ch, "actual"}]["max"]/Median[R[n][{sys, ch, nu}]["max"]];
t1r[n_, sys_, ch_, nu_] := Median[#[[All, "act"]]/#[[All, "Eex"]]] & /@ R[n][{sys, ch, nu}]["perRep"];
t1[n_, sys_, ch_, nu_] := Median[t1r[n, sys, ch, nu]];
(* archive of probe 11 restricted to the same replicates (same seeds) *)
aKey = <|"meet" -> "meet", "med" -> "jan"|>;
rhoA[n_, ch_, nu_] := A[n][{aKey[ch], "actual"}]["max"]/Median[A[n][{aKey[ch], nu}]["max"][[;; reps]]];
t1A[n_, ch_, nu_] := Median[Median[#[[All, "act"]]/#[[All, "Eex"]]] & /@ A[n][{aKey[ch], nu}]["perRep"][[;; reps]]];
Print["=== depletion: N = ", ns, ", ", reps, " replicates ==="];
cfgs = {{"pratt", "meet", "C"}, {"pratt", "meet", "S"}, {"pratt", "med", "C"}, {"rand", "meet", "C"}, {"rand", "meet", "S"}, {"rand", "med", "C"},
   {"twin", "join", "C"}, {"twin", "join", "S"}, {"twin", "meet", "C"}, {"twin", "meet", "S"}, {"twin", "med", "C"}};
Do[Print[c, ": actual longest ", R[#][{c[[1]], c[[2]], "actual"}]["max"] & /@ ns, "  null median longest ", N@Median[R[#][{c[[1]], c[[2]], c[[3]]}]["max"]] & /@ ns,
   "  rho ", rnd[rho[#, Sequence @@ c] & /@ ns], "  T1 ", rnd[t1[#, Sequence @@ c] & /@ ns], " IQR ", rnd[Quantile[t1r[#, Sequence @@ c], {1/4, 3/4}] & /@ ns],
   "  moved ", rnd[Mean[R[#][{c[[1]], c[[2]], c[[3]]}]["moved"]] & /@ ns], "  integral values ", rnd[R[#][{c[[1]], c[[2]], "actual"}]["integral"] & /@ ns],
   "  hash collisions ", (R[#][{c[[1]], c[[2]], "actual"}]["collisions"] + R[#][{c[[1]], c[[2]], c[[3]]}]["collisions"]) & /@ ns], {c, cfgs}];
Print["anchor (Pratt, same seeds as probe 11, its first ", reps, " replicates): rho archive ", Table[c -> rnd[rhoA[#, c[[1]], c[[2]]] & /@ ns], {c, {{"meet", "C"}, {"meet", "S"}, {"med", "C"}}}],
  "; identical null maxima: ", Table[R[n][{"pratt", c[[1]], c[[2]]}]["max"] === A[n][{aKey[c[[1]]], c[[2]]}]["max"][[;; reps]], {c, {{"meet", "C"}, {"meet", "S"}, {"med", "C"}}}, {n, ns}],
  "; actual longest equal: ", Table[R[n][{"pratt", ch, "actual"}]["max"] === A[n][{aKey[ch], "actual"}]["max"], {ch, {"meet", "med"}}, {n, ns}]];
Print["anchor T1: archive ", Table[c -> rnd[t1A[#, c[[1]], c[[2]]] & /@ ns], {c, {{"meet", "C"}, {"meet", "S"}, {"med", "C"}}}], "  here ",
  Table[c -> rnd[t1[#, "pratt", c[[1]], c[[2]]] & /@ ns], {c, {{"meet", "C"}, {"meet", "S"}, {"med", "C"}}}],
  "; |difference| <= 0.02: ", Table[Abs[t1[n, "pratt", c[[1]], c[[2]]] - t1A[n, c[[1]], c[[2]]]] <= 0.02, {c, {{"meet", "C"}, {"meet", "S"}, {"med", "C"}}}, {n, ns}]];
all[f_] := AllTrue[ns, f];
Print["H66 rand meet rho(C): ", verdict[all[rho[#, "rand", "meet", "C"] <= 0.80 &], all[rho[#, "rand", "meet", "C"] >= 0.92 &]]];
Print["H67 rand med rho(C): ", verdict[all[rho[#, "rand", "med", "C"] <= 0.80 &], all[rho[#, "rand", "med", "C"] >= 0.92 &]]];
Print["H68 rand T1(C), both charts: ", verdict[all[t1[#, "rand", "meet", "C"] <= 0.80 && t1[#, "rand", "med", "C"] <= 0.80 &], all[t1[#, "rand", "meet", "C"] >= 0.95 && t1[#, "rand", "med", "C"] >= 0.95 &]]];
Print["H69 rand meet rho(S): ", verdict[all[rho[#, "rand", "meet", "S"] <= 0.85 &], all[rho[#, "rand", "meet", "S"] >= 0.95 &]]];
Print["H70 twin join rho(C) and T1(C): ", verdict[all[rho[#, "twin", "join", "C"] <= 0.80 && t1[#, "twin", "join", "C"] <= 0.80 &], all[rho[#, "twin", "join", "C"] >= 0.92 &]]];
Print["H71 twin meet: actual longest <= 8 and rho(C) <= 0.5: ", verdict[all[R[#][{"twin", "meet", "actual"}]["max"] <= 8 && rho[#, "twin", "meet", "C"] <= 0.5 &], AnyTrue[ns, R[#][{"twin", "meet", "actual"}]["max"] >= 15 &]]];
Print["H72 twin med rho(C): ", verdict[all[rho[#, "twin", "med", "C"] <= 0.80 &], all[rho[#, "twin", "med", "C"] >= 0.92 &]]];
Print["short-line flag (null C median longest < 12 at N = 100): ", Select[cfgs, #[[3]] === "C" && Median[R[100][{#[[1]], #[[2]], "C"}]["max"]] < 12 &]];
Print["the actual sets' own top lines, median actual/E_C: ", Table[{c[[1]], c[[2]]} -> rnd[Function[n, Median[#["act"]/#["Eex"] & /@ R[n][{c[[1]], c[[2]], "C"}]["actTop"]]] /@ ns], {c, Select[cfgs, #[[3]] === "C" &]}]];
Print["families of the actual top lines at N = 140: ", Table[{c[[1]], c[[2]]} -> Counts[R[140][{c[[1]], c[[2]], "C"}]["actTop"][[All, "family"]]], {c, Select[cfgs, #[[3]] === "C" &]}]];
(* ---------- pencil ---------- *)
P = Get[FileNameJoin[{data, "twin-pencil-N2000.m"}]]; charts = {{"pratt", "meet"}, {"rand", "meet"}, {"twin", "join"}, {"twin", "meet"}}; sn = {100, 250, 500, 1000, 2000};
Print["=== pencil through a = 1/2 ==="];
lam[ch_, n_] := P[ch]["snap"][n]["Lambda"];
Do[Print[ch, ": Lambda(N), N = ", sn, ": ", lam[ch, #] & /@ sn, "  Lambda/N ", rnd[N[lam[ch, #]/#] & /@ sn], "  argmax c at 2000: ", P[ch]["snap"][2000]["argmax"],
   "  growth ratio (Lambda/N at 2000 over 500): ", rnd[(lam[ch, 2000]/2000)/(lam[ch, 500]/500)], "\n    top lines at 2000 {c, points}: ", List @@@ P[ch]["snap"][2000]["top"],
   "\n    L_c, c = 2..10: ", P[ch]["snap"][2000]["Lc"], "\n    E_C: ", Round[P[ch]["snap"][2000]["Ec"], .1], "\n    L_c/E_C: ", rnd[P[ch]["snap"][2000]["Lc"]/P[ch]["snap"][2000]["Ec"]],
   "\n    {points, prime pairs} on c = 2..10: ", P[ch]["primePairs"], "  forced {X = 1, Y = 1}: ", P[ch]["snap"][2000]["forced"], "  distinct lines ", P[ch]["snap"][2000]["lines"]], {ch, charts}];
Print["anchor: Pratt Lambda = {20, 35, 65, 122, 222}: ", (lam[{"pratt", "meet"}, #] & /@ sn) === {20, 35, 65, 122, 222}, "; L_c = probe 7: ", P[{"pratt", "meet"}]["snap"][2000]["Lc"] === {222, 218, 185, 178, 195, 154, 99, 157, 155},
  "; E_C = probe 7: ", Max[Abs[P[{"pratt", "meet"}]["snap"][2000]["Ec"] - {231.7, 196.8, 121.2, 108.6, 99.0, 80.6, 67.0, 69.9, 60.8}]] < 0.06];
lev[ch_] := lam[ch, 2000]/2000.; gr[ch_] := (lam[ch, 2000]/2000.)/(lam[ch, 500]/500.); lp = lev[{"pratt", "meet"}];
d8[ch_] := With[{l = P[ch]["snap"][2000]["Lc"]}, If[l[[6]] >= 30 && l[[8]] >= 30, N[l[[7]]/Sqrt[l[[6]] l[[8]]]], Missing["too few points"]]];
enr[ch_] := With[{l = P[ch]["snap"][2000]["Lc"], e = P[ch]["snap"][2000]["Ec"]}, GeometricMean[(l/e)[[3 ;; 9]]]];
Print["H73 twin meet chart, pencil lines bounded: Lambda(2000) = ", lam[{"twin", "meet"}, 2000], ", Lambda(2000) - Lambda(250) = ", lam[{"twin", "meet"}, 2000] - lam[{"twin", "meet"}, 250], ": ",
  verdict[lam[{"twin", "meet"}, 2000] <= 12 && lam[{"twin", "meet"}, 2000] - lam[{"twin", "meet"}, 250] <= 6, lev[{"twin", "meet"}] >= 0.8 lp]];
Print["H74 linear growth in the integral charts: growth ratios rand ", rnd@gr[{"rand", "meet"}], ", twin join ", rnd@gr[{"twin", "join"}], " (Pratt ", rnd@gr[{"pratt", "meet"}], "): ",
  verdict[gr[{"rand", "meet"}] >= 0.78 && gr[{"twin", "join"}] >= 0.78, gr[{"rand", "meet"}] <= 0.6 || gr[{"twin", "join"}] <= 0.6]];
Print["H75 rand level Lambda/N at 2000 = ", rnd@lev[{"rand", "meet"}], " against Pratt ", rnd@lp, " (ratio ", rnd[lev[{"rand", "meet"}]/lp], "): p - 1 matters for the level: ",
  verdict[lev[{"rand", "meet"}] <= 0.5 lp, lev[{"rand", "meet"}] >= 0.8 lp]];
Print["H76 twin join level = ", rnd@lev[{"twin", "join"}], " (ratio ", rnd[lev[{"twin", "join"}]/lp], "): reproduces the Pratt level: ", verdict[lev[{"twin", "join"}] >= 0.8 lp, lev[{"twin", "join"}] <= 0.5 lp]];
Print["H77 dip at c = 8, D8 = L_8/Sqrt[L_7 L_9]: ", Table[ch -> rnd@d8[ch], {ch, charts}], ": 2-adic origin: ",
  With[{dj = d8[{"twin", "join"}], dr = d8[{"rand", "meet"}]}, If[! NumericQ[dj] || ! NumericQ[dr], "NOT EVALUABLE (too few points)", verdict[dj <= 0.78 && dr >= 0.90, dr <= 0.78 || dj >= 0.90]]]];
Print["H78 enrichment over null C on c = 4..10 (geometric mean of L_c/E_C): ", Table[ch -> rnd@enr[ch], {ch, charts}], ": generic (rand): ", verdict[enr[{"rand", "meet"}] >= 1.4, enr[{"rand", "meet"}] <= 1.1]];
Print["rank correlation of the profile L_c (c = 2..10) with Pratt's: ", Table[ch -> rnd@SpearmanRho[N@P[ch]["snap"][2000]["Lc"], N@P[{"pratt", "meet"}]["snap"][2000]["Lc"]], {ch, Rest@charts}]];
(* ---------- sides, size of the meet ---------- *)
S = Get[FileNameJoin[{data, "twin-side-N400.m"}]]; ss = {50, 100, 200, 400};
Print["=== sides of the median triangle, size of the meet ==="];
ex[sys_] := Log2 /@ Ratios[N[(S[sys]["sides"] /@ ss)[[All, 2]]]];
Do[Print[sys, ": |S_N| (g = 1 - a), N = ", ss, ": ", (S[sys]["sides"] /@ ss)[[All, 2]], "  local exponents ", rnd@ex[sys], "  overall ", rnd[Log[N[S[sys]["sides"][400][[2]]/S[sys]["sides"][50][[2]]]]/Log[8.]],
   "  sides {g = a, g = 1 - a, g = 1} at 200: ", S[sys]["sides"][200][[;; 3]], "  share of F_N on g = 1 - a: ", rnd[N[#[[2]]/#[[4]]] & /@ (S[sys]["sides"] /@ ss)],
   "\n    theta quartiles ", rnd@S[sys]["theta"], " min ", rnd@S[sys]["thetaMin"], " share of meets < 1 ", rnd@S[sys]["thetaNeg"], "  e_2/log n ", rnd@S[sys]["FoverLog"], "  share of log n in the 2-coordinate ", rnd@S[sys]["share2"]], {sys, {"pratt", "rand", "twin"}}];
Print["anchor: Pratt |S_N| = {57, 137, 342, 828}: ", (S["pratt"]["sides"] /@ ss)[[All, 2]] === {57, 137, 342, 828}, "; sides at 200 = {342, 342, 96}: ", S["pratt"]["sides"][200][[;; 3]] === {342, 342, 96},
  "; theta quartiles = {0.85, 0.91, 0.97}: ", Max[Abs[S["pratt"]["theta"] - {0.85, 0.91, 0.97}]] < 0.006, "; e_2/log n = 1.21: ", Abs[S["pratt"]["FoverLog"] - 1.21] < 0.006];
h79[sys_] := verdict[AllTrue[ex[sys], 1.05 <= # <= 1.55 &], ! (0.9 <= Log[N[S[sys]["sides"][400][[2]]/S[sys]["sides"][50][[2]]]]/Log[8.] <= 1.7)];
Print["H79 growth of |S_N| in rand: ", h79["rand"], ";  H80 in twin: ", h79["twin"]];
Print["H81 g = 1 is the rarest side at N = 200: ", verdict[AllTrue[{"rand", "twin"}, S[#]["sides"][200][[3]] < S[#]["sides"][200][[2]] &], AnyTrue[{"rand", "twin"}, S[#]["sides"][200][[3]] > S[#]["sides"][200][[2]] &]]];
Print["H82 the meet of two integers is typically large (median theta): rand ", rnd@S["rand"]["theta"][[2]], ", twin ", rnd@S["twin"]["theta"][[2]], ": generic: ",
  verdict[S["rand"]["theta"][[2]] >= 0.80 && S["twin"]["theta"][[2]] >= 0.80, S["rand"]["theta"][[2]] <= 0.60 && S["twin"]["theta"][[2]] <= 0.60]];
