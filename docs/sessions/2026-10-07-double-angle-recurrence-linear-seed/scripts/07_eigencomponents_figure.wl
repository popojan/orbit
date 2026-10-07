(* 07: post-hoc after run 04. H9b's diagnostic matrix M1 (spectrum within a factor 7) cannot show concentration of the
   2C^2-I error in small eigencomponents, since all its components see nearly the same number of small-angle steps.
   Re-run of the same diagnostic on Mlog in the realistic regime (s = k = 14), plus the figure for E2 (Mlog vs M2). *)
n = 8; u = $MachineEpsilon; id = IdentityMatrix[n];
SeedRandom[11];
randOrth[] := Orthogonalize[RandomReal[NormalDistribution[], {n, n}]];
Q1 = randOrth[]; Q2 = randOrth[]; Q3 = randOrth[];
M1 = Q1 . DiagonalMatrix[Range[-1, 1, 2/(n - 1)]] . Transpose[Q1];
M2 = Q2 . DiagonalMatrix[Join[ConstantArray[1, n/2], ConstantArray[-1, n/2]]] . Transpose[Q2];
Mlog = Q3 . DiagonalMatrix[Table[2.^-i, {i, 0, n - 1}]] . Transpose[Q3];
taylorSC[X_, K_] := Module[{X2 = X . X, tC, tS, C, S, idm = IdentityMatrix[Length[X]]},
  tC = idm; C = idm; tS = X; S = X;
  Do[tC = -tC . X2/((2 k - 1) (2 k)); C += tC; tS = -tS . X2/((2 k) (2 k + 1)); S += tS, {k, 1, K}]; {S, C}];
steps = <|"I-2S^2" -> ({2 #1 . #2, id - 2 #1 . #1} &), "C^2-S^2" -> ({2 #1 . #2, #2 . #2 - #1 . #1} &), "2C^2-I" -> ({2 #1 . #2, 2 #2 . #2 - id} &)|>;
refSC[A_] := Module[{s0 = Max[0, Ceiling[Log2[Norm[A]]]], SC}, SC = taylorSC[SetPrecision[A, 90]/2^s0, 45];
  Do[SC = {2 SC[[1]] . SC[[2]], id - 2 SC[[1]] . SC[[1]]}, {s0}]; SC];
relErr[SC_, ref_] := Table[Norm[SC[[i]] - ref[[i]], "Frobenius"]/Norm[ref[[i]], "Frobenius"], {i, 2}];
fmt[x_] := ToString[NumberForm[N[x], 3]];

Print["=== E4' eigencomponents of the cos error, Mlog realistic regime, A = 2^k Mlog, s = k = 14, Taylor seed; angles met by eigenvalue lambda of X = Mlog are 2^j lambda, j=0..13 ==="];
Module[{k = 14, A, ref, lam, Q, res, ang, pred},
  A = 2^k Mlog; {lam, Q} = Eigensystem[Mlog]; Q = Transpose[Q]; ref = refSC[A];
  res = Table[Module[{SC = taylorSC[Mlog, 12]}, Do[SC = steps[v] @@ SC, {k}]; Abs[Diagonal[Transpose[Q] . (SC[[2]] - N[ref[[2]]]) . Q]]/u], {v, Keys[steps]}];
  ang[l_, j_] := 2^j l;
  pred[l_, f_] := Sum[Product[4 f[ang[l, i]]^2, {i, m + 1, k - 1}], {m, -1, k - 1}];
  Do[Print["E4'  lambda=", fmt[lam[[j]]], "  small-angle steps=", Max[0, Ceiling[-Log2[Abs[lam[[j]]]]]],
     "   2C^2-I: ", fmt[res[[3, j]]], " vs ", fmt[pred[lam[[j]], Cos]],
     "   I-2S^2: ", fmt[res[[1, j]]], " vs ", fmt[pred[lam[[j]], Sin]],
     "   C^2-S^2: ", fmt[res[[2, j]]]], {j, Ordering[Abs[lam]]}]];

Print["=== E4'' same for M2 (all |lambda| = 1), k = 6: multipliers along the angle sequence 1,2,4,8,16,32 ==="];
Module[{k = 6, A, ref, lam, Q, res, pred},
  A = 2^k M2; {lam, Q} = Eigensystem[M2]; Q = Transpose[Q]; ref = refSC[A];
  res = Table[Module[{SC = taylorSC[M2, 12]}, Do[SC = steps[v] @@ SC, {k}]; Abs[Diagonal[Transpose[Q] . (SC[[2]] - N[ref[[2]]]) . Q]]/u], {v, Keys[steps]}];
  pred[l_, f_] := Sum[Product[4 f[2^i l]^2, {i, m + 1, k - 1}], {m, -1, k - 1}];
  Print["E4'' product of 4sin^2 over angles 1..32: ", fmt[Product[4 Sin[2^i]^2, {i, 0, 5}]], "   product of 4cos^2: ", fmt[Product[4 Cos[2^i]^2, {i, 0, 5}]]];
  Print["E4'' median component error/u  2C^2-I: ", fmt[Median[res[[3]]]], " vs ", fmt[pred[1, Cos]], "   I-2S^2: ", fmt[Median[res[[1]]]], " vs ", fmt[pred[1, Sin]], "   C^2-S^2: ", fmt[Median[res[[2]]]]]];

(* figure: realistic regime, cos error vs k for Mlog and M2 *)
figDir = DirectoryName[$InputFileName] <> "../figures/";
cols = {RGBColor["#0072B2"], RGBColor["#D55E00"], RGBColor["#009E73"]};
curves[A0_, kmax_] := Module[{ks = Range[0, kmax, 2]},
  Table[Table[Module[{A = 2^k A0, ref = refSC[2^k A0], SC = taylorSC[A0, 12]}, Do[SC = steps[v] @@ SC, {k}]; {k, Max[relErr[SC, ref][[2]]/u, 0.3]}], {k, ks}], {v, Keys[steps]}]];
panel[A0_, kmax_, title_] := ListLogPlot[curves[A0, kmax], Joined -> True, PlotMarkers -> {Automatic, 8},
  PlotStyle -> Table[{c, Thickness[0.005]}, {c, cols}], Frame -> True, FrameLabel -> {"k = log2 ||A||  (= number of doublings)", "cos error / u"},
  PlotLabel -> title, PlotRange -> {0.3, 10^6}, GridLines -> {None, {1, 10^2, 10^4}}, ImageSize -> 400];
fig = Legended[GraphicsRow[{panel[Mlog, 14, "eigenvalues 1, 1/2, ..., 1/128 (small angles exist)"], panel[M2, 14, "eigenvalues \[PlusMinus]1 only (no small angles)"]}, ImageSize -> 820],
  Placed[LineLegend[cols, {"C \[LeftArrow] I - 2S\.b2 (preferred in AHR 2015)", "C \[LeftArrow] C\.b2 - S\.b2", "C \[LeftArrow] 2C\.b2 - I (Serbin-Blalock)"}], Below]];
Export[figDir <> "matrix-variants.png", fig, ImageResolution -> 150];
Print["figure written: matrix-variants.png"];
