(* ::Package:: *)

(* Verification script for docs/learning/lychrel-196.md
   Run: wolframscript -file lychrel-196.wl *)

SeedRandom[196];
report[label_, val_] := Print[If[TrueQ[val], "  PASS  ", "  FAIL  "], label]

rev[n_, g_] := IntegerReverse[n, g]
len[n_, g_] := IntegerLength[n, g]
palQ[n_, g_] := rev[n, g] == n
step[n_, g_] := n + rev[n, g]
(* radical inverse (van der Corput / Monna map on finite expansions) *)
phi[n_, g_] := With[{d = Reverse@IntegerDigits[n, g]}, d . (g^-Range[Length[d]])]
(* digit polynomial, little-endian coefficients: n = P(g) *)
poly[n_, g_, x_] := With[{d = Reverse@IntegerDigits[n, g]}, d . (x^Range[0, Length[d] - 1])]

bases = {2, 3, 7, 10, 16, 26};
sample = Flatten[Table[{RandomInteger[{1, 10^18}], g}, {g, bases}, {400}], 1];

(* --- L1: three descriptions of reversal agree --- *)
report["L1  rev(n) == g^(L-1) P(1/g)   (reciprocal polynomial)",
  AllTrue[sample, rev @@ # == #[[2]]^(len @@ # - 1) (poly[#[[1]], #[[2]], x] /. x -> 1/#[[2]]) &]]
report["L1  rev(n) == g^L phi_g(n)     (mirror image across the radix point)",
  AllTrue[sample, rev @@ # == #[[2]]^(len @@ #) phi @@ # &]]
report["L1  phi_p(p^k - 1) == 1 - p^-k, phi_p(p^k) == p^(-k-1)   (the two ends of Z_p)",
  AllTrue[Tuples[{{2, 3, 7}, Range[1, 12]}], phi[#[[1]]^#[[2]] - 1, #[[1]]] == 1 - #[[1]]^-#[[2]] &&
     phi[#[[1]]^#[[2]], #[[1]]] == #[[1]]^(-#[[2]] - 1) &]]

(* --- L2: palindromes as self-reciprocal polynomials --- *)
report["L2  x^i + x^-i == 2 T_i((x + 1/x)/2), i = 1..14",
  AllTrue[Range[14], FullSimplify[x^# + x^-# - 2 ChebyshevT[#, (x + 1/x)/2]] === 0 &]]
randPal[g_, L_] := Module[{h = RandomInteger[{0, g - 1}, Ceiling[L/2]]}, h[[1]] = RandomInteger[{1, g - 1}];
  FromDigits[Join[h, Reverse@Take[h, Floor[L/2]]], g]]
report["L2  odd length 2m+1:  n == g^m (c_0 + Sum_i c_i 2 T_i((g + 1/g)/2)), c = digits from the middle outwards",
  AllTrue[Flatten[Table[{randPal[g, 2 m + 1], g, m}, {g, bases}, {m, 1, 9}, {20}], 2],
   Function[{n, g, m}, Module[{d = IntegerDigits[n, g]},
      n == g^m (d[[m + 1]] + Sum[d[[m + 1 + i]] 2 ChebyshevT[i, (g + 1/g)/2], {i, 1, m}])]] @@ # &]]
report["L2  even length: every palindrome is divisible by g + 1",
  AllTrue[Flatten[Table[{randPal[g, 2 m], g}, {g, bases}, {m, 1, 9}, {20}], 2], Divisible[#[[1]], #[[2]] + 1] &]]

(* --- L3: one step = symmetrise, then carry --- *)
pairSums[n_, g_] := With[{d = IntegerDigits[n, g]}, d + Reverse[d]]
report["L3  the coefficient list of P + P* is a palindrome and (P + P*)(g) == n + rev(n)",
  AllTrue[sample, With[{s = pairSums @@ #}, s === Reverse[s] && FromDigits[s, #[[2]]] == step @@ #] &]]
report["L3  no carry (all pair sums < g)  ==>  n + rev(n) is a palindrome",
  AllTrue[Flatten[Table[{n, g}, {g, {2, 3, 10}}, {n, 1, 20000}], 1],
   ! (Max[pairSums @@ #] < #[[2]]) || palQ[step @@ #, #[[2]]] &]]
Module[{one = Select[Range[10, 10^5 - 1], palQ[step[#, 10], 10] &], nc},
  nc = Count[one, n_ /; Max[pairSums[n, 10]] < 10];
  Print["      n < 10^5 with n + rev(n) a palindrome: ", Length[one], ", of which without carry ", nc,
    ", with carry ", Length[one] - nc];
  report["L3  counts 15120 / 160", {nc, Length[one] - nc} === {15120, 160}]]

(* --- L4: the two congruences --- *)
report["L4  rev(n) == n (mod g-1)  and  rev(n) == (-1)^(L-1) n (mod g+1)",
  AllTrue[sample, Function[{n, g}, Divisible[rev[n, g] - n, g - 1] &&
       Divisible[rev[n, g] - (-1)^(len[n, g] - 1) n, g + 1]] @@ # &]]

(* --- L5: the trajectory of 196 in base 10 --- *)
traj = NestList[step[#, 10] &, 196, 10000];
report["L5  first terms equal OEIS A006960",
  Take[traj, 12] === {196, 887, 1675, 7436, 13783, 52514, 94039, 187088, 1067869, 10755470, 18211171, 35322452}]
report["L5  no palindrome among the first 10000 iterates", NoneTrue[traj, palQ[#, 10] &]]
report["L5  the first iterate of even length is 1675; every later iterate is divisible by 11",
  SelectFirst[traj, EvenQ[len[#, 10]] &] == 1675 && ! Divisible[traj[[3]], 11] && AllTrue[Drop[traj, 3], Divisible[#, 11] &]]
report["L5  iterate t is 7 * 2^t (mod 9); in particular never divisible by 3",
  AllTrue[Range[0, 10000], Mod[traj[[# + 1]] - 7 PowerMod[2, #, 9], 9] == 0 &] && NoneTrue[traj, Divisible[#, 3] &]]
Print["      digits gained per step over 10000 steps: ", N[(len[Last[traj], 10] - 3)/10000],
  ";  Walker 1990: ", N[Round[10^6/2415836, 10^-5]], ";  VanLandingham 2006: ", N[Round[3 10^8/724756966, 10^-5]],
  ";  Dolbeau 2011: ", N[Round[413930770/10^9, 10^-5]], ";  Sqrt[2]-1 = ", N[Round[Sqrt[2] - 1, 10^-5]]]
report["L5  growth rate within 1% of 0.4139 digits per step",
  Abs[(len[Last[traj], 10] - 3)/10000. - 0.4139] < 0.004]

(* --- L6: base 2, seed 22 = 10110 --- *)
Module[{t2 = NestList[step[#, 2] &, 22, 240]},
  report["L6  after 4k steps: 10, k+1 ones, 01, k+1 zeros (k = 1..60)",
    AllTrue[Range[60], IntegerDigits[t2[[4 # + 1]], 2] === Join[{1, 0}, Table[1, # + 1], {0, 1}, Table[0, # + 1]] &]];
  report["L6  no palindrome among the first 240 iterates", NoneTrue[t2, palQ[#, 2] &]]]
report["L6  every m < 22 reaches a binary palindrome (so 22 is the least seed in base 2)",
  AllTrue[Range[21], AnyTrue[NestList[step[#, 2] &, #, 10], Function[v, palQ[v, 2]]] &]]

(* --- L7: David Seal's sporadic solutions (rec.puzzles, January 1996), instances --- *)
rep[c_, k_] := StringJoin[Table[c, k]]
seal = <|
  4 -> {6, 3, Function[k, "103320200023" <> rep["2", k + 2] <> "302333113230"]},
  11 -> {6, 1, Function[k, "1246277" <> rep["a", k] <> "a170352495681825a5026571a506181864a5143171" <> rep["0", k] <> "0872542"]},
  17 -> {6, 1, Function[k, "10023ab83e3b983cfgec556g4g010" <> rep["0", k] <> "0fgcg10fg505gf020cgf" <> rep["g", k] <>
       "gg11g4f655ddggb299b3d38bb320g"]},
  26 -> {4, 1, Function[k, "1n5ela6c" <> rep["p", k] <> "p6e7" <> rep["0", k] <> "0d59me5n"]}|>;
KeyValueMap[Function[{g, v}, Module[{period = v[[1]], shift = v[[2]], f = v[[3]], ok},
    ok = AllTrue[Range[1, 12], Function[k, Module[{orb = NestList[step[#, g] &, FromDigits[f[k], g], period]},
         Last[orb] == FromDigits[f[k + shift], g] && NoneTrue[orb, palQ[#, g] &]]]];
    report["L7  base " <> ToString[g] <> ": pattern(k) -> pattern(k+" <> ToString[shift] <> ") in " <> ToString[period] <>
      " steps, no palindrome on the way (k = 1..12)", ok]]], seal];

(* --- L8: remarks used in the text --- *)
report["L8  196 = 14^2 = 400 in base 7; 196 + 691 = 887 is prime; 887 + 788 = 1675 = 5^2 67",
  196 == 14^2 && IntegerDigits[196, 7] === {4, 0, 0} && PrimeQ[887] && FactorInteger[1675] === {{5, 2}, {67, 1}}]
report["L8  89 needs 24 steps and ends in 8813200023188",
  NestWhileList[step[#, 10] &, step[89, 10], ! palQ[#, 10] &] // (Length[#] == 24 && Last[#] == 8813200023188 &)]

(* 196 in other bases: steps to the first palindrome (cap 2000) *)
Module[{res = Table[{g, Length[NestWhileList[step[#, g] &, 196, ! palQ[#, g] &, 1, 2000]] - 1}, {g, 2, 16}]},
  Print["      196 in base g -> steps to a palindrome (2000 = none found): ", res];
  report["L8  196 reaches a palindrome in every base 2..16 except 10 (and base 10 not within 2000 steps)",
    AllTrue[res, (#[[1]] == 10) == (#[[2]] == 2000) &]]]
