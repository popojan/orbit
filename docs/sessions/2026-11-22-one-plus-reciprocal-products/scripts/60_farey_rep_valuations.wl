(* farey-rep-valuations.md: P(n) = Rep[Drop[FareySequence[n], 1]] = prod_{j<=n} Binomial[2j, j]^M(n/j) *)
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a];
P[n_] := Rep[Drop[FareySequence[n], 1]];
mertens[x_] := Total[MoebiusMu[Range[Floor[x]]]];
Pc[n_] := Product[Binomial[2 j, j]^mertens[n/j], {j, 1, n}];
Print["P(n) == prod Binomial[2j,j]^M(floor(n/j)), n <= 80: ", Union@Table[P[n] == Pc[n], {n, 1, 80}]];
Print["step P(k)/P(k-1) == prod_{d|k} Binomial[2k/d, k/d]^mu(d), k <= 80: ",
  Union@Table[P[k]/P[k - 1] == Product[Binomial[2 k/d, k/d]^MoebiusMu[d], {d, Divisors[k]}], {k, 2, 80}]];
kummer[p_, j_] := IntegerExponent[Binomial[2 j, j], p];
vP[p_, n_] := Sum[mertens[n/j] kummer[p, j], {j, 1, n}];
Print["v_p formula == IntegerExponent, p <= 50, n <= 60: ", Union@Flatten@Table[vP[p, n] == IntegerExponent[Numerator[P[n]], p] - IntegerExponent[Denominator[P[n]], p], {p, Prime@Range[15]}, {n, 1, 60}]];
Print["n < p <= 2n: v_p == n - (p-1)/2, n <= 200: ", Union@Flatten@Table[vP[p, n] == n - (p - 1)/2, {n, 2, 200, 7}, {p, Select[Range[n + 1, 2 n], PrimeQ]}]];
Print["step valuation is 0 when p | k (p <= 13, k <= 300): ", Union@Flatten@Table[If[Divisible[k, p],
     Sum[MoebiusMu[d] kummer[p, k/d], {d, Divisors[k]}] == 0, True], {p, {2, 3, 5, 7, 11, 13}}, {k, 1, 300}]];
Print["n = 10: ", FactorInteger[P[10]]];
Print["v_p(P(n)) table, rows p = 2,3,5,7,11,13, columns n = 1..30:"];
Do[Print[p, ": ", Table[vP[p, n], {n, 1, 30}]], {p, {2, 3, 5, 7, 11, 13}}];
Print["min/max v_2, v_3 for n <= 1000: ", MinMax /@ {Table[vP[2, n], {n, 1, 1000}], Table[vP[3, n], {n, 1, 1000}]}];
Print["denominator of P(n) == 1 for n <= 80? ", Select[Range[80], Denominator[P[#]] != 1 &]];
