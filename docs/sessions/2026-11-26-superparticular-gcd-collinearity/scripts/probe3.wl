(* Pre-registered probe 3 (README section 16): within-class variability of each prime's common coordinate *)
dir = DirectoryName[$InputFileName];
Get[FileNameJoin[{dir, "collinear.wl"}]];
(* same-sign common coordinate of a and 1 - a at p (Jan's g) *)
cp[a_, p_] := With[{u = Lookup[co[a], p, 0], v = Lookup[co[1 - a], p, 0]}, If[u v > 0, Sign[u] Min[Abs[u], Abs[v]], 0]];
primes = {2, 3, 5, 7, 11, 13, 17, 19, 23};
delta100 = <|5 -> 0.23, 7 -> 0.07, 11 -> 0.12, 13 -> -0.02, 23 -> 0.06|>;  (* run 7, single removals, N = 100 *)
Do[Module[{fs = Select[FareySequence[n], 0 < # < 1 &], cls, V, W},
   cls = GatherBy[fs, Denominator];
   (* class-size weighted mean of the within-class variance; W on the log scale, weight Log[p/(p-1)] *)
   V = Association@Table[p -> N[Total[(Length[#] Variance[N[cp[#1, p] & /@ #]]) & /@ Select[cls, Length@# > 1 &]]/Total[Length /@ Select[cls, Length@# > 1 &]]], {p, primes}];
   W = Association@Table[p -> V[p] Log[p/(p - 1.)]^2, {p, primes}];
   Print["N=", n, " within-class variance V_p: ", Round[V, .001]];
   Print["   log-weighted W_p: ", Round[W, .0001]];
   If[n == 100, Print["   Spearman(V, Delta) over {5,7,11,13,23}: ", Round[SpearmanRho[Lookup[V, Keys@delta100], Values@delta100], .01],
     "   Spearman(W, Delta): ", Round[SpearmanRho[Lookup[W, Keys@delta100], Values@delta100], .01]]]], {n, {60, 100}}];
