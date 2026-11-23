(* sqrt(r) = Prod_k (1 + 1/q_k), q_0 = x, q_{k+1} = 2 q_k^2 - 1, whenever r = (x+1)/(x-1) * c^2 (c rational prefactor).
   Exact tail: sqrt(r) = c * P_K * sqrt((q_K+1)/(q_K-1)), so c P_K < sqrt(r) < c P_K (q_K+1)/(q_K-1). *)
digits[d_, x_, c_, K_] := Module[{q = x, P = 1},
  Table[P = P (1 + 1/q); q = 2 q^2 - 1; -Log10[N[Abs[Sqrt[d] - c P], 60 + 2^(k + 3)]], {k, 0, K - 1}]];
bracketOK[d_, x_, c_, K_] := Module[{q = x, P = 1}, Do[P = P (1 + 1/q); q = 2 q^2 - 1, K]; c P < Sqrt[d] < c P (q + 1)/(q - 1)];
Do[With[{sol = First@Solve[x^2 - d y^2 == 1 && x > 1 && y > 0, {x, y}, PositiveIntegers] /. C[1] -> 1},
  With[{px = x /. sol, py = y /. sol},
   Print["D=", d, "  Pell x=", px, ": correct digits after K=1..6 factors ",
    Round[digits[d, px, (px - 1)/py, 6], 0.1], "  predicted 2^K log10(x+y sqrt D) = ", Round[N@Table[2^K Log10[px + py Sqrt[d]], {K, 1, 6}], 0.1],
    "  bracket ok: ", bracketOK[d, px, (px - 1)/py, 4]];
   Print["      no Pell, x=(D+1)/(D-1), c=1: ", Round[digits[d, (d + 1)/(d - 1), 1, 6], 0.1],
    "  size of q_5 (digits of num): ", IntegerLength@Numerator@Nest[2 #^2 - 1 &, (d + 1)/(d - 1), 5]]]], {d, {2, 13, 61}}];
(* c P_K = (x_N - 1)/y_N with N = 2^K (Pell power), while K Newton steps from x/y give x_N/y_N *)
newtonVsCantor[d_] := With[{sol = First@Solve[x^2 - d y^2 == 1 && x > 1 && y > 0, {x, y}, PositiveIntegers] /. C[1] -> 1},
  With[{px = x /. sol, py = y /. sol}, And @@ Table[
    Module[{q = px, P = 1, nw = px/py}, Do[P = P (1 + 1/q); q = 2 q^2 - 1; nw = (nw + d/nw)/2, K];
     With[{xN = ChebyshevT[2^K, px], yN = py ChebyshevU[2^K - 1, px]},
      (px - 1)/py P == (xN - 1)/yN && nw == xN/yN]], {K, 1, 5}]]];
Print["c P_K == (x_N-1)/y_N and Newton_K == x_N/y_N (N=2^K, K<=5), D=2,3,5,7,13,61: ", newtonVsCantor /@ {2, 3, 5, 7, 13, 61}];
