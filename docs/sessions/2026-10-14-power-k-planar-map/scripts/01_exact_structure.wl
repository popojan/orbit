(* 01: H1, H2, H8 -- exact structure of F_k(z) = z^k - (|z|^2 - 1). *)
F[k_][x_, y_] := ComplexExpand[{Re[(x + I y)^k], Im[(x + I y)^k]}] - {x^2 + y^2 - 1, 0};
gk[k_][r_, th_] := Sum[r^(2 j), {j, 1, k - 1}] + r^2 - 2 r^k Cos[k th];

Print["H1 Delta' = Delta g_k, k = 1..8 (0 = verified):"];
Do[Module[{fx, fy, d},
  {fx, fy} = F[k][r Cos[th], r Sin[th]];
  d = Simplify[TrigExpand[fx^2 + fy^2 - 1 - (r^2 - 1) gk[k][r, th]]];
  Print["  k=", k, ": ", d]], {k, 1, 8}];

Print["H1 min over r in (0,4], th of g_k - r^2 (k >= 3 should be >= 0):"];
Do[Print["  k=", k, ": ", NMinimize[{gk[k][r, th] - r^2, 0 < r <= 4, 0 <= th <= 2 Pi}, {r, th}, Method -> "DifferentialEvolution"][[1]]], {k, 3, 8}];

Print["H2 lambda_k = mean log|k - 2 cos phi| vs prediction:"];
Do[Module[{num = NIntegrate[Log[Abs[k - 2 Cos[p]]], {p, 0, 2 Pi}, WorkingPrecision -> 30, MaxRecursion -> 30]/(2 Pi),
   pred = If[Abs[k] <= 2, 0, ArcCosh[Abs[k]/2]]},
  Print["  k=", k, ": ", N[num, 12], "  predicted ", N[pred, 12]]], {k, -6, 6}];

Print["H2 det DF = k r^k (k r^(k-2) - 2 cos k th), k = 2..7 (0 = verified):"];
Do[Module[{J, d},
  J = D[F[k][x, y], {{x, y}}];
  d = Simplify[TrigExpand[(Det[J] /. {x -> r Cos[th], y -> r Sin[th]}) - k r^k (k r^(k - 2) - 2 Cos[k th])], r > 0];
  Print["  k=", k, ": ", d]], {k, 2, 7}];

Print["H2 symmetry F(w z) = F(z), w = e^(2 pi i/k), and F(conj z) = conj F(z), k = 2..7:"];
Do[Module[{w = Exp[2 Pi I/k], z = x + I y, G},
  G[u_] := u^k - (u Conjugate[u] - 1);
  Print["  k=", k, ": ", FullSimplify[ComplexExpand[G[w z] - G[z]]], ", ", FullSimplify[ComplexExpand[G[Conjugate[z]] - Conjugate[G[z]]]]]], {k, 2, 7}];

Print["fixed point 1: DF(1) in (real, imag) directions, k = 2..7: ",
  Table[D[F[k][x, y], {{x, y}}] /. {x -> 1, y -> 0}, {k, 2, 7}]];
Print["k=3 real axis: F(x) - x = ", Factor[x^3 - x^2 + 1 - x], ";  k=4: ", Factor[x^4 - x^2 + 1 - x],
  ", real root in (0,1): ", u4 = x /. FindRoot[x^3 + x^2 - 1, {x, 0.75}, WorkingPrecision -> 20],
  ", multipliers (real, imag): ", {4 u4^3 - 2 u4, 4 u4^3}];

Print["H8 k=0: F_0 = ", Simplify[F[0][x, y]], "; 2 - (2 cos p)^2 - 2 cos(2 p + pi) = ", Simplify[2 - (2 Cos[p])^2 - 2 Cos[2 p + Pi]]];
Print["H8 k=1: g_1 = ", Simplify[gk[1][r, th]], "  (negative inside r < 2 cos th, the disk |z - 1| < 1)"];
