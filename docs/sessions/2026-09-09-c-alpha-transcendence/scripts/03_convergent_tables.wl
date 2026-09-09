(* 03_convergent_tables.wl -- recompute the convergent-approximation tables of
   the merged paper (Examples phi-conv and bessel-conv) with the exact C(alpha)
   from the DP (script 01) and exact boundary-system values at convergents.
   Run: wolframscript -file 03_convergent_tables.wl *)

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
muF[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);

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

convTable[label_, alpha_, cAlpha_, convs_, wp_] := Module[{rows = {}, errs},
  Print["=== ", label, "  C(alpha) = ", N[cAlpha, 20], " ==="];
  errs = Table[Module[{p = Numerator[c], q = Denominator[c], cb, e},
      cb = If[q == 1, (1 - (1/x /. FindRoot[x^(p + 1) - 2 x + 1 == 0, {x, 0.6}, WorkingPrecision -> 40]) ) , ruinSystems[p, q, wp]];
      e = cb - cAlpha;
      {c, If[c > alpha, "above", "below"], e}], {c, convs}];
  Do[Module[{c = errs[[i, 1]], side = errs[[i, 2]], e = errs[[i, 3]], ratio},
      ratio = If[i > 2, N[e/errs[[i - 2, 3]], 3], "---"];
      Print[c, "  ", side, "  |err| = ", ScientificForm[N[Abs[e], 3], 2], "  same-side ratio = ", ratio]],
    {i, Length[errs]}]];

Print["C(k) for k = 2 (needed for 2/1): C(2) = 1 - 1/phi = ", N[1 - 1/GoldenRatio, 12]];
cPhi = cDP[GoldenRatio, 1500, 60];
fibConvs = Table[Fibonacci[k + 1]/Fibonacci[k], {k, 2, 11}];
convTable["golden ratio", GoldenRatio, cPhi, fibConvs, 60];

alphaB = BesselI[0, 2]/BesselI[1, 2];
Print["alpha_B = ", N[alphaB, 15], "  CF: ", ContinuedFraction[alphaB, 7], "  mu(alpha_B) = ", N[muF[alphaB], 6]];
cB = cDP[alphaB, 1500, 60];
bConvs = Rest[Convergents[alphaB, 6]];
convTable["Bessel ratio I0(2)/I1(2)", alphaB, cB, bConvs, 70];
Print["C(alpha_B) = ", N[cB, 45]];
