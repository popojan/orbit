(* post hoc after 73: n = q r with q, r tops of Cunningham chains (q = 2q'+1, q' = 2q''+1, ...): naive descent re-factors
   a semiprime at every level, the Pratt recursion only tests primality below the top *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
R[n_] := SuperparticularRepresentation[n, Method -> "MinimalSum"];
primeDivisors[n_] := If[n == 1, {}, First /@ FactorInteger[n]];
descNaive[1] = {};
descNaive[n_] := Join[descNaive[EulerPhi[n]], primeDivisors[n] - 1];
chainTop[len_, digits_] := Module[{s}, SeedRandom[len digits + RandomInteger[10^6]];
  While[True, s = NextPrime@RandomInteger[{10^(digits - 1), 10^digits}];
   If[AllTrue[NestList[2 # + 1 &, s, len - 1], PrimeQ], Return[Nest[2 # + 1 &, s, len - 1]]]]];
SeedRandom[3];
Do[Module[{q = chainTop[len, 13], r = chainTop[len, 13], n, tR, tN},
   n = q r; ClearSystemCache[];
   tR = First@AbsoluteTiming[a = R[n]]; ClearSystemCache[];
   tN = First@AbsoluteTiming[b = descNaive[n]];
   Print["chain length ", len, ": n has ", IntegerLength[n], " digits, paclet ", tR, " s, naive descent ", tN,
     " s, ratio ", N[tN/tR, 3], ", same list: ", Sort[a] == Sort[b]]], {len, {1, 2, 3, 4}}];
