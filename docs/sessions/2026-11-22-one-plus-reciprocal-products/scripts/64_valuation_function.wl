(* Wolfram function for v_p(P(n)), P(n) = Rep[Drop[FareySequence[n], 1]]; Jan's question about prime n *)
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a];
P[n_] := Rep[Drop[FareySequence[n], 1]];

(* v_p(P(n)) = Sum_j M(floor(n/j)) kappa_p(j), kappa_p(j) = carries of j + j in base p = (2 s_p(j) - s_p(2j))/(p - 1) *)
mertensTable[n_] := Accumulate[MoebiusMu[Range[n]]];
fareyRepValuation[p_?PrimeQ, n_Integer?Positive, M_: Automatic] := Module[{m = If[M === Automatic, mertensTable[n], M]},
  Sum[m[[Quotient[n, j]]] (2 Total[IntegerDigits[j, p]] - Total[IntegerDigits[2 j, p]])/(p - 1), {j, Ceiling[p/2], n}]];
(* fast version: M(floor(n/j)) is constant on O(Sqrt[n]) blocks of j; prefix sums of kappa_p in O(log n) via
   kappa_p(j) = Sum_i [j mod p^i >= p^i/2] (Legendre) *)
carrySum[p_, x_] := Module[{s = 0, m = p},
  While[m <= 2 x, s += Quotient[x, m] Quotient[m, 2] + Max[0, Mod[x, m] - Ceiling[m/2] + 1]; m *= p]; s];
fareyRepValuationFast[p_?PrimeQ, n_Integer?Positive, M_: Automatic] := Module[{m = If[M === Automatic, mertensTable[n], M],
    j = 1, q, j2, s = 0},
  While[j <= n, q = Quotient[n, j]; j2 = Quotient[n, q]; s += m[[q]] (carrySum[p, j2] - carrySum[p, j - 1]); j = j2 + 1]; s];
fareyRepFactorInteger[n_Integer?Positive] := With[{m = mertensTable[n]},
  Select[{#, fareyRepValuationFast[#, n, m]} & /@ Prime[Range[PrimePi[2 n]]], #[[2]] != 0 &]];
fareyRepClosed[n_Integer?Positive] := With[{m = mertensTable[n]}, Product[Binomial[2 j, j]^m[[Quotient[n, j]]], {j, n}]];

Print["fast == slow, primes <= 400, n <= 200: ", Union@Flatten@Table[fareyRepValuationFast[p, n] == fareyRepValuation[p, n],
    {n, 1, 200, 3}, {p, Prime[Range[PrimePi[2 n]]]}]];
Print["fareyRepFactorInteger == FactorInteger[P[n]] (sorted), n = 2..80: ",
  Union@Table[fareyRepFactorInteger[n] == SortBy[FactorInteger[P[n]], First], {n, 2, 80}]];
Print["fareyRepClosed == P, n <= 80: ", Union@Table[fareyRepClosed[n] == P[n], {n, 1, 80}]];
Print["P(419): denominator ", FactorInteger@Denominator[P[419]], ", v_29 by formula ", fareyRepValuationFast[29, 419]];
Print["timing fareyRepFactorInteger[10^4]: ", First@AbsoluteTiming[r = fareyRepFactorInteger[10^4]], " s; min ", MinimalBy[r, Last]];
Print["timing fareyRepFactorInteger[10^5]: ", First@AbsoluteTiming[r = fareyRepFactorInteger[10^5]], " s; min ", MinimalBy[r, Last]];
Print["integral at n = 10^4, 10^5? ", Min[fareyRepFactorInteger[10^4][[All, 2]]] >= 0, " ", Min[r[[All, 2]]] >= 0];
primesBad = Select[Prime[Range[PrimePi[3000]]], Min[fareyRepFactorInteger[#][[All, 2]]] < 0 &];
Print["prime n <= 3000 with P(n) non-integral: ", Length[primesBad], " of ", PrimePi[3000], "; first 10: ", Take[primesBad, 10]];
Print["prime n <= 3000 with P(n) integral, largest 5: ", Take[Complement[Prime[Range[PrimePi[3000]]], primesBad], -5]];
