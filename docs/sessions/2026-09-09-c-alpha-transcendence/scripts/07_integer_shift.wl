(* 07_integer_shift.wl -- what the shift alpha -> alpha+1 does: deviation of the
   normalized position t(k+f) from the sawtooth limit 2-2^f, and normalized jumps
   (t - t^-)(k+f), for f = 1/2 (q=2) and 1/3 (q=3), k = 1..9; ratios per unit shift.
   Prediction (pre-registered in README): both decay geometrically with ratio -> 1/2
   for the deviation and -> 2^{-(q-1)} for the normalized jump. *)
Off[General::stop]; Off[N::precsm];
rho0[a_] := r /. FindRoot[r^(a + 1) - 2 r + 1 == 0, {r, 0.7}, WorkingPrecision -> 40];
bothSystems[pp_Integer, qq_Integer, wp_] := Module[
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
tPair[s_] := Module[{r = bothSystems[Numerator[s], Denominator[s], 40], r0 = rho0[s], lo, up},
  lo = (1 - r0^s)/2; up = 1 - r0; {(r[[1]] - lo)/(up - lo), (r[[2]] - lo)/(up - lo)}];
Do[Module[{lim = 2 - 2^f, dev, jmp},
  dev = Table[tPair[k + f][[1]] - lim, {k, 1, 9}];
  jmp = Table[Subtract @@ tPair[k + f], {k, 1, 9}];
  Print["f = ", f, "  (q = ", Denominator[f], ")"];
  Print["  deviation t(k+f) - (2-2^f): ", N[dev, 3]];
  Print["  ratios per shift:            ", N[Ratios[dev], 3]];
  Print["  normalized jump t - t^-:     ", N[jmp, 3]];
  Print["  ratios per shift:            ", N[Ratios[jmp], 3], "   predicted -> ", N[2^(-(Denominator[f] - 1)), 3]]],
  {f, {1/2, 1/3, 1/4}}];
