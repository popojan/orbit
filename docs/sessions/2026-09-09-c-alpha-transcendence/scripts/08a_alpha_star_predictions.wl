(* 08a_alpha_star_predictions.wl -- predicted law P(alpha* = p/q) = 2 J(p/q) for
   coprime p/q <= 5 with q <= 6, from the boundary systems; band prediction for
   E[alpha*]. Writes 08_predictions.tsv. *)
Off[General::stop]; Off[N::precsm];
SetDirectory["/home/jan/github/orbit/docs/sessions/2026-09-09-c-alpha-transcendence/scripts"];
ruinSystems[pp_Integer, qq_Integer, wp_] := Module[
  {alpha = pp/qq, rise, poly, rts, amps, mat, matMod, cStd, cMod, s0 = Floor[pp/qq], j0},
  j0 = Mod[1, qq];
  rise = Table[Floor[alpha (j + 1)] - Floor[alpha j], {j, 0, qq - 1}];
  poly = (2 tVar - 1)^qq - tVar^(pp + qq);
  rts = Select[tVar /. NSolve[poly == 0, tVar, WorkingPrecision -> wp], Abs[#] < 1 - 10^-12 &];
  amps = Table[If[j == 0, 1, Product[(2 rts[[i]] - 1)/rts[[i]]^(rise[[m + 1]] + 1), {m, 0, j - 1}]], {j, 0, qq - 1}, {i, qq}];
  mat = Table[amps[[j + 1, i]]/rts[[i]], {j, 0, qq - 1}, {i, qq}];
  cStd = LinearSolve[mat, ConstantArray[1, qq]];
  matMod = Table[If[j == 0, amps[[1, i]], amps[[j + 1, i]]/rts[[i]]], {j, 0, qq - 1}, {i, qq}];
  cMod = LinearSolve[matMod, ConstantArray[1, qq]];
  Re[{(1 - Sum[cStd[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2,
      (1 - Sum[cMod[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2}]];
rho0[a_] := r /. FindRoot[r^(a + 1) - 2 r + 1 == 0, {r, 0.7}, WorkingPrecision -> 30];
jumpOf[s_] := Module[{p = Numerator[s], q = Denominator[s]},
  If[q == 1, With[{t = 1/rho0[p]}, (t - 1)/(2 t^(p + 1))], Subtract @@ ruinSystems[p, q, 30]]];
targets = Sort[Select[DeleteDuplicates[Flatten[Table[p/q, {q, 1, 6}, {p, q + 1, 5 q}]]], # > 1 &]];
rows = Table[{Numerator[s], Denominator[s], N[2 jumpOf[s], 10]}, {s, targets}];
Export["08_predictions.tsv", Prepend[rows, {"p", "q", "prob"}], "TSV"];
Print["targets: ", Length[targets], "  total predicted mass on targets: ", N[Total[rows[[All, 3]]], 5]];
lo = 1 + NIntegrate[rho0[a]^(a + 1), {a, 1, 40}]; hi = 1 + NIntegrate[rho0[a]^a, {a, 1, 40}];
Print["E[alpha*] band: [", N[lo, 5], ", ", N[hi, 5], "]"];
Export["08_mean_band.txt", ToString[N[{lo, hi}, 8]], "Text"];
