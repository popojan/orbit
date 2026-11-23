(* post hoc after H1 failed: direct check of P(275) with Jan's code, (the list of all non-integral n is in 63, Python) *)
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a];
P[n_] := Rep[Drop[FareySequence[n], 1]];
p274 = P[274]; p275 = P[275];
Print["Denominator P(274) = ", Denominator[p274], ", Denominator P(275) = ", FactorInteger@Denominator[p275]];
mertens = Accumulate[MoebiusMu[Range[3000]]];
M[x_] := If[x < 1, 0, mertens[[Floor[x]]]];
kap[p_, j_] := IntegerExponent[Binomial[2 j, j], p];
vP[p_, n_] := Sum[M[n/j] kap[p, j], {j, Ceiling[p/2], n}];
Print["v_29(P(275)) by the formula: ", vP[29, 275]];
