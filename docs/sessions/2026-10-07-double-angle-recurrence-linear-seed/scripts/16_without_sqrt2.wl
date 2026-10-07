(* 16: H18 — the sqrt2-free form h = sin + cos; amplitude condition; Pell channel for 1/sqrt2; nothing cancels. *)
h[x_] := Sin[x] + Cos[x];
Print["(a) h(x) - [h(-x/2)(h(x/2) - h(-x/2)) + 1] = ", FullSimplify[h[x] - (h[-x/2] (h[x/2] - h[-x/2]) + 1)]];
g[A_, x_] := A Sin[x + Pi/4];
Print["    general amplitude A: g(x) - (sqrt2/A)[g(-x/2)(g(x/2)-g(-x/2)) + A^2/2] = ", FullSimplify[g[A, x] - Sqrt[2]/A (g[A, -x/2] (g[A, x/2] - g[A, -x/2]) + A^2/2)]];
hRec[x_, 1] := 1 + x;
hRec[x_, k_Integer] := hRec[-x/2, k - 1] (hRec[x/2, k - 1] - hRec[-x/2, k - 1]) + 1;
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
Print["    h_m == S_m + C_m, m=1..6: ", Table[Expand[hRec[x, m] - Total[sinCosDoubling[x, m]]] === 0, {m, 1, 6}]];
submitted[x_, 1] := x + Sqrt[2]/2;
submitted[x_, k_] := Sqrt[2] (submitted[-x/2, k - 1] (-submitted[-x/2, k - 1] + submitted[x/2, k - 1]) + 1/2);
Print["    submitted[y, m] == h_m(sqrt2 y)/sqrt2, m=1..5: ", Table[Simplify[submitted[y, m] - hRec[Sqrt[2] y, m]/Sqrt[2]] === 0, {m, 1, 5}]];
Print["    h_3 = ", Expand[hRec[x, 3]], "   (all dyadic)"];
Print["(b) Pell/Newton channel for 1/sqrt2: "];
pell = NestList[{#[[1]]^2 + 2 #[[2]]^2, 2 #[[1]] #[[2]]} &, {3, 2}, 4];
Print["    (x_k, y_k) = ", pell, "   errors |y/x - 1/sqrt2| = ", N[Table[Abs[p[[2]]/p[[1]] - 1/Sqrt[2]], {p, pell}], 3]];
Print["    Newton for sqrt2 is the same map: x'/y' = (r + 2/r)/2 with r = x/y: ", Simplify[(x^2 + 2 y^2)/(2 x y) - ((x/y) + 2/(x/y))/2]];
Print["    product h_3(x) * 12/17 = ", Expand[hRec[x, 3] 12/17], "   denominators ", Denominator /@ CoefficientList[Expand[hRec[x, 3] 12/17], x], "  (nothing cancels; exact target coefficients are 1/sqrt2 times dyadics)"];
Print["    error budget at x=1, m=10, Pell step 3 (408/577): trig part ", N[Abs[hRec[1, 10] - h[1]], 3], "  times 1/sqrt2;  sqrt2 part ", N[Abs[h[1]] Abs[408/577 - 1/Sqrt[2]], 3]];
Print["(c) hyperbolic double angle on x^2 - 2y^2 = 1: (x^2 + 2y^2)^2 - 2(2xy)^2 - (x^2 - 2y^2)^2 = ", Expand[(x^2 + 2 y^2)^2 - 2 (2 x y)^2 - (x^2 - 2 y^2)^2],
  ";  cosh 2u = 1 + 2 sinh^2 u: ", Simplify[Cosh[2 u] - (1 + 2 Sinh[u]^2)]];
