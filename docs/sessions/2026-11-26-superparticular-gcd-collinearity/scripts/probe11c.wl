(* Pre-registered probe 11c (lines-null-and-diamonds.md, section 3b): is the per-line depletion stable in N?
   Fixed lines (chosen at N = 140 by probe 11), exact expectations, no pair enumeration: N = 140, 200, 400, 800, 1600. *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
nmax = 1600; nlist = {140, 200, 400, 800, 1600};
ce[1] = <||>; Do[With[{p = FactorInteger[m][[1, 1]]}, ce[m] = Merge[{ce[m/p], <|p -> 1|>, ce[p - 1]}, Total]], {m, 2, nmax}];
sg[k_, b_] := With[{c1 = ce[k], c2 = ce[b]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
(* Jan's g times q: same-sign minimum of the coordinates of k/q and (q - k)/q *)
gJ[k_, q_] := With[{ea = Merge[{ce[k], -ce[q]}, Total], eb = Merge[{ce[q - k], -ce[q]}, Total]},
   q Times @@ KeyValueMap[With[{u = #2, v = Lookup[eb, #1, 0]}, If[u v > 0, (#1/(#1 - 1))^(Sign[u] Min[Abs[u], Abs[v]]), 1]] &, ea]];
below[t_, s_] := IntegerQ[t] && t >= 1 && AllTrue[Normal@ce[t], #[[2]] <= Lookup[ce[s], #[[1]], 0] &];
normLine[l_] := With[{g = GCD @@ l}, With[{t = l/g}, t Sign[SelectFirst[t, # != 0 &]]]];
mirrorLine[{l1_, l2_, l3_}] := normLine[{-l1, l2, l1 + l3}];
midCount[{l1_, l2_, l3_}] := Boole[l1 + l2 + 2 l3 == 0];
(* fixed lines: the 12 pooled lines of probe 11 at N = 140 with the highest exact expectation *)
r140 = Get[FileNameJoin[{data, "probe11-N140.m"}]];
top12[key_] := Take[SortBy[r140[key]["pooled"], -#["Eex"] &], 12];
sets = <|"meet C" -> top12[{"meet", "C"}], "meet S" -> top12[{"meet", "S"}], "jan C" -> top12[{"jan", "C"}]|>;
(* class data *)
prep[chart_] := Table[Module[{ks = Select[Range[1, Ceiling[q/2] - 1], CoprimeQ[#, q] &], vs, d, w, hist},
    vs = If[chart === "meet", sg[#, q - #] & /@ ks, gJ[#, q] & /@ ks];
    If[chart === "meet",
     hist = Accumulate[BinCounts[vs, {1, q + 1, 1}]]; d = hist[[ks]] - Range[Length@ks] + 1; w = N[1 - 1/d];
     <|"q" -> q, "ks" -> ks, "vs" -> vs, "cnt" -> Counts[vs], "n" -> Length@ks, "d" -> d,
      "PZ" -> Prepend[Accumulate[1 - Unitize[w]], 0], "PL" -> Prepend[Accumulate[Log[w + (1 - Unitize[w])]], 0.],
      "less" -> Prepend[Most@Accumulate[BinCounts[ks, {1, q + 1, 1}]], 0]|>,
     <|"q" -> q, "ks" -> ks, "vs" -> vs, "cnt" -> Counts[vs], "n" -> Length@ks|>]], {q, 3, nmax}];
(* per class and line: {hits, E_C, E_S, E_C at lattice-admissible targets, E_C at targets above k} *)
contrib[{l1_, l2_, l3_}, cl_, meet_] := Module[{ks = cl["ks"], t, mult, idx, eS = 0., adm = 0, ab = 0},
  t = -(l1 ks + l3 cl["q"])/l2; mult = Lookup[cl["cnt"], t, 0]; idx = Flatten@Position[mult, _?Positive, {1}, Heads -> False];
  If[meet, Do[With[{ti = t[[i]], ki = ks[[i]]},
     If[ti <= ki, With[{j0 = cl["less"][[ti]] + 1},
       eS += mult[[i]] If[cl["PZ"][[i]] - cl["PZ"][[j0]] > 0, 0., Exp[cl["PL"][[i]] - cl["PL"][[j0]]]]/cl["d"][[i]]], ab += mult[[i]]];
     If[below[ti, cl["vs"][[i]]], adm += mult[[i]]]], {i, idx}]];
  {Count[cl["vs"] - t, 0], Total[mult]/cl["n"], eS, adm/cl["n"], ab/cl["n"]}];
out = <||>;
Do[Module[{chart = First@StringSplit[key], pr, tab},
   pr = prep[chart];
   tab = Table[With[{l = ln["line"]}, Module[{acc = {0, 0, 0., 0, 0}, snap = {}},
       Do[acc += contrib[l, cl, chart === "meet"] + contrib[mirrorLine[l], cl, chart === "meet"];
        If[MemberQ[nlist, cl["q"]], AppendTo[snap, N[acc + midCount[l] {1, 1, 1, 1, 0}]]], {cl, pr}];
       <|"line" -> l, "family" -> ln["family"], "E140" -> ln["Eex"], "act140" -> ln["act"], "snap" -> snap|>]], {ln, sets[key]}];
   out[key] = tab;
   Print["=== ", key, " (12 fixed lines) ==="];
   Print["  check at N = 140 against probe 11: actual ", tab[[All, "snap"]][[All, 1, 1]] == tab[[All, "act140"]], "  expectation ",
    Max@Abs[tab[[All, "snap"]][[All, 1, If[key === "meet S", 3, 2]]] - tab[[All, "E140"]]] < 10^-6];
   Do[With[{sn = tab[[All, "snap"]][[All, i]]}, Print["  N=", nlist[[i]], ": median actual/E_C ", Round[Median[sn[[All, 1]]/sn[[All, 2]]], .001],
       If[chart === "meet", "   median actual/E_S " <> ToString@Round[Median[sn[[All, 1]]/sn[[All, 3]]], .001] <>
         "   E_C share at lattice-admissible targets " <> ToString@Round[Median[sn[[All, 4]]/sn[[All, 2]]], .001] <>
         "   E_C share above k " <> ToString@Round[Median[sn[[All, 5]]/sn[[All, 2]]], .001], ""],
       "   quartiles of the primary ratio ", Round[Quantile[sn[[All, 1]]/sn[[All, If[key === "meet S", 3, 2]]], {1/4, 3/4}], .01],
       "   max actual ", Max[sn[[All, 1]]], "  max E ", Round[Max[sn[[All, If[key === "meet S", 3, 2]]]], .1]]], {i, Length@nlist}];
   Print["  U(1600) - U(140) = ", Round[Median[#[[5, 1]]/#[[5, If[key === "meet S", 3, 2]]] & /@ tab[[All, "snap"]]] - Median[#[[1, 1]]/#[[1, If[key === "meet S", 3, 2]]] & /@ tab[[All, "snap"]]], .001]]],
 {key, Keys@sets}];
Put[out, FileNameJoin[{data, "probe11c-fixed-lines.m"}]];
