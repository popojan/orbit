(* Check of chebyshev-u-product.md: prod_{n=1}^N (1 + 1/U_n(x)) = (1 - q^(N+2)) / ((1 - q)(1 + q^(N+1))), q = x - Sqrt[x^2 - 1]. *)
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a];
closed[x_, n_] := With[{q = x - Sqrt[x^2 - 1]}, (1 - q^(n + 2))/((1 - q) (1 + q^(n + 1)))];
xs = {3/2, 2, 5/3, 7, 11/10, 3, 101/100};
ok = Table[RootReduce[Rep[ChebyshevU[#, x] & /@ Range[n]] - closed[x, n]] === 0, {x, xs}, {n, 1, 25}];
Print["closed form of partial products, exact, x in ", xs, ", N <= 25: ", And @@ Flatten[ok]];
Print["Jan's case x = 3/2: limit = ", FullSimplify[With[{q = 3/2 - Sqrt[5]/2}, 1/(1 - q)]]];
Print["limit (1 + Sqrt[(x+1)/(x-1)])/2 == 1/(1-q): ",
  FullSimplify[(1 + Sqrt[(x + 1)/(x - 1)])/2 == 1/(1 - (x - Sqrt[x^2 - 1])), x > 1]];
Print["even N: F/F, odd N: L/L for x = 3/2: ",
  Table[Rep[ChebyshevU[#, 3/2] & /@ Range[n]] == If[EvenQ[n], Fibonacci[n + 2]/Fibonacci[n + 1], LucasL[n + 2]/LucasL[n + 1]], {n, 1, 40}] // Union];
(* as a q-series: U_n = q^-n (1 - q^(2n+2))/(1 - q^2) *)
f = Product[1 + q^n (1 - q^2)/(1 - q^(2 n + 2)), {n, 1, 40}];
Print["q-series identity to O(q^40): ", Normal@Series[f - 1/(1 - q), {q, 0, 39}] === 0];
Print["relative error at x = 3/2, N = 10, 20, 40: ",
  N[1 - Rep[ChebyshevU[#, 3/2] & /@ Range[#]]/GoldenRatio, 5] & /@ {10, 20, 40}];
(* siblings: prod (1 - 1/U_n) = (1 - q)/(1 + q^2) (limit), prod (1 + 1/(2 T_n)) = (q^3;q^3)/((q;q)(-q^2;q^2)) *)
Print["prod (1 - 1/U_n(3/2)), N = 60, vs (1-q)/(1+q^2) = GoldenRatio/3: ",
  N[{Rep[-1 + ChebyshevU[#, 3/2] & /@ Range[60]]^-1, With[{q = 3/2 - Sqrt[5]/2}, (1 - q)/(1 + q^2)], GoldenRatio/3}, 20]];
Print["FullSimplify (1-q)/(1+q^2) at x = 3/2: ", FullSimplify[With[{q = 3/2 - Sqrt[5]/2}, (1 - q)/(1 + q^2)] == GoldenRatio/3]];
Print["prod (1 + 1/(2 T_n(3/2))), N = 80, vs q-Pochhammer: ",
  N[{Rep[2 ChebyshevT[#, 3/2] & /@ Range[80]], With[{q = 3/2 - Sqrt[5]/2},
     QPochhammer[q^3, q^3]/(QPochhammer[q, q] QPochhammer[-q^2, q^2])]}, 25]];
Print["polynomial a_n: Product[1 + 1/n^2] = ", Product[1 + 1/n^2, {n, 1, Infinity}],
  ", Product[1 + 1/(n(n+2))] = ", Product[1 + 1/(n (n + 2)), {n, 1, Infinity}]];
