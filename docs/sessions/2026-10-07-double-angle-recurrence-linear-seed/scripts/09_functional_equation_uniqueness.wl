(* 09: does the single-function equation g(x) = sqrt2 [g(-x/2)(g(x/2) - g(-x/2)) + 1/2] determine g among power series? *)
nmax = 9;
g[x_] := Sum[a[n] x^n, {n, 0, nmax}];
eqs = CoefficientList[Normal[Series[g[x] - Sqrt[2] (g[-x/2] (g[x/2] - g[-x/2]) + 1/2), {x, 0, nmax}]], x];
Print["order 0: ", Simplify[eqs[[1]]], "  -> a0 = ", Solve[eqs[[1]] == 0, a[0]]];
Print["order 1 with a0 = 1/sqrt2: ", Simplify[eqs[[2]] /. a[0] -> 1/Sqrt[2]], "  (a1 free)"];
Print["linear coefficient of a[n] at order n, n=2..9: ", Table[Simplify[Coefficient[eqs[[n + 1]] /. a[0] -> 1/Sqrt[2], a[n]]], {n, 2, nmax}], "  vs 1 - 2^(1-n) for odd n, 1 for even n"];
sol = Solve[Thread[(eqs[[3 ;;]] /. a[0] -> 1/Sqrt[2] /. a[1] -> lam/Sqrt[2]) == 0], Table[a[n], {n, 2, nmax}]];
Print["number of power-series solutions with given a1: ", Length[sol]];
Print["difference from the series of sin(lam x + pi/4): ", Simplify[(g[x] /. a[0] -> 1/Sqrt[2] /. a[1] -> lam/Sqrt[2] /. First[sol]) - Normal[Series[Sin[lam x + Pi/4], {x, 0, nmax}]]]];
