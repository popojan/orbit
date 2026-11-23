(* Shortest a (nondecreasing) with Times @@ (1 + 1/a) == r.
   MinimalRep[q] uses Jan's convention rep[a] = Times @@ (1 + 1/a) - 1 == q. *)

(* largest a with (1 + 1/a)^k >= r; float only as a starting guess *)
repAMax[r_, k_] := Module[{a = Max[1, Floor[1/(N[r, 30]^(1/k) - 1)]]},
  While[(1 + 1/(a + 1))^k >= r, a++];
  While[a >= 1 && (1 + 1/a)^k < r, a--];
  a]

repSearch[r_, 1, amin_, all_] := If[r > 1, With[{a = 1/(r - 1)},
  If[IntegerQ[a] && a >= amin, {{a}}, {}]], {}]

repSearch[r_, k_, amin_, all_] := If[r <= 1, {}, Module[{out = {}, sub},
  Do[
    sub = repSearch[r a/(a + 1), k - 1, a, all];
    If[sub =!= {},
      out = Join[out, Prepend[#, a] & /@ sub];
      If[! all, Break[]]],
    {a, Max[amin, Ceiling[1/(r - 1)]], repAMax[r, k]}];
  out]]

Options[MinimalProductRep] = {"All" -> False};
MinimalProductRep[r_Integer | r_Rational /; r > 1, OptionsPattern[]] :=
  Module[{k = Max[1, Ceiling[Log2[r]]], s},
    While[(s = repSearch[r, k, 1, OptionValue["All"]]) === {}, k++];
    If[TrueQ@OptionValue["All"], s, First[s]]]
MinimalProductRep[1, OptionsPattern[]] := {}

Options[MinimalRep] = Options[MinimalProductRep];
MinimalRep[q_Integer | q_Rational /; q > 0, opts : OptionsPattern[]] :=
  MinimalProductRep[q + 1, opts]

(* Smallest sum over all lengths (README §5): factor N, replace each prime p by p - 1, recurse.
   Unique; every a + 1 is prime. MinSumRep[q] uses Jan's convention (product q + 1). *)
MinSumProductRep[1] = {};
MinSumProductRep[n_Integer /; n > 1] := MinSumProductRep[n] =
  Sort@Flatten[ConstantArray[Prepend[MinSumProductRep[#1 - 1], #1 - 1], #2] & @@@ FactorInteger[n]]
MinSumRep[q_Integer /; q > 0] := MinSumProductRep[q + 1]

(* Rationals. f is completely additive, f(p) = f(p-1) + p - 1; Total[a] >= f(r) for every
   representation of r, with equality iff every a + 1 is prime. *)
repF[n_Integer] := Total@MinSumProductRep[n]
repF[r_Rational] := repF[Numerator[r]] - repF[Denominator[r]]

(* the forced multiplicities of p/(p-1), top-down; Missing if some is negative *)
primeOnlyRep[r_] := Module[{ps, mult = <||>, m},
  ps = Reverse@Prime@Range@PrimePi@Max[FactorInteger[Numerator[r]][[All, 1]], FactorInteger[Denominator[r]][[All, 1]]];
  Do[
    m = IntegerExponent[Numerator[r], q] - IntegerExponent[Denominator[r], q] +
      Total[KeyValueMap[#2 IntegerExponent[#1 - 1, q] &, mult]];
    If[m < 0, Return[Missing["NoPrimeOnlyRep"], Module]];
    If[m > 0, mult[q] = m],
    {q, ps}];
  Sort@Flatten@KeyValueMap[ConstantArray[#1 - 1, #2] &, mult]]

(* branch and bound, all lengths; bound: remaining sum >= f(rest) and >= a * (factors still needed) *)
minSumSearch[r_] := Module[{best, sol, dfs},
  sol = First@SortBy[MinimalProductRep[r, "All" -> True], {Total@#, #} &];
  best = Total[sol];
  dfs[rr_, amin_, s_, pre_] := Module[{a},
    If[rr == 1, If[s < best || (s == best && OrderedQ[{pre, sol}]), best = s; sol = pre]; Return[]];
    a = Max[amin, Ceiling[1/(rr - 1)]];
    While[s + Max[repF[rr], a Max[1, Ceiling[N[Log[rr]/Log[1 + 1/a]] - 10^-9]]] <= best,
      dfs[rr a/(a + 1), a, s + a, Append[pre, a]]; a++]];
  dfs[r, 1, 0, {}];
  sol]

MinSumProductRep[r_Rational /; r > 1] := Replace[primeOnlyRep[r], _Missing :> minSumSearch[r]]
MinSumRep[q_Rational /; q > 0] := MinSumProductRep[q + 1]
