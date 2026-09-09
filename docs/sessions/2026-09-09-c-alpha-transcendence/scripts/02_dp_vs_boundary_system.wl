(* 02_dp_vs_boundary_system.wl -- H-T3 failed for C(phi) (DP 0.268434 vs the
   paper's quoted 0.26934). Decide which is right: compare the DP survival
   probability with the exact boundary-system C(p/q) at rational slopes, and
   bracket C(phi) between C(55/34) < C(phi) < C(34/21) from the boundary system.
   Run: wolframscript -file 02_dp_vs_boundary_system.wl *)

Off[General::stop]; Off[N::precsm];

firstRuinDP[alpha_, mMax_Integer, wp_Integer] := Module[
  {s0, sMax, dVec, dNext, suf, rise, fList, rhoN, oneMinusRho, x, s, t},
  s0 = Floor[alpha];
  sMax = s0 + Floor[alpha (mMax + 1)] + 2;
  rhoN = SetPrecision[1/2, wp]; oneMinusRho = 1 - rhoN;
  dVec = ConstantArray[SetPrecision[0, wp], sMax + 1];
  dVec[[s0 + 1]] = SetPrecision[1, wp];
  fList = ConstantArray[0, mMax];
  Do[
    fList[[x]] = Sum[dVec[[s + 1]] rhoN^(s + 1), {s, 0, sMax}];
    rise = Floor[alpha (x + 1)] - Floor[alpha x];
    suf = ConstantArray[SetPrecision[0, wp], sMax + 2];
    Do[suf[[t + 1]] = dVec[[t + 1]] + rhoN suf[[t + 2]], {t, sMax, 0, -1}];
    dNext = ConstantArray[SetPrecision[0, wp], sMax + 1];
    Do[If[s - rise >= 0, dNext[[s + 1]] = oneMinusRho suf[[s - rise + 1]]], {s, 0, sMax}];
    dVec = dNext,
    {x, 1, mMax}];
  fList];
cDP[alpha_, mMax_, wp_] := (1 - Total[firstRuinDP[alpha, mMax, wp]])/2;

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

Print["=== DP vs boundary system at rational slopes (M = 800 columns) ==="];
Do[Module[{p = t[[1]], q = t[[2]], a, cd, cb},
    a = p/q; cd = cDP[a, 800, 40]; cb = ruinSystems[p, q, 40];
    Print[p, "/", q, "  DP = ", N[cd, 14], "  boundary = ", N[cb, 14], "  diff = ", N[cd - cb, 3]]],
  {t, {{3, 2}, {5, 3}, {8, 5}, {13, 8}, {21, 13}, {7, 4}, {5, 2}}}];

Print["=== bracket C(phi) by boundary-system values at Fibonacci convergents ==="];
Do[Module[{p = Fibonacci[k + 1], q = Fibonacci[k], cb},
    cb = ruinSystems[p, q, If[q > 40, 60, 40]];
    Print[p, "/", q, If[EvenQ[k], "  (below phi)", "  (above phi)"], "  C = ", N[cb, 12]]],
  {k, 4, 11}];
Print["DP C(phi) = 0.26843365629724983562908...  (paper quotes 0.26934)"];
