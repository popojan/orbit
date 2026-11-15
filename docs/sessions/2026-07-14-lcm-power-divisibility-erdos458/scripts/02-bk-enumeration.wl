(* 02-bk-enumeration.wl
   b(k) = least m >= 2 with m^k | lcm(1..m+1), by exhaustive constructive enumeration.
   gen[k, X] generates ALL m <= X whose prime powers q^e satisfy q^(k e) <= X --
   a superset of {m <= X : K(m) >= k} -- then the exact condition q^(k e) <= m+1
   is applied. A minimum found strictly below X is therefore the true global minimum.
   Last column cross-checks the Lemma 3 closed form: trim = Floor[lcm(1..P)/(P^k-1)].
   Run: wolframscript -file 02-bk-enumeration.wl   (~2 min) *)

maxExp[q_, k_, X_] := Module[{e = 0}, While[q^(k (e + 1)) <= X, e++]; e];
gen[k_, X_] := Module[{qs, res = {1}},
   qs = Select[Prime@Range@PrimePi[Floor[N[X^(1/k)]] + 2], #^k <= X &];
   Do[res = Select[Flatten@Table[m q^e, {m, res}, {e, 0, maxExp[q, k, X]}], # <= X &],
    {q, qs}];
   res];
condK[m_, k_] := m > 1 && AllTrue[FactorInteger[m], #[[1]]^(k #[[2]]) <= m + 1 &];

bounds = {2 -> 10^3, 3 -> 10^4, 4 -> 10^5, 5 -> 10^7, 6 -> 10^9, 7 -> 10^11,
   8 -> 10^13, 9 -> 10^14, 10 -> 10^17, 11 -> 2 10^18, 12 -> 2 10^20};
Do[
  b = Min@Select[gen[k, k /. bounds], condK[#, k] &];
  P = FactorInteger[b][[-1, 1]]; L = LCM @@ Range@P;
  Print["k=", k, "  b(k)=", b, "  P=", P, "  trim lcm(1..P)/b=", L/b,
    "  Lemma-3 trim Floor[lcm/(P^k-1)]=", Floor[L/(P^k - 1)]];
  , {k, 2, 12}];
