(* Run: wolframscript -file 01_identities_and_constants.wl — tests R1-R3 of ../README.md *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "common.wl"}]];
cMax = 6; nMax = 2048; tol = 10^-7; prec = 60;
sets = Join @@ Table[stepSets[c], {c, 1, cMax}];
Print["step sets with c <= ", cMax, ": ", Length[sets]];

(* R3: algebra *)
algOK[sp_] := Module[{m = Max[sp] - 1, q = qPoly[sp, u], tt = tPoly[sp, t]},
  {Expand[kernelPoly[sp, u] + (u - 1)^2 q] === 0,
   Expand[u^m (tt /. t -> u + 1/u) - q] === 0,
   (tt /. t -> 2) == sumSq[sp] && (tt /. t -> -2) == nOdd[sp],
   m == 0 || Discriminant[q, u] == sumSq[sp] nOdd[sp] Discriminant[tt, t]^2}];
alg = algOK /@ sets;
Print["R3a kernel = -(u-1)^2 Q:            ", AllTrue[alg, #[[1]] &]];
Print["R3a Q = u^m T(u+1/u):               ", AllTrue[alg, #[[2]] &]];
Print["R3b T(2) = sum s^2, T(-2) = #odd:   ", AllTrue[alg, #[[3]] &]];
Print["R3b disc Q = sum s^2 #odd disc T^2: ", AllTrue[alg, #[[4]] &]];

(* R1, R2: the constant from the roots, two ways *)
consts[sp_] := Module[{k = Length[sp], q = qPoly[sp, u], rts, small, large},
  rts = If[Max[sp] == 1, {}, u /. NSolve[q == 0, u, WorkingPrecision -> prec]];
  small = Select[rts, Abs[#] < 1 &]; large = Select[rts, Abs[#] > 1 &];
  {Length[small], Length[large], If[rts === {}, Infinity, Min[Abs[Abs[rts] - 1]]],
   Sqrt[2 k/sumSq[sp]] Times @@ (1 - small), Sqrt[2 k/Times @@ Abs[large]]}];

(* survival probabilities P(S_1..S_n >= 0) (weak) or > 0 (strict), n = 1..nMax, machine precision *)
survival[sp_, n_, strict_] := Module[{c = Max[sp], k = Length[sp], ker, v = {1.}, w, out},
  ker = ConstantArray[0., 2 c + 1];
  Do[ker[[c + 1 + s]] = ker[[c + 1 - s]] = 1./(2 k), {s, sp}];
  out = ConstantArray[0., n];
  Do[w = ListConvolve[ker, v, {1, -1}, 0.];   (* full convolution, first entry = lowest position - c *)
    v = Drop[w, If[strict && i == 1, c + 1, c]];
    out[[i]] = Total[v], {i, n}];
  out];
(* p_n sqrt(pi n) = K + a/n + b/n^2 + ...: two Richardson steps on n, n/2, n/4 *)
extrap[p_] := Module[{a, r1}, a[n_] := p[[n]] Sqrt[Pi n]; r1[n_] := 2 a[n] - a[n/2];
  N[(4 r1[nMax] - r1[nMax/2])/3]];

rows = Table[Module[{cs = consts[sp], kw, ks},
    kw = extrap[survival[sp, nMax, False]]; ks = extrap[survival[sp, nMax, True]];
    {sp, cs[[1]], cs[[2]], N[cs[[3]], 3], N[Re[cs[[4]]], 12], Abs[cs[[4]] - cs[[5]]], kw - Re[cs[[4]]], kw ks - 1}],
   {sp, sets}];
Print["columns: S+, #small, #large, min||y|-1|, K (roots), |K_BF - K_Mahler|, K_DP - K, K_weak K_strict - 1"];
Scan[Print[Row[{#[[1]], #[[2]], #[[3]], #[[4]], #[[5]], ScientificForm[N[#[[6]], 2]], ScientificForm[#[[7]], 2], ScientificForm[#[[8]], 2]}, "  "]] &, rows];
Print["R3  #small = #large = c-1 for all:     ", AllTrue[rows, #[[2]] == #[[3]] == Max[#[[1]]] - 1 &]];
Print["R2  max |K_BF - K_Mahler|:             ", ScientificForm[N[Max[rows[[All, 6]]], 3]]];
Print["R1  max |K_DP - K_BF| (tol ", N[tol], "):   ", ScientificForm[Max[Abs[rows[[All, 7]]]], 3]];
Print["R2  max |K_weak K_strict - 1|:         ", ScientificForm[Max[Abs[rows[[All, 8]]]], 3]];
Print["hand values: K{1,2} - (Sqrt[5]-1) = ", ScientificForm[Select[rows, #[[1]] == {1, 2} &][[1, 5]] - N[Sqrt[5] - 1, 12], 2],
  ",  K{3,4} - 2/plastic^2 = ", ScientificForm[Select[rows, #[[1]] == {3, 4} &][[1, 5]] - N[2/Root[#^3 - # - 1 &, 1]^2, 12], 2]];
