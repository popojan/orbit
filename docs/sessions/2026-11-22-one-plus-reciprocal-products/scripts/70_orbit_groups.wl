(* superparticular-gcd.md §6: M1 (unit subgroups on Z/n), F1 (forest automorphisms) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
T = SuperparticularAddress;
rad[n_] := Times @@ FactorInteger[n][[All, 1]]; rad[1] = 1;
Dset[n_] := Dset[n] = Select[Range[n], Divisible[T[n], T[#]] &];
w[n_] := Sort[#/rad[#] & /@ Dset[n]];
(* M1: all subgroups of the unit group, as closures of generating sets of size <= 3 *)
units[n_] := Select[Range[0, n - 1], CoprimeQ[#, n] &];
closure[n_, gens_] := FixedPoint[Union[#, Flatten@Outer[Mod[#1 #2, n] &, #, gens]] &, {Mod[1, n]}];
subgroups[n_] := Module[{u = units[n], s},
  s = Union[{closure[n, {}]}, closure[n, {#}] & /@ u];
  s = Union[s, Flatten[Table[closure[n, Union[a, b]], {a, s}, {b, s}], 1]];
  s = Union[s, Flatten[Table[closure[n, Union[a, b]], {a, s}, {b, s}], 1]]; s];
orbitSizes[n_, H_] := Sort[Length /@ ConnectedComponents@Graph[Range[0, n - 1], Flatten@Table[UndirectedEdge[x, Mod[h x, n]], {x, 0, n - 1}, {h, H}]]];
m1 = Select[Range[1, 100], Function[n, AnyTrue[subgroups[n], orbitSizes[n, #] == w[n] &]]];
Print["M1 n <= 100 realised by a unit subgroup: ", m1];
(* F1: Aut-orbits of ideals via canonical forms *)
forest[1] = {};
forest[n_] := forest[n] = Join @@ (ConstantArray[{#[[1]], forest[#[[1]] - 1]}, #[[2]]] & /@ Reverse@FactorInteger[n]);
idealsF[f_] := Tuples[idealsT /@ f];
idealsT[{p_, ch_}] := Prepend[{"Part", #} & /@ idealsF[ch], "Full"];
canT[{p_, ch_}, "Full"] := {p, "F"}; canT[{p_, ch_}, {"Part", j_}] := {p, "P", canF[ch, j]};
canF[f_, i_] := Sort@MapThread[canT, {f, i}]; canF[{}, {}] = {};
autOrbits[n_] := Sort@Values@Counts[canF[forest[n], #] & /@ idealsF[forest[n]]];
(* refinement: can the class sizes be grouped so that each group sums to one Aut-orbit size? necessary for any subgroup *)
refinable[orb_, cls_] := Module[{rec, c = Sort[cls, Greater]},
  rec[k_, t_] := rec[k, t] = If[k > Length[c], AllTrue[t, # == 0 &],
     AnyTrue[DeleteDuplicates@Select[t, # >= c[[k]] &], Function[x, rec[k + 1, Sort@ReplacePart[t, FirstPosition[t, x] -> x - c[[k]]]]]]];
  rec[1, Sort[orb]]];
res = Table[With[{o = autOrbits[n], c = w[n]}, {n, Which[o == c, "aut", ! refinable[o, c], "none", True, "undecided"]}], {n, 1, 64}];
Print["F1 Aut(F(n)) itself works: ", Select[res, #[[2]] == "aut" &][[All, 1]]];
Print["F1 provably no subgroup: ", Select[res, #[[2]] == "none" &][[All, 1]]];
Print["F1 undecided: ", Select[res, #[[2]] == "undecided" &][[All, 1]]];
Print["F1 multiples of 8 all 'none': ", AllTrue[Select[res, Divisible[#[[1]], 8] &], #[[2]] == "none" &]];
Print["both models fail (M1 no, F1 none), n <= 64: ", Select[Range[64], ! MemberQ[m1, #] && res[[#, 2]] == "none" &]];
Print["some model works, n <= 64: ", Select[Range[64], MemberQ[m1, #] || res[[#, 2]] == "aut" &]];
