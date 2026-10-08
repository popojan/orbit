(* 33: structure of the class T_h: T_Identity, T_(h_m) = h_(m+1), T_(sin+cos) = sin+cos, real attracting fixed points. *)
tOp[h_][z_] := h[-z/2] (h[z/2] - h[-z/2]) + 1;
hs[1][z_] := 1 + z; hs[m_][z_] := Expand[tOp[hs[m - 1]][z]];
Print["T_Identity(z) = ", Expand[tOp[Identity][z]], " (~ u^2 + c with c = a d + b/2 - b^2/4 = ", (-1/2) 1 + 0 - 0, ")"];
Print["T_{1+z} = ", hs[2][z], " ~ u^2 + ", (-1/2) 1 + 1/2 - 1/4, ";  T_{h_m} = h_{m+1} for m = 1..4: ", Table[Expand[tOp[hs[m]][z] - hs[m + 1][z]] === 0, {m, 1, 4}]];
Print["T_{sin+cos} = sin + cos: ", FullSimplify[tOp[Sin[#] + Cos[#] &][z] - (Sin[z] + Cos[z])] == 0];
Print["iter[1/2, Identity, 3] = ", Nest[tOp[Identity], 1/2, 3], ";  attracting fixed point of 1 - z^2/2: ", Sqrt[3] - 1 // N];
fp = x /. FindRoot[Sin[x] + Cos[x] == x, {x, 1.2}]; Print["sin + cos: real fixed point ", fp, ", multiplier ", Cos[fp] - Sin[fp]];
Do[Module[{p = hs[m][z], r}, r = z /. FindRoot[p == z, {z, 1.25}]; Print["h_", m, ": fixed point ", r, ", multiplier ", D[p, z] /. z -> r]], {m, 2, 7}];
