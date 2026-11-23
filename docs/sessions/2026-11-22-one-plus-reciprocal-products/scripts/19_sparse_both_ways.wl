Get[FileNameJoin[{DirectoryName[$InputFileName], "SignedRep.wl"}]];
cls[r_] := Length@Select[Join[FactorInteger[Numerator[r]], FactorInteger[Denominator[r]]], First[#] > 1 &];
sgn[r_] := Length@SignedCoords[r - 1];
(* (1) p/q for primes: classical 2, signed? *)
pq = Flatten[Table[Prime[i]/Prime[j], {i, 1, 40}, {j, 1, 40}]] // DeleteCases[1];
Print["p/q, p,q among first 40 primes: signed #coords distribution ", KeySort@Counts[sgn /@ pq]];
Do[Print["  ", r, " -> ", SignedCoords[r - 1]], {r, {7/5, 11/13, 23/47, 97/89}}];
(* when is p/q still 2 coordinates? *)
Print["  p/q with exactly 2 signed coords (first 40 primes): ", Length@Select[pq, sgn[#] == 2 &], " of ", Length[pq], ", e.g. ", Take[Select[pq, sgn[#] == 2 &], 8]];
(* (2) signed 1 or 2 coordinates = T^-1 of a prime or of p^±1 q^±1 *)
one = Table[FromSignedAddress[Prime[i]] + 1, {i, 2, 12}];
Print["signed = one seed p/(p-1): ", Transpose[{one, cls /@ one}]];
two = Flatten@Table[FromSignedAddress[Prime[i]/Prime[j]] + 1, {i, 2, 15}, {j, 2, 15}] // DeleteCases[1];
Print["signed = p/(p-1) * ((q-1)/q): mean classical #primes ", N@Mean[cls /@ two], ", max ", Max[cls /@ two], ", e.g. ",
  First@MaximalBy[two, cls], " = ", FactorInteger[Numerator@First@MaximalBy[two, cls]], "/", FactorInteger[Denominator@First@MaximalBy[two, cls]]];
