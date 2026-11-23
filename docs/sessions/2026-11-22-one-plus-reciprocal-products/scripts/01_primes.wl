Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
SeedRandom[20261122];
ell = Association[Rule @@@ Import[FileNameJoin[{DirectoryName[$InputFileName], "../data/b277608.txt"}], "Table"]];

(* P1: N = c+1, c odd in [3, 9999]; prime vs odd composite, stratified *)
cs = Range[3, 9999, 2];
lab = PrimeQ /@ cs;
ls = ell /@ (cs + 1);
permTest[key_, nperm_ : 2000] := Module[{groups, stat, obs, null},
  groups = GatherBy[Range@Length@cs, key[cs[[#]] + 1] &];
  stat[l_] := Total[(Total[ls[[Pick[#, l[[#]]]]]] - Count[l[[#]], True] Mean[N@ls[[#]]]) & /@ groups];
  obs = stat[lab];
  null = Table[stat[Module[{l = lab}, Do[l[[g]] = RandomSample[l[[g]]], {g, groups}]; l]], nperm];
  {obs, Mean[null], StandardDeviation[null], N@Mean[Boole[Abs[#] >= Abs[obs]] & /@ null]}];
Print["P1 pre-registered strata {bitlen, v2, popcount}: {T, nullMean, nullSD, p} = ",
  permTest[{BitLength[#], IntegerExponent[#, 2], DigitCount[#, 2, 1]} &]];
Print["mean ell: primes ", N@Mean@Pick[ls, lab], "  odd composites ", N@Mean@Pick[ls, lab, False]];
(* post hoc: N-1 prime => N != 1 mod 3, 5 *)
Print["post hoc, strata + N mod 3: ", permTest[{BitLength[#], IntegerExponent[#, 2], DigitCount[#, 2, 1], Mod[#, 3]} &]];
Print["post hoc, strata + N mod 3, mod 5: ", permTest[{BitLength[#], IntegerExponent[#, 2], DigitCount[#, 2, 1], Mod[#, 3], Mod[#, 5]} &]];
Print["mean ell by N mod 3 (all odd c): ", KeySort@GroupBy[Transpose[{Mod[cs + 1, 3], ls - BitLength /@ (cs + 1)}], First -> Last, N@*Mean]];

(* P2: product = p, all minimal reps; is the a_j with p | a_j+1 the largest? *)
ps = Prime@Range[2, PrimePi[1999]];
p2 = Table[With[{all = MinimalProductRep[p, "All" -> True]},
    {p, Length[all], Select[all, ! Divisible[Max[#] + 1, p] &]}], {p, ps}];
viol = Select[p2, #[[3]] =!= {} &];
Print["P2: primes tested ", Length[ps], ", with a violating minimal rep: ", Length[viol]];
Print["P2 first violations: ", Take[viol, UpTo[5]]];
Print["P2 multiplicity of p | a_j+1 in minimal reps (counts): ",
  Counts@Flatten@Table[Count[#, a_ /; Divisible[a + 1, p]] & /@ MinimalProductRep[p, "All" -> True], {p, Take[ps, 100]}]];

(* P3 *)
pp = Prime@Range[2, PrimePi[10000]];
d = (ell[#] - ell[# - 1]) & /@ pp;
Print["P3: ell(p) - ell(p-1) counts over primes 3..10000: ", Counts[d], "  first with 0: ", Take[Pick[pp, d, 0], UpTo[8]]];
