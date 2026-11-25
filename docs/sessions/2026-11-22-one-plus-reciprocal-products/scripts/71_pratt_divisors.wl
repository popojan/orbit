(* superparticular-gcd.md §7: Wolfram code for d ≼ n (filter and generator), standalone, no paclet *)
(* address T(n) = prod over the Pratt tree; d ≼ n <=> T(d) | T(n) *)
prattAddress[1] = 1;
prattAddress[n_] := prattAddress[n] = Times @@ ((#[[1]] prattAddress[#[[1]] - 1])^#[[2]] & /@ FactorInteger[n]);
prattDividesQ[d_, n_] := Divisible[prattAddress[n], prattAddress[d]];
(* generator, analogue of Divisors: D(P^k m) = disjoint union of P^j D((P-1)^(k-j) m) *)
prattDivisors[1] = {1};
prattDivisors[n_] := prattDivisors[n] = With[{P = FactorInteger[n][[-1, 1]], k = FactorInteger[n][[-1, 2]]},
   Sort[Join @@ Table[P^j prattDivisors[(P - 1)^(k - j) n/P^k], {j, 0, k}]]];
rad[d_] := Times @@ First /@ FactorInteger[d];

Print[prattDivisors[12], "  ", Select[Range[12], prattDividesQ[#, 12] &]];
Print["generator == filter, n <= 2000: ", And @@ Table[prattDivisors[n] == Select[Range[n], prattDividesQ[#, n] &], {n, 1, 2000}]];
Print["identity, n <= 10^4: ", And @@ Table[Total[#/rad[#] & /@ prattDivisors[n]] == n, {n, 1, 10^4}]];
Print["n = 10^12 + 39: ", AbsoluteTiming[{Length@prattDivisors[10^12 + 39], Total[#/rad[#] & /@ prattDivisors[10^12 + 39]] == 10^12 + 39}]];
Print["Gauss: ", Total[EulerPhi /@ Divisors[12]], ", ours: ", Total[#/rad[#] & /@ prattDivisors[12]]];
