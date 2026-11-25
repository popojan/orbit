(* superparticular-gcd.md §8: R(n) by totient descent vs the paclet (Pratt tree in closed form) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
R[n_] := SuperparticularRepresentation[n, Method -> "MinimalSum"];
primeDivisors[n_] := If[n == 1, {}, First /@ FactorInteger[n]];
(* naive descent: factor every phi^k(n) from scratch *)
descNaive[1] = {};
descNaive[n_] := Join[descNaive[EulerPhi[n]], primeDivisors[n] - 1];
(* descent carrying the factorisation: fac = {{p, k}, ...}; phi multiplies p^(k-1) by the factorisation of p - 1 *)
ClearAll[facPm1]; facPm1[p_] := facPm1[p] = FactorInteger[p - 1];
phiFac[fac_] := Normal@Merge[Join[DeleteCases[{#[[1]] -> #[[2]] - 1} & /@ fac // Flatten, _ -> 0],
     Flatten[If[#[[1]] == 2, {}, Rule @@@ facPm1[#[[1]]]] & /@ fac]], Total];
descCarry[n_] := Module[{fac = If[n == 1, {}, FactorInteger[n]], out = {}},
  While[fac =!= {}, out = Join[out, fac[[All, 1]] - 1]; fac = List @@@ phiFac[fac]]; out];
Print["D1 descNaive == R, descCarry == R, n <= 5000: ",
  And @@ Table[Sort@descNaive[n] == Sort@R[n], {n, 1, 5000}], " ", And @@ Table[Sort@descCarry[n] == Sort@R[n], {n, 1, 5000}]];
tm[f_, n_] := (ClearSystemCache[]; ClearAll[facPm1]; facPm1[p_] := facPm1[p] = FactorInteger[p - 1]; First@AbsoluteTiming[f[n]]);
SeedRandom[7];
cases = {{"all n <= 10^4", Range[10^4]},
   {"random 25-digit", RandomInteger[{10^24, 10^25}, 20]},
   {"primes ~10^30", NextPrime /@ RandomInteger[{10^29, 10^30}, 10]},
   {"products of two 18-digit primes", Times @@@ Partition[NextPrime /@ RandomInteger[{10^17, 10^18}, 20], 2]}};
Do[With[{ns = c[[2]]},
   Module[{tR, tN, tC, perN},
    tR = First@AbsoluteTiming[R /@ ns]; tN = First@AbsoluteTiming[(ClearSystemCache[]; descNaive[#]) & /@ ns];
    ClearAll[facPm1]; facPm1[p_] := facPm1[p] = FactorInteger[p - 1];
    tC = First@AbsoluteTiming[descCarry /@ ns];
    perN = Table[{tm[R, n], tm[descNaive, n], tm[descCarry, n]}, {n, If[Length[ns] > 50, {}, ns]}];
    Print["D2 ", c[[1]], ": paclet ", tR, " s, naive descent ", tN, " s, carrying descent ", tC, " s",
     If[perN === {}, "", ", worst naive/paclet ratio " <> ToString@N[Max[perN[[All, 2]]/perN[[All, 1]]], 3]]]]], {c, cases}];
