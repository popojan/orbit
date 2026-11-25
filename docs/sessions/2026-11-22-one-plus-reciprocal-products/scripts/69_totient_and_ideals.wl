(* superparticular-gcd.md §5: T1, T2 (totient in seed coordinates), C1-C3 (Pratt-forest ideals) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
R[n_] := SuperparticularRepresentation[n, Method -> "MinimalSum"];
rad[n_] := Times @@ FactorInteger[n][[All, 1]]; rad[1] = 1;
msMinus[a_, b_] := Sort@Fold[Delete[#1, First@FirstPosition[#1, #2]] &, a, b];
Print["T1 R(phi(n)) == R(n) minus {p-1 : p | n}, 2 <= n <= 3000: ",
  Union@Table[R[EulerPhi[n]] == msMinus[R[n], FactorInteger[n][[All, 1]] - 1], {n, 2, 3000}]];
H[n_] := Length@NestWhileList[EulerPhi, n, # > 1 &] - 1;
Print["T2 H(n) == #1's in R(n) + [n odd], 2 <= n <= 10^4: ", Union@Table[H[n] == Count[R[n], 1] + Boole[OddQ[n]], {n, 2, 10^4}]];
(* Pratt forest: tree[p] = {p, forest[p-1]}; forest[n] = trees of prime factors, largest prime first *)
forest[1] = {};
forest[n_] := forest[n] = Join @@ (ConstantArray[{#[[1]], forest[#[[1]] - 1]}, #[[2]]] & /@ Reverse@FactorInteger[n]);
(* ideals: of a tree -> "Full" or {"Part", forest-ideal}; of a forest -> list of tree ideals *)
idealsF[f_] := Tuples[idealsT /@ f];
idealsT[{p_, ch_}] := Prepend[{"Part", #} & /@ idealsF[ch], "Full"];
value[f_, i_] := Times @@ MapThread[If[#2 === "Full", #1[[1]], value[#1[[2]], #2[[2]]]] &, {f, i}]; value[{}, {}] = 1;
kappa[{}, {}] = 1;
kappa[f_, i_] := Module[{P = Max[f[[All, 1]]], pos, j, rest, restI},
  pos = Flatten@Position[f[[All, 1]], P];
  j = Max[0, Flatten@Position[i[[pos]], "Full", {1}]];
  rest = Join[Delete[f, List /@ pos], Join @@ (f[[#, 2]] & /@ pos[[j + 1 ;;]])];
  restI = Join[Delete[i, List /@ pos], Join @@ (i[[#, 2]] & /@ pos[[j + 1 ;;]])];
  P^j kappa[rest, restI]];
T = SuperparticularAddress; Dset[n_] := Dset[n] = Select[Range[n], Divisible[T[n], T[#]] &];
Print["C1 number of ideals == n, n <= 500: ", Union@Table[Length@idealsF[forest[n]] == n, {n, 1, 500}]];
Print["C2 kappa onto D(n), fibres d/rad(d), n <= 300: ", Union@Table[With[{f = forest[n]},
     Sort[Tally[kappa[f, #] & /@ idealsF[f]]] == ({#, #/rad[#]} & /@ Dset[n])], {n, 1, 300}]];
tv = AbsoluteTiming[Print["    value statistic n = 12: ", Sort@Tally[value[forest[12], #] & /@ idealsF[forest[12]]], "; values in D(n) for n <= 300: ",
  Union@Table[SubsetQ[Dset[n], value[forest[n], #] & /@ idealsF[forest[n]]], {n, 1, 300}]]][[1]]; Print["    (", tv, " s)"];
(* C3: orbits = canonical forms; invariant classifier <=> orbits can be grouped into classes of sizes d/rad(d) *)
canT[{p_, ch_}, "Full"] := {p, "F"}; canT[{p_, ch_}, {"Part", j_}] := {p, "P", canF[ch, j]};
canF[f_, i_] := Sort@MapThread[canT, {f, i}]; canF[{}, {}] = {};
(* exact grouping of orbit sizes into classes of the target sizes; memoised on (remaining orbits, sorted residual targets) *)
feasible[sizes_, targets_] := Module[{rec, s = Sort[sizes, Greater]},
  rec[k_, t_] := rec[k, t] = If[k > Length[s], AllTrue[t, # == 0 &],
     AnyTrue[DeleteDuplicates@Select[t, # >= s[[k]] &], Function[x, rec[k + 1, Sort@ReplacePart[t, FirstPosition[t, x] -> x - s[[k]]]]]]];
  If[Total[s] != Total[targets], False, rec[1, Sort[targets]]]];
tc = First@AbsoluteTiming[inv = Table[With[{f = forest[n]}, {n, feasible[Values@Counts[canF[f, #] & /@ idealsF[f]], #/rad[#] & /@ Dset[n]]}], {n, 1, 64}]]; Print["    C3 time ", tc, " s"];
Print["C3 n <= 64 with an automorphism-invariant classifier: ", Select[inv, #[[2]] &][[All, 1]]];
Print["   without: ", Select[inv, ! #[[2]] &][[All, 1]], "; multiples of 8 all without: ", AllTrue[Select[inv, Divisible[#[[1]], 8] &], ! #[[2]] &]];
