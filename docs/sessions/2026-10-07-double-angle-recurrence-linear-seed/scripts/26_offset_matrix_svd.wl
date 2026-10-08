(* 26: singular values of the bivariate coefficient matrix of h_m(x+o): rank-2 addition theorem plus tiers 4^-m, 16^-m, ... *)
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
h[x_, m_] := Expand[Total[sinCosDoubling[x, m]]];
hex[x_] := Sin[x] + Cos[x];
Print["exact function, truncated at degree 40: rank of the (o,x) coefficient matrix = ", MatrixRank[Table[{1, 1, -1, -1}[[Mod[i + k, 4] + 1]]/(i! k!), {i, 0, 20}, {k, 0, 20}]],
  "  (sin(x+o)+cos(x+o) = (cos o - sin o) sin x + (cos o + sin o) cos x)"];
Print["exact: FullSimplify[hex[x+o] - ((Cos[o]-Sin[o]) Sin[x] + (Cos[o]+Sin[o]) Cos[x])] = ", FullSimplify[hex[x + o] - ((Cos[o] - Sin[o]) Sin[x] + (Cos[o] + Sin[o]) Cos[x])]];
Do[Module[{M = CoefficientList[h[x + o, m], {o, x}], sv},
  sv = SingularValueList[N[M, 60]];
  Print["m=", m, " size ", Dimensions[M], "  sigma_1,2 = ", N[sv[[1 ;; 2]], 5], "  sigma_3..10 * 4^m = ", N[sv[[3 ;; Min[10, Length[sv]]]] 4^m, 4],
    "  sigma_11..16 * 16^m = ", If[Length[sv] >= 11, N[sv[[11 ;; Min[16, Length[sv]]]] 16^m, 4], "-"],
    "  sigma_17..20 * 64^m = ", If[Length[sv] >= 17, N[sv[[17 ;; Min[20, Length[sv]]]] 64^m, 4], "-"]]], {m, 5, 8}];   (* m = 9: SingularValueList does not converge at this precision *)
Print["best rank-2 approximation of M_8 vs the exact rank-2 structure: residual of the trigonometric part"];
Module[{M = N[CoefficientList[h[x + o, 8], {o, x}], 60], U, S, V, R, n},
  {U, S, V} = SingularValueDecomposition[M, 2]; R = M - U . S . Transpose[V]; n = Length[M];
  Print["  ||M - M_2||_F = ", N[Norm[R, "Frobenius"], 5], "   expected order 4^-8 = ", N[4.^-8, 3], ";  ||M - M_10||_F = ",
    Module[{U2, S2, V2}, {U2, S2, V2} = SingularValueDecomposition[M, 10]; N[Norm[M - U2 . S2 . Transpose[V2], "Frobenius"], 5]], "   expected order 16^-8 = ", N[16.^-8, 3]]];
Print["the rank-2 part's row space vs span{sin, cos} coefficients: angles (degrees) between the top-2 right singular vectors of M_8 and the span of the Taylor vectors of sin and cos (truncated to the matrix size):"];
Module[{M = N[CoefficientList[h[x + o, 8], {o, x}], 60], U, S, V, n, vs, vc, P},
  {U, S, V} = SingularValueDecomposition[M, 2]; n = Length[M];
  vs = Table[SeriesCoefficient[Sin[x], {x, 0, k}], {k, 0, n - 1}]; vc = Table[SeriesCoefficient[Cos[x], {x, 0, k}], {k, 0, n - 1}];
  P = Orthogonalize[{vs, vc}];
  Print["  ", N[Table[ArcCos[Min[1, Norm[P . V[[All, j]]]]] 180/Pi, {j, 1, 2}], 4]]];
