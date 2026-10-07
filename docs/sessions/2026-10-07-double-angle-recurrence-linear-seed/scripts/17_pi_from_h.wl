(* 17: H19 — pi from the sqrt2-free form h_m = S_m + C_m, no irrational scaling: zeros of h_m near -pi/4 and 3pi/4. *)
hRec[x_, 1] := 1 + x;
hRec[x_, k_Integer] := hRec[-x/2, k - 1] (hRec[x/2, k - 1] - hRec[-x/2, k - 1]) + 1;
hNum[x_?NumericQ, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; Total[sc]];   (* numeric only: keeps FindRoot from building the symbolic tree *)
Print["h_m numeric == recursive at x=37/100, m=5: ", hNum[37/100, 5] - (hRec[x, 5] /. x -> 37/100)];
Do[Module[{xm, xp},
  xm = x /. FindRoot[hNum[x, m] == 0, {x, N[-Pi/4, 60]}, WorkingPrecision -> 55, AccuracyGoal -> 45];
  xp = x /. FindRoot[hNum[x, m] == 0, {x, N[3 Pi/4, 60]}, WorkingPrecision -> 55, AccuracyGoal -> 45];
  Print["m=", m, "  x+ - x- = ", N[xp - xm, 22], "   deviation from pi ", N[xp - xm - Pi, 4], "   predicted -(7/6) pi^3 4^-m = ", N[-(7/6) Pi^3 4^-m, 4], "   ratio ", N[(xp - xm - Pi)/(-(7/6) Pi^3 4^-m), 8]]], {m, 6, 30, 6}];
Print["even part of h_m is C_m (dyadic): ", Expand[(hRec[x, 4] + hRec[-x, 4])/2]];
