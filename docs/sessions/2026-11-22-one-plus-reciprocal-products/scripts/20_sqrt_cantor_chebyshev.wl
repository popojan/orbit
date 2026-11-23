(* egypt/doc/sqrt.pdf: a(n,0)=n, a(n,1)=n/(n+1), a(n,i+1)=a(n,i)^2/(a(n,i-1)(a(n,i)+1)); f(n,k)=Sum_{i<=k} a(n,i)/n ?
   Claim: sqrt((n+2)/n) = Prod_k (1 + 1/q_k), q_0 = n+1, q_{k+1} = 2 q_k^2 - 1 = ChebyshevT[2^k, n+1] *)
a[n_, 0] := n; a[n_, 1] := n/(n + 1);
a[n_, i_] := a[n, i] = a[n, i - 1]^2/(a[n, i - 2] (a[n, i - 1] + 1));
fsum[n_, k_] := Sum[a[n, i], {i, 0, k}]/n;
q[n_, 0] := n + 1; q[n_, k_] := q[n, k] = 2 q[n, k - 1]^2 - 1;
pp[n_, K_] := Product[1 + 1/q[n, k], {k, 0, K - 1}];
Do[Print["n=", n, ": sqrt((n+2)/n) - pp[n,5] = ", N[Sqrt[(n + 2)/n] - pp[n, 5], 5],
   ";  q_k == ChebyshevT[2^k, n+1]: ", And @@ Table[q[n, k] == ChebyshevT[2^k, n + 1], {k, 0, 5}],
   ";  partial sums of a/n: ", Table[fsum[n, k], {k, 0, 5}], " partial products: ", Table[pp[n, K], {K, 1, 3}]], {n, {1, 2, 3}}];
(* is the n-scaled sum in sqrt.pdf exactly the product at odd k? *)
Print["fsum[n, 2^K-1] == pp[n, K] for n<=6, K<=5: ", And @@ Flatten@Table[fsum[n, 2^K - 1] == pp[n, K], {n, 1, 6}, {K, 1, 5}]];
Print["Cantor condition q_{k+1} >= q_k^2: holds since 2q^2-1 >= q^2 for q >= 1"];
(* Pell: sqrt(D) = (x-1)/y * Prod (1+1/q_k), q_0 = x *)
Do[With[{sol = First@Solve[x^2 - d y^2 == 1 && x > 1 && y > 0, {x, y}, PositiveIntegers] /. C[1] -> 1},
   Print["D=", d, " (x,y)=", {x, y} /. sol, " error with 4 factors: ", N[Sqrt[d] - (x - 1)/y pp[(x /. sol) - 1, 4] /. sol, 5]]], {d, {2, 3, 5, 7, 13}}];
