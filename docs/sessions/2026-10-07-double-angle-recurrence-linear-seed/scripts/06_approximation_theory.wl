(* 06: H11 — what "not wasting the degree" means: Taylor vs Chebyshev vs the recurrence; degree per period; damped coefficients. *)
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
grid[a_, n_] := Table[N[a (2 k/n - 1), 60], {k, 0, n}];
maxErr[p_, pts_] := Max[Table[Abs[(p /. x -> t) - diagSin[t]], {t, pts}]];
cheb[d_, a_] := Module[{nodes = Table[N[a Cos[(2 k + 1) Pi/(2 (d + 1))], 90], {k, 0, d}]}, InterpolatingPolynomial[Transpose[{nodes, diagSin /@ nodes}], x]];
tay[d_] := Normal[Series[diagSin[x], {x, 0, d}]];
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];
recPoly[m_] := Expand[Total[sinCosDoubling[x, m]]/Sqrt[2]];

Print["=== H11a one period [-pi, pi]: max error by degree ==="];
gPi = grid[Pi, 1200];
Do[Print["H11a d=", d, "  Taylor: ", N[maxErr[tay[d], gPi], 3], "  Chebyshev interpolant: ", N[maxErr[cheb[d, Pi], gPi], 3],
   If[IntegerQ[Log2[3 d - 1]] || MemberQ[{6, 11, 22, 43}, d], "  recurrence of this degree: " <> ToString[N[maxErr[recPoly[First@FirstPosition[{1, 2, 3, 6, 11, 22, 43}, d]], gPi], 3]], ""]], {d, {3, 6, 11, 14, 18, 22, 26, 30}}];

Print["=== H11b degree needed for max error < 1e-16 on [-a, a] (Chebyshev interpolant and Taylor) ==="];
Do[Module[{g = grid[a, 1000], dC, dT},
  dC = 1; While[maxErr[cheb[dC, a], g] > 10^-16 && dC < 120, dC++];
  dT = 1; While[maxErr[tay[dT], g] > 10^-16 && dT < 200, dT++];
  Print["H11b a=", a, " (", N[a/Pi, 3], " periods)  Chebyshev: d=", dC, "   Taylor: d=", dT]], {a, {Pi/4, Pi/2, Pi, 2 Pi, 3 Pi, 5 Pi}}];

Print["=== H11c the recurrence polynomial is the Taylor polynomial with damped coefficients: ratio coeff(S_m, x^k) / coeff(sin, x^k) ==="];
Do[Print["H11c m=", m, "  k=1,3,5,7: ", N[Table[Coefficient[Expand[sinCosDoubling[x, m][[1]]], x, k]/Coefficient[Normal[Series[Sin[x], {x, 0, 9}]], x, k], {k, 1, 7, 2}], 4],
  "   1 - 4^(2-m) = ", N[1 - 4^(2 - m), 4]], {m, 3, 9}];
Print["H11c Euler variant: Im(1+ix/n)^n has coefficients (1/k!) prod_{j<k}(1 - j/n): n=8, k=1,3,5,7: ", N[Table[Product[1 - j/8, {j, 0, k - 1}], {k, 1, 7, 2}], 4]];

Print["=== H11d built-in range reduction of the recurrence: levels for error < 1e-16 at |x| = pi, 10 pi, 100 pi from (8/3)|x|^3/4^m, and the degree of the hidden polynomial ==="];
Do[Module[{m = Ceiling[Log[4, (8/3) X^3/10^-16]], sc},
  sc = Module[{p = {N[X, 60]/2^(m - 1), 1}}, Do[p = {2 p[[1]] p[[2]], 1 - 2 p[[1]]^2}, {m - 1}]; p];
  Print["H11d |x|=", X, "  m=", m, "  measured error ", N[Abs[Total[sc]/Sqrt[2] - diagSin[N[X, 60]]], 3], "  multiplications 2(m-1)=", 2 (m - 1), "  degree ceil(2^m/3)=", Ceiling[2^m/3] // N]], {X, {Pi, 10 Pi, 100 Pi}}];
