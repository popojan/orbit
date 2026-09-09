(* 04_smooth_bound_check.wl -- numerical check of the smooth upper bound theorem
   (2026-09-09): rho0^(a+1) <= rho(a) < rho0^a for the exact boundary-system
   rho(p/q) = 1 - 2 C(p/q), all coprime slopes with q <= 7, equality at integers.
   Proof idea: s_t = floor(sigma_t) with sigma_t = a (tau_t+1) - u_t, so ruin
   iff sigma < 0; martingale rho0^sigma; overshoot sigma_T in [-1, 0).
   Run: wolframscript -file 04_smooth_bound_check.wl *)

Off[General::stop]; Off[N::precsm];

ruinSystems[pp_Integer, qq_Integer, wp_] := Module[
  {alpha = pp/qq, rise, poly, rts, amps, mat, cStd, s0 = Floor[pp/qq], j0},
  j0 = Mod[1, qq];
  rise = Table[Floor[alpha (j + 1)] - Floor[alpha j], {j, 0, qq - 1}];
  poly = (2 tVar - 1)^qq - tVar^(pp + qq);
  rts = Select[tVar /. NSolve[poly == 0, tVar, WorkingPrecision -> wp], Abs[#] < 1 - 10^-12 &];
  If[Length[rts] != qq, Return[$Failed]];
  amps = Table[If[j == 0, 1, Product[(2 rts[[i]] - 1)/rts[[i]]^(rise[[m + 1]] + 1), {m, 0, j - 1}]], {j, 0, qq - 1}, {i, qq}];
  mat = Table[amps[[j + 1, i]]/rts[[i]], {j, 0, qq - 1}, {i, qq}];
  cStd = LinearSolve[mat, ConstantArray[1, qq]];
  Re[(1 - Sum[cStd[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2]];

rho0[a_] := r /. FindRoot[r^(a + 1) - 2 r + 1 == 0, {r, 0.7}, WorkingPrecision -> 40];

slopes = Select[DeleteDuplicates[Flatten[Table[p/q, {q, 1, 7}, {p, q + 1, 6 q}]]], # > 1 &];
res = Table[Module[{p = Numerator[s], q = Denominator[s], c, rho, r0},
    c = If[q == 1, 1 - rho0[s], ruinSystems[p, q, 40]];
    rho = 1 - 2 c; r0 = rho0[s];
    {s, N[r0^(s + 1), 8], N[rho, 8], N[r0^s, 8], r0^(s + 1) <= rho + 10^-30, rho < r0^s, N[(rho - r0^(s + 1))/rho, 3]}],
  {s, slopes}];
Print["slope | rho0^(a+1) | rho | rho0^a | lower ok | upper ok | rel slack"];
Do[Print[Row[r, "  "]], {r, res}];
Print["all lower bounds hold: ", And @@ res[[All, 5]], "   all upper bounds hold: ", And @@ res[[All, 6]], "   n = ", Length[res]];
Print["non-integer slack range: ", MinMax[Select[res, Denominator[#[[1]]] > 1 &][[All, 7]]]];
Print["integer slopes slack (should be 0): ", Select[res, Denominator[#[[1]]] == 1 &][[All, {1, 7}]]];

(* --- left limits: L(a) = (1 - rho0^a)/2 <= C^-(a), equality iff a integer --- *)
ruinMod[pp_Integer, qq_Integer, wp_] := Module[
  {alpha = pp/qq, rise, poly, rts, amps, matMod, cMod, s0 = Floor[pp/qq], j0},
  j0 = Mod[1, qq];
  rise = Table[Floor[alpha (j + 1)] - Floor[alpha j], {j, 0, qq - 1}];
  poly = (2 tVar - 1)^qq - tVar^(pp + qq);
  rts = Select[tVar /. NSolve[poly == 0, tVar, WorkingPrecision -> wp], Abs[#] < 1 - 10^-12 &];
  If[Length[rts] != qq, Return[$Failed]];
  amps = Table[If[j == 0, 1, Product[(2 rts[[i]] - 1)/rts[[i]]^(rise[[m + 1]] + 1), {m, 0, j - 1}]], {j, 0, qq - 1}, {i, qq}];
  matMod = Table[If[j == 0, amps[[1, i]], amps[[j + 1, i]]/rts[[i]]], {j, 0, qq - 1}, {i, qq}];
  cMod = LinearSolve[matMod, ConstantArray[1, qq]];
  Re[(1 - Sum[cMod[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2]];
Print["=== left limits vs smooth lower bound L(a) = (1 - rho0^a)/2 ==="];
resL = Table[Module[{p = Numerator[s], q = Denominator[s], cm, lo, r0},
    r0 = rho0[s]; lo = (1 - r0^s)/2;
    cm = If[q == 1, lo, ruinMod[p, q, 40]];
    {s, N[lo, 8], N[cm, 8], cm >= lo - 10^-30, N[(cm - lo)/cm, 3]}], {s, slopes}];
Do[Print[Row[r, "  "]], {r, resL}];
Print["L <= C^- everywhere: ", And @@ resL[[All, 4]], "   min rel gap at non-integers: ", Min[Select[resL, Denominator[#[[1]]] > 1 &][[All, 5]]]];
