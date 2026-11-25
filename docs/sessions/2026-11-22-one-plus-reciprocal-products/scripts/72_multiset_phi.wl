(* superparticular-gcd.md §7: multiset complement / intersection in Wolfram; phi(n) from R(n) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
R[n_] := SuperparticularRepresentation[n, Method -> "MinimalSum"];
(* multiset difference: remove one occurrence of each element of b (with multiplicity) *)
msComplement[a_List, b_List] := Fold[DeleteCases[#1, #2, {1}, 1] &, a, b];
(* the same via counts, for long lists *)
msComplementC[a_List, b_List] := Sort[Join @@ KeyValueMap[ConstantArray,
    Select[Merge[{Counts[a], -Counts[b]}, Total], # > 0 &]]];
msIntersection[a_List, b_List] := Sort[Join @@ KeyValueMap[ConstantArray, Merge[{Counts[a], Counts[b]}, If[Length[#] == 2, Min[#], 0] &]]];
primeDivisors[n_] := If[n == 1, {}, First /@ FactorInteger[n]];
phiFromR[n_] := SuperparticularProduct[msComplement[R[n], primeDivisors[n] - 1]];
Print[msComplement[{1, 1, 1, 2, 4}, {2, 4}], " ", msComplement[{1, 1, 2}, {1}], " ", msComplementC[{1, 1, 1, 2, 4}, {2, 4}]];
Print["phiFromR == EulerPhi, n <= 3000: ", And @@ Table[phiFromR[n] == EulerPhi[n], {n, 1, 3000}]];
Print["both complements agree: ", And @@ Table[With[{a = R[n], b = primeDivisors[n] - 1}, Sort@msComplement[a, b] == msComplementC[a, b]], {n, 1, 3000}]];
Print["msIntersection(R 7, R 13) = ", msIntersection[R[7], R[13]], " -> ", SuperparticularProduct[msIntersection[R[7], R[13]]]];
Print["iterated: ", NestWhileList[phiFromR, 1001, # > 1 &], " vs ", NestWhileList[EulerPhi, 1001, # > 1 &]];
