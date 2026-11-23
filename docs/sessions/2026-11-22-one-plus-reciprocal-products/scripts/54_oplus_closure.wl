(* ⊕-closure of seed sets: G1 plot, G2 cone count, G3 first empty interval, G4 seeds {1, 1/a}.
   See oplus-closure-density.md §2. *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
dir = DirectoryName[$InputFileName] <> "../";
fig = dir <> "figures/"; If[!DirectoryQ[fig], CreateDirectory[fig]];
prod[l_] := Times @@ (1 + 1/l);

seed[lst_] := # -> SuperparticularRepresentation[1 + #, Method -> "MinimalSum"] & /@ lst;
iterOrig[set_] := DeleteDuplicatesBy[Join[set, (1 + Keys@#1 + Keys@#2 + Keys@#1 Keys@#2 ->
      Sort@Join[Values@#1, Values@#2]) & @@ # & /@ Subsets[set, {2}]], Keys];
iterFix[set_] := DeleteDuplicatesBy[Join[set, (Keys@#1 + Keys@#2 + Keys@#1 Keys@#2 ->
      Sort@Join[Values@#1, Values@#2]) & @@ # & /@ Join[Subsets[set, {2}], {#, #} & /@ set]], Keys];

(* ---- G1 ---- *)
s0 = seed[{1/1, 1/2, 1/3}];
orig = Nest[iterOrig, s0, 4]; fix = Nest[iterFix, s0, 4];
Print["G1 sizes orig/fix: ", Length /@ {orig, fix}];
Print["G1 fix consistent (key == prod-1): ", AllTrue[fix, Keys[#] == prod[Values[#]] - 1 &]];
Print["G1 orig consistent: ", Count[orig, r_ /; Keys[r] == prod[Values[r]] - 1], " of ", Length[orig]];
ko = Sort@Keys@orig; kf = Sort@Keys@fix;
Print["G1 ranges orig/fix: ", N@{Min[ko], Max[ko]}, " ", N@{Min[kf], Max[kf]}];
maxRatioGap[k_] := Max[Ratios[k]];
Print["G1 max consecutive ratio orig/fix: ", N@{maxRatioGap[ko], maxRatioGap[kf]}];
Export[fig <> "54_sorted_keys.png", GraphicsGrid[{
    {ListPlot[ko, PlotLabel -> "original (1+x⊕y, no self-pairs)"], ListPlot[kf, PlotLabel -> "corrected ⊕, depth 4"]},
    {ListLogPlot[ko, PlotLabel -> "original, log"], ListLogPlot[kf, PlotLabel -> "corrected, log"]}},
   ImageSize -> 900]];

(* ---- G2 ---- *)
coneSet[X_] := Module[{T = Log[X]}, Select[Flatten[Table[{a, b},
      {b, -Floor[T/Log[4/3]] - 1, Floor[T/Log[3/2]] + 1}, {a, -2 Abs[b] - 2, Floor[(T - b Log[3])/Log[2]] + 1}], 1],
    #[[1]] + #[[2]] >= 0 && #[[1]] + 2 #[[2]] >= 0 && # =!= {0, 0} && 2^#[[1]] 3^#[[2]] <= X &]];
(* depth-4 corrected set must lie in the cone *)
Print["G2 depth-4 keys inside cone: ", AllTrue[kf + 1, Module[{f = FactorInteger[#], e2, e3},
     e2 = Total@Cases[f, {2, e_} :> e]; e3 = Total@Cases[f, {3, e_} :> e];
     Times @@ (Power @@@ f) == 2^e2 3^e3 && e2 + e3 >= 0 && e2 + 2 e3 >= 0] &]];
Do[With[{c = Length@coneSet[10^p], T = Log[10.^p]},
   Print["G2 X=10^", p, " count=", c, " formula=", T^2/(2 Log[4/3] Log[3/2]), " ratio=", c/(T^2/(2 Log[4/3] Log[3/2]))]],
  {p, {6, 12, 24, 48}}];

(* ---- G3 / G4: first n >= 1 with [n+1, n+2] free of M (values v = elements of M, sorted, exact) ---- *)
firstEmpty[v_, Y_] := Module[{w = Sort@DeleteDuplicates@Select[v, # <= Y &], cand},
  cand = Join[If[First[w] > 3, {1}, {}],
    Table[If[Floor[w[[i]]] + 2 < w[[i + 1]], Floor[w[[i]]], Nothing], {i, Length[w] - 1}]];
  cand = Select[cand, # >= 1 && # + 2 <= Y &];
  If[cand === {}, Missing["none below", Y], Min[cand]]];
nonemptyFrac[v_, N0_] := Module[{w = Sort@Select[v, # <= N0 + 2 &]},
  N@Count[Range[N0], n_ /; Length[Select[w, n + 1 <= # <= n + 2 &, 1]] > 0]/N0];
vJan[Y_] := 2^#[[1]] 3^#[[2]] & /@ coneSet[Y];
Print["G3 first empty n (Jan seeds): ", firstEmpty[vJan[10^4], 10^4]];
Print["G3 nonempty fraction N=100,1000,10000: ", nonemptyFrac[vJan[10^4 + 2], #] & /@ {100, 1000, 10000}];

(* seeds {1, 1/a}: values 2^m (1+1/a)^j; seeds {1/a}: (1+1/a)^j *)
vPair[a_, Y_] := Flatten@Table[2^m (1 + 1/a)^j, {m, 0, Floor@Log2[Y]}, {j, 0, Floor[Log[Y/2^m]/Log[1 + 1/a]]}] // Rest;
vSingle[a_, Y_] := Table[(1 + 1/a)^j, {j, 1, Floor[Log[Y]/Log[1 + 1/a]]}];
res = Table[Module[{Y = Ceiling[3 a Log[a + 1] + 20], nP, nS},
    nP = firstEmpty[vPair[a, Y], Y]; While[MissingQ[nP], Y *= 2; nP = firstEmpty[vPair[a, Y], Y]];
    nS = firstEmpty[vSingle[a, 4 a + 20], 4 a + 20];
    {a, nS, nP, N[nP/(a Log[a])]}], {a, Join[Range[2, 30], Range[40, 200, 10]]}];
Print["G4 {a, n*(1/a alone), n*(1, 1/a), n*/(a ln a)}:"]; Print /@ res;
Print["G4 ratio range a>=2: ", MinMax[res[[All, 4]]]];
Export[fig <> "54_first_empty.png", ListLogLogPlot[{res[[All, {1, 2}]], res[[All, {1, 3}]]},
   PlotLegends -> {"seeds {1/a}", "seeds {1, 1/a}"}, AxesLabel -> {"a", "n*"}, ImageSize -> 500]];
