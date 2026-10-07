(* 04: H9 — matrix-level test of the stability mechanism. Doubling in machine arithmetic, 90-digit reference. *)
n = 8; u = $MachineEpsilon; id = IdentityMatrix[n];
SeedRandom[11];
randOrth[] := Orthogonalize[RandomReal[NormalDistribution[], {n, n}]];
Q1 = randOrth[]; Q2 = randOrth[]; Q3 = randOrth[];
M1 = Q1 . DiagonalMatrix[Range[-1, 1, 2/(n - 1)]] . Transpose[Q1];                       (* symmetric, eigenvalues -1..1 spread *)
M2 = Q2 . DiagonalMatrix[Join[ConstantArray[1, n/2], ConstantArray[-1, n/2]]] . Transpose[Q2];  (* symmetric, eigenvalues ±1 *)
Mlog = Q3 . DiagonalMatrix[Table[2.^-i, {i, 0, n - 1}]] . Transpose[Q3];                   (* symmetric, log-spread 1 .. 2^-7 *)
M3 = Module[{T = RandomReal[NormalDistribution[0, 0.3], {n, n}]}, T = UpperTriangularize[T, 1] + DiagonalMatrix[RandomReal[{-0.5, 0.5}, n]]; T/Norm[T]];  (* non-normal triangular *)
M5 = Module[{J = ArrayFlatten[Table[If[i == j, {{0.1 i, 1}, {0, 0.1 i}}, {{0, 0}, {0, 0}}], {i, 4}, {j, 4}]]}, J/Norm[J]];   (* four 2x2 Jordan blocks, N^2 = 0 *)

taylorSC[X_, K_] := Module[{X2 = X . X, tC, tS, C, S, idm = IdentityMatrix[Length[X]]},
  tC = idm; C = idm; tS = X; S = X;
  Do[tC = -tC . X2/((2 k - 1) (2 k)); C += tC; tS = -tS . X2/((2 k) (2 k + 1)); S += tS, {k, 1, K}]; {S, C}];
steps = <|"I-2S^2" -> ({2 #1 . #2, id - 2 #1 . #1} &), "C^2-S^2" -> ({2 #1 . #2, #2 . #2 - #1 . #1} &), "2C^2-I" -> ({2 #1 . #2, 2 #2 . #2 - id} &)|>;
refSC[A_] := Module[{s0 = Max[0, Ceiling[Log2[Norm[A]]]], SC},
  SC = taylorSC[SetPrecision[A, 90]/2^s0, 45];
  Do[SC = {2 SC[[1]] . SC[[2]], id - 2 SC[[1]] . SC[[1]]}, {s0}]; SC];
relErr[SC_, ref_] := Table[Norm[SC[[i]] - ref[[i]], "Frobenius"]/Norm[ref[[i]], "Frobenius"], {i, 2}];   (* {sin, cos} *)
fmt[x_] := ToString[NumberForm[N[x], 3]];
row[res_] := StringJoin[Table[Keys[steps][[v]] <> ": " <> fmt[res[[v, 2]]] <> " (" <> fmt[res[[v, 1]]] <> ")   ", {v, 3}]];

Print["=== E3 sanity: 90-digit reference vs machine MatrixFunction, A = 8 M1 (relative, {sin, cos}): ",
  relErr[N[refSC[8 M1]], {MatrixFunction[Sin, 8 M1], MatrixFunction[Cos, 8 M1]}]];

Print["=== E1 (H9a) over-scaled: ||A||=1 fixed, s extra doublings, seed = 90-digit (sin X, cos X) rounded to machine. Entries: cos error (sin error) in units of u ==="];
Do[Module[{name = pr[[1]], A = pr[[2]], ref},
  ref = refSC[A]; Print["E1 ", name];
  Do[Module[{seed = N[taylorSC[SetPrecision[A, 90]/2^s, 45]], res},
    res = Table[Module[{SC = seed}, Do[SC = steps[v] @@ SC, {s}]; relErr[SC, ref]/u], {v, Keys[steps]}];
    Print["E1   s=", s, "   ", row[res]]], {s, 0, 28, 4}]],
  {pr, {{"M1 symmetric spread", M1}, {"M3 non-normal triangular", M3}, {"M5 Jordan blocks", M5}}}];

Print["=== E4 (H9b) eigencomponents, M1 over-scaled s=12, seed exact to rounding: per eigenvalue lambda, measured |Q^T (C_hat - C) Q|_ii / u vs multiplier sum ==="];
Module[{s = 12, A = M1, ref, seed, lam, Q, ang, res},
  {lam, Q} = Eigensystem[A]; Q = Transpose[Q]; ref = refSC[A];
  seed = N[taylorSC[SetPrecision[A, 90]/2^s, 45]];
  res = Table[Module[{SC = seed}, Do[SC = steps[v] @@ SC, {s}]; Abs[Diagonal[Transpose[Q] . (SC[[2]] - N[ref[[2]]]) . Q]]/u], {v, Keys[steps]}];
  ang[l_, i_] := 2^i l/2^s;    (* angle before doubling i, i = 0..s-1 *)
  Do[Print["E4   lambda=", fmt[lam[[j]]],
     "   2C^2-I: ", fmt[res[[3, j]]], " vs sum prod 4cos^2 = ", fmt[Sum[Product[4 Cos[ang[lam[[j]], i]]^2, {i, k + 1, s - 1}], {k, -1, s - 1}]],
     "   I-2S^2: ", fmt[res[[1, j]]], " vs sum prod 4sin^2 = ", fmt[Sum[Product[4 Sin[ang[lam[[j]], i]]^2, {i, k + 1, s - 1}], {k, -1, s - 1}]],
     "   C^2-S^2: ", fmt[res[[2, j]]], " vs 2^s = ", 2^s], {j, Ordering[Abs[lam]]}]];

Print["=== E2 (H9c) realistic: A = 2^k A0, s = k (||X|| = 1), Taylor seed degree 25 in machine arithmetic. Entries: cos error (sin error) in units of u ==="];
Do[Module[{name = pr[[1]], A0 = pr[[2]], kmax = pr[[3]]},
  Print["E2 ", name, "   |lambda| range of A0: ", fmt /@ MinMax[Abs[Eigenvalues[A0]]]];
  Do[Module[{A = 2^k A0, ref, res},
    ref = refSC[A];
    res = Table[Module[{SC = taylorSC[A/2^k, 12]}, Do[SC = steps[v] @@ SC, {k}]; relErr[SC, ref]/u], {v, Keys[steps]}];
    Print["E2   k=s=", k, "  ||cos A||_F=", fmt[Norm[ref[[2]], "Frobenius"]], "   ", row[res]]], {k, 0, kmax, 2}]],
  {pr, {{"Mlog symmetric log-spread 1..2^-7", Mlog, 14}, {"M2 symmetric ±1", M2, 14}, {"M1 symmetric spread", M1, 14}, {"M3 non-normal triangular", M3, 8}, {"M5 Jordan blocks", M5, 10}}}];
