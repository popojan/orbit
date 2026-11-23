(* chebyshev-u-product.md §5: Jan's ident, the chain as a Farey path, the convergent (signed) version *)
ident[n_] := {{Product[1 + 1/ChebyshevU[k, 3/2], {k, 1, 2 n}], Product[1 + 1/ChebyshevU[k, 3/2], {k, 1, 2 n + 1}]},
  {Fibonacci[2 n + 2]/Fibonacci[2 n + 1], LucasL[2 n + 3]/LucasL[2 n + 2]}};
Print["Jan's ident, n = 0..60: ", Union@Table[SameQ @@ ident[n], {n, 0, 60}]];
r = Table[If[EvenQ[m], Fibonacci[m + 2]/Fibonacci[m + 1], LucasL[m + 2]/LucasL[m + 1]], {m, 0, 40}];
det[a_, b_] := Numerator[b] Denominator[a] - Numerator[a] Denominator[b];
Print["chain: consecutive determinants: ", Union[det @@@ Partition[r, 2, 1]]];
Print["digits r_{N-1}/(r_N - r_{N-1}) == p_{N-1} q_N == U_N: ", Union@Table[
   r[[m]]/(r[[m + 1]] - r[[m]]) == Numerator[r[[m]]] Denominator[r[[m + 1]]] == ChebyshevU[m, 3/2], {m, 1, 40}]];
Print["Lucas points are mediants of the even convergents: ", Union@Table[
   LucasL[2 j + 1]/LucasL[2 j] == (Fibonacci[2 j] + Fibonacci[2 j + 2])/(Fibonacci[2 j - 1] + Fibonacci[2 j + 1]), {j, 1, 30}]];
c = Convergents[GoldenRatio, 30];
Print["convergents of phi as signed Rep, digits: ", Take[Most[c]/Differences[c], 8],
  " == (-1)^(n+1) F_{n+1}^2: ", Most[c]/Differences[c] == Table[(-1)^(n + 1) Fibonacci[n + 1]^2, {n, 1, 29}]];
