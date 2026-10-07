(* 11_seed_propagation.wl — H13. In the ±rho family the code's seed matrix X = A/2^s is bit-identical along each series
   (rho = a0 2^j, scaling by 2 is exact), so the s = 0 case measures the seed error vector (|dS0|, |dC0|) directly.
   Propagate it through the products of the exact 2x2 Jacobians at the angles a0, 2a0, ... and compare with the measured
   errors of both variants for s = 1..12. Fresh rounding (~u) is negligible against these seed errors. *)
outdir = Environment["COSM_OUT"];
idx = Import[FileNameJoin[{outdir, "index.txt"}], "Table"];
n = 8; u = 2.^-52; id = IdentityMatrix[n];
taylorSC[X_, K_] := Module[{X2 = X . X, tC, tS, C, S, idm = IdentityMatrix[Length[X]]},
  tC = idm; C = idm; tS = X; S = X;
  Do[tC = -tC . X2/((2 k - 1) (2 k)); C += tC; tS = -tS . X2/((2 k) (2 k + 1)); S += tS, {k, 1, K}]; {S, C}];
refSC[A_] := Module[{s0 = Max[0, Ceiling[Log2[Norm[A]]]], SC}, SC = taylorSC[SetPrecision[A, 90]/2^s0, 45];
  Do[SC = {2 SC[[1]] . SC[[2]], id - 2 SC[[1]] . SC[[1]]}, {s0}]; SC];
readM[name_, suf_] := N[Import[FileNameJoin[{outdir, name <> "_" <> suf <> ".txt"}], "Table"]];
absErr[M_, R_] := Norm[M - R, "Frobenius"];
fmt[x_] := ToString[NumberForm[N[x], 3]];
jac["norm", a_] := {{2 Cos[a], 2 Sin[a]}, {-4 Sin[a], 0}};
jac["sb", a_] := {{2 Cos[a], 2 Sin[a]}, {0, 4 Cos[a]}};
sOf[name_] := First[Select[idx, #[[1]] == name &]][[3]];
Do[Module[{a0 = ser[[1]], seedName = ser[[2]], ref0, A0, dS0, dC0},
  A0 = readM[seedName, "A"]; ref0 = N[refSC[A0]];
  dS0 = absErr[readM[seedName, "Sn"], ref0[[1]]]; dC0 = absErr[readM[seedName, "Cn"], ref0[[2]]];
  Print["series a0=", a0, " (", seedName, ", s=", sOf[seedName], "): seed absolute errors |dS0|=", fmt[dS0/u], "u  |dC0|=", fmt[dC0/u], "u   first-step factors 4|sin a0|=", fmt[4 Abs[Sin[a0]]], " 4|cos a0|=", fmt[4 Abs[Cos[a0]]]];
  Do[Module[{name = "pm_rho" <> ToString[NumberForm[a0 2^j, 6]], A, ref, s, meas, pred},
    If[Length[Select[idx, #[[1]] == name &]] == 0, Continue[]];
    A = readM[name, "A"]; ref = N[refSC[A]]; s = sOf[name];
    meas = Table[{absErr[readM[name, If[v == "norm", "Sn", "Sb"]], ref[[1]]], absErr[readM[name, If[v == "norm", "Cn", "Cb"]], ref[[2]]]}/u, {v, {"norm", "sb"}}];
    pred = Table[Module[{P = IdentityMatrix[2]}, Do[P = jac[v, a0 2^i] . P, {i, 0, s - 1}]; Abs[P] . {dS0, dC0}/u], {v, {"norm", "sb"}}];
    Print["  ", name, " s=", s, "   I-2S^2: sin meas ", fmt[meas[[1, 1]]], " pred ", fmt[pred[[1, 1]]], " | cos meas ", fmt[meas[[1, 2]]], " pred ", fmt[pred[[1, 2]]],
      "    2C^2-I: sin meas ", fmt[meas[[2, 1]]], " pred ", fmt[pred[[2, 1]]], " | cos meas ", fmt[meas[[2, 2]]], " pred ", fmt[pred[[2, 2]]],
      "    cos ratio meas/pred: ", fmt[meas[[1, 2]]/pred[[1, 2]]], ", ", fmt[meas[[2, 2]]/pred[[2, 2]]]]], {j, 1, 12}]],
  {ser, {{6, "pm_rho6"}, {8, "pm_rho8"}}}];
