(* Post hoc (G4 failed as stated): predict n*(a) for seeds {1, 1/a} from the gaps of {m θ mod 1}, θ = ln2/ln(1+1/a).
   Near y the log-values of 2^m (1+1/a)^j are log y − (m ln2 mod ε), m = 0..⌊log2 y⌋, ε = ln(1+1/a), so the additive
   gap ≈ y ε g(⌊log2 y⌋), g(K) = largest gap of {m θ mod 1 : 0 <= m <= K} on the circle. *)
dir = DirectoryName[$InputFileName] <> "../";
g[θ_, K_] := Module[{p = Sort@Mod[θ Range[0, K], 1]}, Max[Append[Differences[p], 1 + First[p] - Last[p]]]];
pred[a_] := Module[{ε = N[Log[1 + 1/a], 30], θ, y = 2.},
  θ = N[Log[2], 30]/ε; While[y ε g[θ, Floor@Log2[y]] <= 1, y += 1]; y];
data = Import[dir <> "data/54_output.txt", "Lines"];
res = ToExpression /@ Select[data, StringMatchQ[#, "{" ~~ __ ~~ "}"] && StringCount[#, ","] == 3 &];
tab = {#[[1]], #[[3]], Round@pred[#[[1]]], N[Log[2]/Log[1 + 1/#[[1]]]]} & /@ res;
Print["{a, n* actual, n* predicted, θ}"]; Print /@ tab;
Print["log-ratio actual/pred: min/max/median ", N@{Min[#], Max[#], Median[#]} &[Log[tab[[All, 2]]/tab[[All, 3]]]]];
Print["corr(log actual, log pred) = ", Correlation[N@Log@tab[[All, 2]], N@Log@tab[[All, 3]]]];
Print["corr(log actual/(a ln a), log dist(θ, Z)) = ",
  Correlation[N@Log[tab[[All, 2]]/(tab[[All, 1]] Log[tab[[All, 1]]])], N@Log[Abs[tab[[All, 4]] - Round[tab[[All, 4]]]]]]];
Export[dir <> "figures/55_actual_vs_pred.png", ListLogLogPlot[tab[[All, {3, 2}]], AxesLabel -> {"predicted", "actual n*"},
   Epilog -> {Dashed, Line[{{Log[5], Log[5]}, {Log[3000], Log[3000]}}]}, ImageSize -> 400]];
(* relabel the G1 figure (the ⊕ glyph did not render in 54) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
seed[lst_] := # -> SuperparticularRepresentation[1 + #, Method -> "MinimalSum"] & /@ lst;
iterOrig[set_] := DeleteDuplicatesBy[Join[set, (1 + Keys@#1 + Keys@#2 + Keys@#1 Keys@#2 ->
      Sort@Join[Values@#1, Values@#2]) & @@ # & /@ Subsets[set, {2}]], Keys];
iterFix[set_] := DeleteDuplicatesBy[Join[set, (Keys@#1 + Keys@#2 + Keys@#1 Keys@#2 ->
      Sort@Join[Values@#1, Values@#2]) & @@ # & /@ Join[Subsets[set, {2}], {#, #} & /@ set]], Keys];
s0 = seed[{1/1, 1/2, 1/3}];
ko = Sort@Keys@Nest[iterOrig, s0, 4]; kf = Sort@Keys@Nest[iterFix, s0, 4];
Export[dir <> "figures/54_sorted_keys.png", GraphicsGrid[{
    {ListPlot[ko, PlotLabel -> "original: 1+(x(+)y), no self-pairs"], ListPlot[kf, PlotLabel -> "corrected x(+)y, depth 4"]},
    {ListLogPlot[ko, PlotLabel -> "original, log"], ListLogPlot[kf, PlotLabel -> "corrected, log"]}}, ImageSize -> 900]];
