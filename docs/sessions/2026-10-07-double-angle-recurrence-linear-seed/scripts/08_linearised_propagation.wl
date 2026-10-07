(* 08: post-hoc after run 07. The pre-registered multiplier sum (prod 4cos^2) is the *defect* multiplier; the error vector
   (delta s, delta c) itself propagates by the 2x2 Jacobian of the step at the exact angle. Recompute the per-component prediction
   with unit injections (u, u) after every step and root-sum-square over steps; compare with the measured E4' / E4'' values. *)
jac["I-2S^2", a_] := {{2 Cos[a], 2 Sin[a]}, {-4 Sin[a], 0}};
jac["C^2-S^2", a_] := {{2 Cos[a], 2 Sin[a]}, {-2 Sin[a], 2 Cos[a]}};
jac["2C^2-I", a_] := {{2 Cos[a], 2 Sin[a]}, {0, 4 Cos[a]}};
(* angles before doubling i: a_i = 2^i lambda, i = 0..k-1; injection after step j (and the seed, j = -1) propagates through i = j+1..k-1 *)
predC[v_, lam_, k_] := Sqrt[Sum[Module[{P = IdentityMatrix[2]}, Do[P = jac[v, 2^i lam] . P, {i, j + 1, k - 1}]; (P . {1, 1})[[2]]^2], {j, -1, k - 1}]];
measured = <|7 -> {32.2, 1730., 182000.}, 6 -> {1300., 1200., 289000.}, 5 -> {220., 7200., 12100.}, 4 -> {251., 2330., 5470.},
  3 -> {1820., 6250., 11400.}, 2 -> {833., 2580., 9700.}, 1 -> {2420., 355., 1710.}, 0 -> {5030., 831., 474.}|>;   (* E4' cos error/u for lambda = 2^-i: I-2S^2, C^2-S^2, 2C^2-I *)
fmt[x_] := ToString[NumberForm[N[x], 3]];
vars = {"I-2S^2", "C^2-S^2", "2C^2-I"};
Print["Mlog, k=14: lambda, then per variant measured/u vs 2x2-model prediction (ratio)"];
Do[Module[{lam = 2.^-i, m = measured[i]},
  Print["  lambda=", fmt[lam], "   ", StringJoin[Table[vars[[v]] <> ": " <> fmt[m[[v]]] <> " vs " <> fmt[predC[vars[[v]], lam, 14]] <> " (ratio " <> fmt[m[[v]]/predC[vars[[v]], lam, 14]] <> ")   ", {v, 3}]]]], {i, 7, 0, -1}];
Print["M2, k=6, |lambda|=1: measured medians {I-2S^2, C^2-S^2, 2C^2-I} = {91.3, 14.9, 17.7} vs model ", fmt /@ Table[predC[v, 1., 6], {v, vars}]];
ratios = Flatten[Table[measured[i][[v]]/predC[vars[[v]], 2.^-i, 14], {i, 0, 7}, {v, 3}]];
Print["Mlog: measured/model over 8 components x 3 variants: geometric mean ", fmt[Exp[Mean[Log[ratios]]]], ", min ", fmt[Min[ratios]], ", max ", fmt[Max[ratios]],
  "; the model values themselves span ", fmt[Min[Flatten[Table[predC[vars[[v]], 2.^-i, 14], {i, 0, 7}, {v, 3}]]]], " .. ", fmt[Max[Flatten[Table[predC[vars[[v]], 2.^-i, 14], {i, 0, 7}, {v, 3}]]]]];
Print["rank correlation (Spearman) between measured and model over the 24 cells: ", fmt[SpearmanRho[Flatten[Table[measured[i][[v]], {i, 0, 7}, {v, 3}]], Flatten[Table[predC[vars[[v]], 2.^-i, 14], {i, 0, 7}, {v, 3}]]]]];
