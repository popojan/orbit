(* chebyshev-u-product.md §6: partial products as functions of x; limits at Jan's points; x < -1 and complex x *)
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a];
lim[x_] := (1 + Sqrt[(x + 1)/(x - 1)])/2;
(* half-angle form: y = cosh(θ/2) = Sqrt[(x+1)/2], P_N = U_{N+1}(y)/(2 T_{N+1}(y)) *)
Print["P_N(x) == U_{N+1}(y)/(2 T_{N+1}(y)), symbolic x, N <= 12: ", Union@Table[
   Together[Rep[ChebyshevU[#, x] & /@ Range[n]] - (ChebyshevU[n + 1, y]/(2 ChebyshevT[n + 1, y]) /. y -> Sqrt[(x + 1)/2])] === 0, {n, 1, 12}]];
Print["P_1, P_2, P_3 as rational functions of x: ", Factor /@ Table[Rep[ChebyshevU[#, x] & /@ Range[n]], {n, 3}]];
Do[Print["x = ", x, ": limit ", FullSimplify[lim[x]], " ~ ", N[lim[x], 15], ", product N = 200: ", N[Rep[ChebyshevU[#, x] & /@ Range[200]], 15]],
  {x, {5/4, 4/3, 5/3, 13/12, 3/2, 2, -3/2}}];
Print["x = 2 I: ", N[{Rep[ChebyshevU[#, 2 I] & /@ Range[200]], 1/(1 - (2 I - Sqrt[-5]))}, 12], "  (q = x - Sqrt[x^2-1] with |q| < 1)"];
Print["rational limits: x = (q + 1/q)/2, q = 1/n -> n/(n-1): ", Table[{(n^2 + 1)/(2 n), lim[(n^2 + 1)/(2 n)]}, {n, 2, 6}]];
Print["x = 1: P_N = ", Table[Rep[Range[2, n + 1]], {n, 5}], " (diverges)"];
