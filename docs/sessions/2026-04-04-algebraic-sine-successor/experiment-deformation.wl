(* Deformation analysis: elliptic → parabolic limit *)
(* The family M(t) = {{2cos(π/t), -1}, {1, 0}} as t → ∞ *)

(* === Core definitions === *)

Mt[t_] := {{2 Cos[Pi/t], -1}, {1, 0}}
Minf = {{2, -1}, {1, 0}};
NN = Minf - IdentityMatrix[2]; (* nilpotent: N² = 0 *)

(* === 1. Continuous identity M(t)^t = -I === *)

Print["=== M(t)^t for various t (integer and non-integer) ==="];
Do[
  M = N[Mt[t]];
  {vals, vecs} = Eigensystem[M];
  P = Transpose[vecs];
  Pinv = Inverse[P];
  result = Chop[P . DiagonalMatrix[vals^t] . Pinv, 10^-10];
  Print["t = ", t, ":  M(t)^t = ", result],
{t, {3, Pi, 5, Sqrt[30], 7.5, 11, 23, 100, 1000}}];

Print["\nAll give -I regardless of t being integer or not!\n"];

(* === 2. The Lie algebra element A(t) = t·log M(t) === *)
(* Explicit form: A(t) = -π/sin(π/t) · {{cos(π/t), -1}, {1, -cos(π/t)}} *)
(* Eigenvalues: always ±iπ (FIXED) *)
(* Entries: diverge as ~t *)

Print["=== Generator A(t) = t·log M(t) ==="];
Print["Eigenvalues ±iπ (fixed), entries diverge as t\n"];

Do[
  M = N[Mt[t]];
  A = t * MatrixLog[M];
  eigA = Eigenvalues[A];
  maxEntry = Max[Abs[Flatten[A]]];
  Print["t=", PaddedForm[t, {5, 0}],
    "  eigenvals = {", Round[eigA[[1]], 0.001],
    ", ", Round[eigA[[2]], 0.001], "}",
    "  max|entry| = ", Round[maxEntry, 0.1]],
{t, {3, 5, 10, 50, 100, 500, 1000}}];

(* === 3. Eigenvector collision === *)

Print["\n=== Eigenvector collision ==="];
Do[
  M = N[Mt[t]];
  {vals, vecs} = Eigensystem[M];
  P = Transpose[vecs];
  cond = Norm[P, "Frobenius"] * Norm[Inverse[P], "Frobenius"];
  gap = Abs[vecs[[1]] - vecs[[2]]] // Total;
  Print["t=", PaddedForm[t, {5, 0}],
    "  eigenvector gap=", ScientificForm[gap, 3],
    "  cond(P)=", Round[cond, 0.1]],
{t, {3, 5, 10, 50, 100, 500, 1000}}];

Print["\nGap ~ π/t → 0,  Condition number ~ t/π → ∞"];

(* === 4. Square-root sensitivity (Jordan block perturbation) === *)

Print["\n=== Perturbation vs eigenvalue gap ==="];
Print["M(t) = M_∞ + ε·E₁₁,  ε = 2(cos(π/t) - 1) ≈ -π²/t²\n"];

Do[
  eps = N[2 (Cos[Pi/t] - 1)];
  gap = N[2 Sin[Pi/t]];
  sqrtEps = N[2 Sqrt[Abs[eps]]];
  Print["t=", PaddedForm[t, {5, 0}],
    "  ε = ", ScientificForm[eps, 3],
    "  gap = ", NumberForm[gap, 4],
    "  2√|ε| = ", NumberForm[sqrtEps, 4],
    "  ratio = ", NumberForm[gap / sqrtEps, 4]],
{t, {3, 5, 10, 50, 100, 1000}}];

Print["\ngap ≈ 2√|ε| — standard Jordan block perturbation theory"];

(* === 5. Half-period negation M(p)^p = -I verification === *)

Print["\n=== M(p)^p = -I for prime p ==="];
Do[
  c = Cos[Pi/p];
  M = {{2 c, -1}, {1, 0}};
  Mp = FullSimplify[MatrixPower[M, p]];
  Print["p=", p, ": M^p = ", Mp],
{p, {3, 5, 7, 11, 13}}];

(* === 6. Parabolic matrix — M_∞^t = I + tN === *)

Print["\n=== Parabolic: M_∞^p for comparison ==="];
Do[
  Mp = MatrixPower[Minf, p];
  Print["p=", p, ": M_∞^p = ", Mp, "  (NOT -I!)"],
{p, {3, 5, 7, 11}}];
