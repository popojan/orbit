(* 01_high_precision_C_phi.wl -- C(phi), C(sqrt2) to ~45 digits by exact DP of
   the free gap walk with the irrational staircase, then RootApproximant test
   (H-T1..H-T3 of README.md). Run: wolframscript -file 01_high_precision_C_phi.wl *)

Off[General::stop]; Off[N::precsm];

(* first-ruin probabilities F_1..F_mMax under P (ups per column Geom(1/2)) *)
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

muF[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
thetaStar[a_] := Log[2 a/(1 + a)];
tailBound[a_, mMax_] := Exp[thetaStar[a]] muF[a]^(mMax + 2)/(1 - muF[a]);

cValue[alpha_, mMax_, wp_] := Module[{f, sig, tail},
  f = firstRuinDP[alpha, mMax, wp];
  sig = 1 - Total[f];
  tail = N[tailBound[alpha, mMax], 10];
  {sig/2, tail/2}];

heightOf[poly_, x_] := Max[Abs[CoefficientList[poly, x]]];

lllReport[label_, val_, digits_] := Module[{v = N[val, digits], r, mp, h},
  Print["--- ", label, " at ", digits, " digits ---"];
  Do[
    r = RootApproximant[v, d];
    mp = MinimalPolynomial[r, x];
    h = heightOf[mp, x];
    Print["  deg<=", d, ":  found degree ", Exponent[mp, x], "  height ", h,
      "  log10(height)*deg = ", N[Log10[h] Exponent[mp, x], 4],
      If[h < 10^3, "   <-- LOW HEIGHT", ""]],
    {d, {2, 3, 4, 5, 6, 8, 10, 12}}]];

Print["=== C(phi) ==="];
{cPhi, tPhi} = cValue[GoldenRatio, 1500, 80];
Print["C(phi) = ", N[cPhi, 50], "   tail bound (abs) = ", tPhi];
Print["=== C(sqrt2) ==="];
{cS2, tS2} = cValue[Sqrt[2], 3000, 80];
Print["C(sqrt2) = ", N[cS2, 50], "   tail bound (abs) = ", tS2];
Print["H-T3 sanity: C(phi) vs 0.26934: ", N[cPhi, 6], ";  C(sqrt2) in (0.21087, 0.21193)? ", 0.21087 < cS2 < 0.21193];

Print["=== H-T1 / H-T2: RootApproximant heights ==="];
lllReport["C(phi)", cPhi, 45];
lllReport["C(sqrt2)", cS2, 45];
SeedRandom[20260909];
ctrl = RandomReal[{0.2, 0.3}, WorkingPrecision -> 60];
lllReport["control random", ctrl, 45];
lllReport["control algebraic: root of x^3-3x+1 near 0.347", Root[#^3 - 3 # + 1 &, 2], 45];
