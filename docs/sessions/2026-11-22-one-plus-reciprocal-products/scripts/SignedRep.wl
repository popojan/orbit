(* Signed representation (README §13): every rational q > -1 is uniquely
   rep[a] = Times @@ (1 + 1/a) - 1 with a from {p - 1} (seed p/(p-1)) and {-p} (its inverse (p-1)/p),
   never p - 1 and -p together. Coordinates e_p: q + 1 = Prod (p/(p-1))^e_p. *)

SignedCoords[q_Integer | q_Rational /; q > -1] := Module[{r = q + 1, cnt = <||>, e = <||>, p, m},
  (* top-down over the primes of the tree only: e_p = v_p(r) + sum over larger p' of e_p' v_p(p' - 1) *)
  Scan[(cnt[#[[1]]] = #[[2]]) &, If[Numerator[r] == 1, {}, FactorInteger[Numerator[r]]]];
  Scan[(cnt[#[[1]]] = Lookup[cnt, #[[1]], 0] - #[[2]]) &, If[Denominator[r] == 1, {}, FactorInteger[Denominator[r]]]];
  While[Length[cnt] > 0,
    p = Max@Keys[cnt]; m = cnt[p]; KeyDropFrom[cnt, p];
    If[m != 0, e[p] = m;
      If[p > 2, Scan[(cnt[#[[1]]] = Lookup[cnt, #[[1]], 0] + m #[[2]]) &, FactorInteger[p - 1]]]]];
  KeySort[e]]

SignedRep[q_] := Sort@Flatten@KeyValueMap[If[#2 > 0, ConstantArray[#1 - 1, #2], ConstantArray[-#1, -#2]] &, SignedCoords[q]]

(* the coordinates read in the prime basis: a group automorphism of Q>0, unitriangular *)
SignedAddress[q_] := Times @@ KeyValueMap[#1^#2 &, SignedCoords[q]]
FromSignedAddress[t_Integer | t_Rational /; t > 0] := Module[{fi = Select[#, First[#] > 1 &] &},
  Times @@ ((#1/(#1 - 1))^#2 & @@@ Join[fi@FactorInteger[Numerator[t]], {#1, -#2} & @@@ fi@FactorInteger[Denominator[t]]]) - 1]
