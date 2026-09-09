(* 01_tilt_identity_dp.wl -- exact first-ruin-in-column probabilities by DP
   under P (Geom(1/2) ups per column) and under the tilted Q (Geom, mean alpha),
   testing the pre-registered hypotheses H-P1..H-P3 of README.md.
   Run: wolframscript -file 01_tilt_identity_dp.wl *)

Off[General::stop]; Off[N::precsm];

(* first-ruin probabilities F[m], m = 1..mMax, for slope alpha = pp/qq,
   ups-per-column distribution (1-rho) rho^g.  Returns the list {F_1, ..., F_mMax}
   and the survival mass after column mMax. *)
firstRuinDP[pp_Integer, qq_Integer, mMax_Integer, rho_, wp_Integer] := Module[
  {alpha = pp/qq, s0, sMax, dVec, dNext, suf, rise, fList, rhoN, oneMinusRho, x, s, t},
  s0 = Floor[alpha];
  sMax = s0 + Floor[alpha (mMax + 1)] + 2;
  rhoN = SetPrecision[rho, wp]; oneMinusRho = 1 - rhoN;
  dVec = ConstantArray[SetPrecision[0, wp], sMax + 1];
  dVec[[s0 + 1]] = SetPrecision[1, wp];
  fList = ConstantArray[0, mMax];
  Do[
    (* ruin in column x: need at least s+1 ups before the next right-step *)
    fList[[x]] = Sum[dVec[[s + 1]] rhoN^(s + 1), {s, 0, sMax}];
    rise = Floor[alpha (x + 1)] - Floor[alpha x];
    (* suffix sums suf[t] = sum_{s>=t} dVec[s] rho^(s-t) *)
    suf = ConstantArray[SetPrecision[0, wp], sMax + 2];
    Do[suf[[t + 1]] = dVec[[t + 1]] + rhoN suf[[t + 2]], {t, sMax, 0, -1}];
    dNext = ConstantArray[SetPrecision[0, wp], sMax + 1];
    Do[If[s - rise >= 0, dNext[[s + 1]] = oneMinusRho suf[[s - rise + 1]]], {s, 0, sMax}];
    dVec = dNext,
    {x, 1, mMax}];
  {fList, Total[dVec]}
];

muF[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
thetaStar[a_] := Log[2 a/(1 + a)];
(* predicted P-side / Q-side conversion factor at column m *)
tiltFactor[a_, m_] := muF[a]^m (2/(1 + a)) Exp[-thetaStar[a] (1 - FractionalPart[a m])];

(* ---- H-P1: exact tilt identity, several slopes, all columns m <= mMax ---- *)
Print["=== H-P1: F_m^P vs tiltFactor * F_m^Q (max relative discrepancy) ==="];
Do[
  Module[{pp = t[[1]], qq = t[[2]], mMax = t[[3]], alpha, fP, fQ, disc},
    alpha = pp/qq;
    fP = firstRuinDP[pp, qq, mMax, 1/2, 50][[1]];
    fQ = firstRuinDP[pp, qq, mMax, alpha/(1 + alpha), 50][[1]];
    disc = Table[Abs[fP[[m]]/(tiltFactor[alpha, m] fQ[[m]]) - 1], {m, 1, mMax}];
    Print[pp, "/", qq, "  mMax=", mMax, "  max rel disc = ", N[Max[disc], 3],
      "   F_q^P = ", N[fP[[qq]], 8], "   F_q^Q = ", N[fQ[[qq]], 8]]],
  {t, {{3, 2, 60}, {5, 3, 60}, {8, 5, 80}, {13, 8, 80}, {7, 4, 60}, {17, 12, 96}}}];

(* ---- H-P2: local first-passage law Q(tau = m) ~ c m^(-3/2) ---- *)
Print["=== H-P2a: fixed slope, Q(tau=m) m^(3/2) at m = jq, j = 1..  ==="];
Do[
  Module[{pp = t[[1]], qq = t[[2]], jMax = t[[3]], alpha, fQ},
    alpha = pp/qq;
    fQ = firstRuinDP[pp, qq, jMax qq, alpha/(1 + alpha), 40][[1]];
    Print[pp, "/", qq, ":  ",
      Table[{j qq, N[fQ[[j qq]] (j qq)^(3/2), 6]}, {j, 1, jMax}]];
    Print["   local exponent between consecutive j: ",
      Table[N[-Log[fQ[[(j + 1) qq]]/fQ[[j qq]]]/Log[(j + 1)/j], 5], {j, 1, jMax - 1}]]],
  {t, {{3, 2, 120}, {5, 3, 100}, {7, 4, 80}}}];

Print["=== H-P2b: along CF families, Q(tau=q) q^(3/2) ==="];
fibFam = Table[{Fibonacci[k + 1], Fibonacci[k]}, {k, 5, 13}];
pellFam = Module[{cv = Convergents[Sqrt[2], 10]}, Select[{Numerator[#], Denominator[#]} & /@ cv, #[[2]] >= 12 &]];
qTauTable = <||>;
Do[
  Module[{pp = t[[1]], qq = t[[2]], alpha, fQ, val},
    alpha = pp/qq;
    fQ = firstRuinDP[pp, qq, qq, alpha/(1 + alpha), 40][[1]];
    val = fQ[[qq]] qq^(3/2);
    qTauTable[{pp, qq}] = fQ[[qq]];
    Print[pp, "/", qq, "  Q(tau=q) q^(3/2) = ", N[val, 8]]],
  {t, Join[fibFam, pellFam]}];

(* ---- H-P3: exact J vs F_q and vs mu^q Q(tau=q)/alpha ---- *)
ruinSystems[pp_Integer, qq_Integer, wp_] := Module[
  {alpha = pp/qq, rise, poly, rts, amps, mat, matMod, cStd, cMod,
   s0 = Floor[pp/qq], j0},
  j0 = Mod[1, qq];
  rise = Table[Floor[alpha (j + 1)] - Floor[alpha j], {j, 0, qq - 1}];
  poly = (2 tVar - 1)^qq - tVar^(pp + qq);
  rts = Select[tVar /. NSolve[poly == 0, tVar, WorkingPrecision -> wp],
    Abs[#] < 1 - 10^-12 &];
  If[Length[rts] != qq, Return[$Failed]];
  amps = Table[
    If[j == 0, 1, Product[(2 rts[[i]] - 1)/rts[[i]]^(rise[[m + 1]] + 1),
      {m, 0, j - 1}]], {j, 0, qq - 1}, {i, qq}];
  mat = Table[amps[[j + 1, i]]/rts[[i]], {j, 0, qq - 1}, {i, qq}];
  cStd = LinearSolve[mat, ConstantArray[1, qq]];
  matMod = Table[If[j == 0, amps[[1, i]], amps[[j + 1, i]]/rts[[i]]],
    {j, 0, qq - 1}, {i, qq}];
  cMod = LinearSolve[matMod, ConstantArray[1, qq]];
  Re[{(1 - Sum[cStd[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2,
      (1 - Sum[cMod[[i]] amps[[j0 + 1, i]] rts[[i]]^s0, {i, qq}])/2}]];

Print["=== H-P3: J / F_q  and  J / (mu^q Q(tau=q)/alpha),  H_0/F_q - 1 ==="];
Do[
  Module[{pp = t[[1]], qq = t[[2]], wp = t[[3]], alpha, res, jj, fP, h0, fq, pred},
    alpha = pp/qq;
    res = ruinSystems[pp, qq, wp];
    If[res === $Failed, Print[pp, "/", qq, " ruinSystems FAILED"],
      jj = res[[1]] - res[[2]];
      fP = firstRuinDP[pp, qq, 4 qq, 1/2, 40][[1]];
      fq = fP[[qq]];
      h0 = Sum[fP[[j qq]], {j, 1, 4}];
      pred = muF[alpha]^qq qTauTable[{pp, qq}]/alpha;
      Print[pp, "/", qq, "  J = ", N[jj, 7], "  J/F_q = ", N[jj/fq, 6],
        "  F_q/(mu^q Q/alpha) = ", N[fq/pred, 8],
        "  H0/F_q - 1 = ", N[h0/fq - 1, 4],
        "  J q^(3/2)/mu^q = ", N[jj qq^(3/2)/muF[alpha]^qq, 6]]]],
  {t, {{8, 5, 40}, {13, 8, 40}, {21, 13, 40}, {34, 21, 40}, {55, 34, 50}, {89, 55, 60},
       {144, 89, 70}, {17, 12, 40}, {41, 29, 40}, {99, 70, 50}, {239, 169, 60}}}];
