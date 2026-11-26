(* Evaluation of probe 11 by the pre-registered criteria (lines-null-and-diamonds.md, section 3); written before the run *)
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
ns = {100, 120, 140}; R = AssociationMap[Get[FileNameJoin[{data, "probe11-N" <> IntegerString[#, 10, 3] <> ".m"}]] &, ns];
rnd[x_] := x /. r_?NumericQ :> N[Round[r, 1/100]];
prim[null_] := If[MemberQ[{"C", "S"}, null], "Eex", "Emc"];
rho[n_, ch_, nu_] := R[n][{ch, "actual"}]["max"]/Median[R[n][{ch, nu}]["max"]];
(* T1: median over replicates of the median ratio on the replicate's 10 longest distinct generic lines *)
t1[n_, ch_, nu_, key_] := Median[Median[#[[All, "act"]]/#[[All, key]]] & /@ R[n][{ch, nu}]["perRep"]];
t1q[n_, ch_, nu_] := Quantile[Median[#[[All, "act"]]/#[[All, prim[nu]]]] & /@ R[n][{ch, nu}]["perRep"], {1/4, 3/4}];
verdict[vals_, lo_, hi_] := Which[AllTrue[vals, # <= lo &], "<= " <> ToString[lo] <> " at every N", AllTrue[vals, # >= hi &], ">= " <> ToString[hi] <> " at every N", True, "between"];
Print["=== rho = actual longest generic / median null longest generic; T1 = median ratio actual/E on the null's top-10 lines ==="];
Do[Print[ch, " null ", nu, ":  rho ", rnd[rho[#, ch, nu] & /@ ns], "  [", verdict[rho[#, ch, nu] & /@ ns, 0.80, 0.90], "]   T1 ", rnd[t1[#, ch, nu, prim[nu]] & /@ ns],
   " IQR ", rnd[t1q[#, ch, nu] & /@ ns], "  [", verdict[t1[#, ch, nu, prim[nu]] & /@ ns, 0.80, 0.95], "]",
   If[MemberQ[{"C", "S"}, nu], "   T1 by Monte Carlo E " <> ToString[rnd[t1[#, ch, nu, "Emc"] & /@ ns]], ""],
   "   moved ", rnd[Mean[R[#][{ch, nu}]["moved"]] & /@ ns], "  above support ", rnd[Mean[R[#][{ch, nu}]["above"]] & /@ ns]],
 {cn, {{"meet", "C"}, {"meet", "S"}, {"meet", "CmS"}, {"meet", "R"}, {"meet", "X"}, {"jan", "C"}, {"jan", "R"}, {"jan", "CmR"}}}, {ch, {cn[[1]]}}, {nu, {cn[[2]]}}];
Print["actual longest generic line: meet ", R[#][{"meet", "actual"}]["max"] & /@ ns, "  jan ", R[#][{"jan", "actual"}]["max"] & /@ ns];
Print["H52 (Jan's chart, null C): rho in [0.62, 0.78] at every N: ", AllTrue[ns, 0.62 <= rho[#, "jan", "C"] <= 0.78 &], "; outside [0.55, 0.85] at some N: ", AnyTrue[ns, ! (0.55 <= rho[#, "jan", "C"] <= 0.85) &]];
Print["=== pooled distinct lines by family (P through (1/2,1/2), A through (1/2,0), B through (-1,0)/(2,0), O other): {lines, median act/E} ==="];
Do[Print[ch, " null ", nu, " N=", n, ": ", With[{pl = Select[R[n][{ch, nu}]["pooled"], NumericQ[#[prim[nu]]] &]},
     Association[# -> With[{s = Select[pl, Function[x, x["family"] === #]]}, {Length@s, If[s === {}, "-", rnd@Median[#["act"]/#[prim[nu]] & /@ s]]}] & /@ {"P", "A", "B", "O"}]],
   "  all: ", With[{pl = Select[R[n][{ch, nu}]["pooled"], NumericQ[#[prim[nu]]] &]}, {Length@pl, rnd@Median[#["act"]/#[prim[nu]] & /@ pl]}]],
 {cn, {{"meet", "C"}, {"meet", "S"}, {"meet", "CmS"}, {"meet", "R"}, {"meet", "X"}, {"jan", "C"}, {"jan", "R"}, {"jan", "CmR"}}}, {ch, {cn[[1]]}}, {nu, {cn[[2]]}}, {n, ns}];
Print["=== the actual set's own top-10 lines: median act/E ==="];
Do[Print[ch, " null ", nu, ": ", rnd[Function[n, Median[#["act"]/#[prim[nu]] & /@ R[n][{ch, nu}]["actTop"]]] /@ ns], "  families ", Counts[R[140][{ch, nu}]["actTop"][[All, "family"]]]],
 {cn, {{"meet", "C"}, {"meet", "S"}, {"meet", "CmS"}, {"meet", "R"}, {"meet", "X"}, {"jan", "C"}, {"jan", "R"}, {"jan", "CmR"}}}, {ch, {cn[[1]]}}, {nu, {cn[[2]]}}];
Print["=== pair mass, per cent of all pairs: {rays (0,0), rays (1,0), horizontal, generic >= 3, generic >= L/2, generic >= 3L/4}, L = actual longest ==="];
Do[Print[ch, " N=", n, " thresholds ", R[n][{ch, "actual"}]["thr"], "\n   actual ", Round[100 R[n][{ch, "actual"}]["shares"], .001],
   StringJoin[Table["\n   null " <> nu <> " " <> ToString[Round[100 Mean[R[n][{ch, nu}]["shares"]], .001]], {nu, If[ch === "meet", {"C", "S", "CmS", "R", "X"}, {"C", "R", "CmR"}]}]]], {ch, {"meet", "jan"}}, {n, ns}];
(* H57: D_forced = forced mass(actual) - forced mass(null C), D_long = long generic mass(null C) - long generic mass(actual), meet chart *)
Print["H57 (meet, null C): {D_forced, D_long(L/2)} in per cent of pairs: ", Table[With[{a = R[n][{"meet", "actual"}]["shares"], c = Mean[R[n][{"meet", "C"}]["shares"]]},
    Round[100 {Total[a[[;; 3]]] - Total[c[[;; 3]]], c[[5]] - a[[5]]}, .0001]], {n, ns}]];
Print["H57 the same against null X (rays through (0,0) kept): ", Table[With[{a = R[n][{"meet", "actual"}]["shares"], c = Mean[R[n][{"meet", "X"}]["shares"]]},
    Round[100 {Total[a[[;; 3]]] - Total[c[[;; 3]]], c[[5]] - a[[5]]}, .0001]], {n, ns}]];
Print["H58 support against the matched control: rho_S - rho_CmS ", rnd[(rho[#, "meet", "S"] - rho[#, "meet", "CmS"]) & /@ ns], "   T1_S - T1_CmS ", rnd[(t1[#, "meet", "S", "Emc"] - t1[#, "meet", "CmS", "Emc"]) & /@ ns],
  ";  Jan: rho_R - rho_CmR ", rnd[(rho[#, "jan", "R"] - rho[#, "jan", "CmR"]) & /@ ns], "   T1_R - T1_CmR ", rnd[(t1[#, "jan", "R", "Emc"] - t1[#, "jan", "CmR", "Emc"]) & /@ ns]];
Print["rays through (0,0) in the half a < 1/2: actual ", R[#][{"meet", "actual"}]["rays"] & /@ ns, "; nulls ", Table[nu -> (N@Mean[R[#][{"meet", nu}]["rays"]] & /@ ns), {nu, {"C", "S", "CmS", "R", "X"}}]];
