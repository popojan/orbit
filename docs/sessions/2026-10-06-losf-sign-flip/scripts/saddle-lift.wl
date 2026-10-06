Xc[n_, r2_] := (r2 - n)/(n - 1);
Q[n_, r2_] := 2 Xc[n, r2]^2 - r2;
(* real points: zeta = X ± iY on S_r; lift to saddle z = x^2 - y^2, midpoint height *)
Y2[n_, r2_] := r2 - Xc[n, r2]^2;
Print["real pts: saddle height X^2-Y^2 == Q: ", Simplify[Xc[n, r2]^2 - Y2[n, r2] - Q[n, r2]]];
(* limit points L1,L2 = X ∓ sqrt(X^2-r^2): lift (L, L^2), midpoint height *)
{L1, L2} = {Xc[n, r2] - Sqrt[Xc[n, r2]^2 - r2], Xc[n, r2] + Sqrt[Xc[n, r2]^2 - r2]};
Print["limit pts: (L1^2+L2^2)/2 == Q: ", Simplify[(L1^2 + L2^2)/2 - Q[n, r2]], "   midpoint x == X: ", Simplify[(L1 + L2)/2 - Xc[n, r2]]];
(* isoline m=-1/2: u = r^2 = 1/n *)
Print["X on isoline: ", Simplify[Xc[1/u, u]], "   Q as function of X: ", Expand[Q[1/u, u] /. u -> -1 - X]];
Print["isoline real pts? X^2 - r^2 = ", Expand[Xc[1/u, u]^2 - u], " (>0 for all u: limit points)"];
(* flip u->-u acts on chord as reflection about -1; axis reflection about -1/4; composition *)
Print["flip: X(-u) + X(u) = ", Simplify[Xc[-1/u, -u] + Xc[1/u, u]], "   axis: X(-3/2-u)+X(u) = ", Simplify[Xc[1/(-3/2 - u), -3/2 - u] + Xc[1/u, u]]];
Print["vertex of Q(X)=2X^2+X+1 at X = ", X /. Solve[D[2 X^2 + X + 1, X] == 0, X][[1]], "  -> u = ", -1 - (-1/4), ", n = ", 1/(-3/4)];
Print["Q(X) on isoline: ", Simplify[Together[Q[1/u, u] /. u -> -1 - X]]];
Print["X^2 - r^2 on isoline: ", Factor[Together[Xc[1/u, u]^2 - u]]];
