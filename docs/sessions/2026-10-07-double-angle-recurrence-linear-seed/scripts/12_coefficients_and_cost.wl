(* 12_coefficients_and_cost.wl — H14: coefficient law predicted by the phase result; leading coefficients;
   Chebyshev degree per half-width from the Bessel coefficients; cost in multiplications, recurrence vs Chebyshev. *)
sinCosDoubling[x_, m_] := Module[{sc = {x/2^(m - 1), 1}}, Do[sc = {2 sc[[1]] sc[[2]], 1 - 2 sc[[1]]^2}, {m - 1}]; sc];

Print["=== H14 coefficient law: [x^k]S_m / [x^k]sin = 1 - 16 Binomial[k,3] 4^-m + O(16^-m), same for C_m against cos ==="];
Do[Module[{S = Expand[sinCosDoubling[x, m][[1]]], C = Expand[sinCosDoubling[x, m][[2]]]},
  Print["m=", m, "  S: (1-ratio) 4^m/(16 C(k,3)), k=3,5,7,9: ", N[Table[(1 - Coefficient[S, x, k]/((-1)^((k - 1)/2)/k!)) 4^m/(16 Binomial[k, 3]), {k, 3, 9, 2}], 6],
    "   C: k=4,6,8,10: ", N[Table[(1 - Coefficient[C, x, k]/((-1)^(k/2)/k!)) 4^m/(16 Binomial[k, 3]), {k, 4, 10, 2}], 6]]], {m, 6, 11}];
Print["exact at k=3 and k=4 for all m>=3: ", Table[{Simplify[(1 - Coefficient[Expand[sinCosDoubling[x, m][[1]]], x, 3]/(-1/6)) 4^m/16], Simplify[(1 - Coefficient[Expand[sinCosDoubling[x, m][[2]]], x, 4]/(1/24)) 4^m/64]}, {m, 3, 8}]];

Print["=== leading coefficients (dyadic) ==="];
Do[Module[{S = Expand[sinCosDoubling[x, m][[1]]], C = Expand[sinCosDoubling[x, m][[2]]]},
  Print["m=", m, "  S: deg ", Exponent[S, x], " lc ", Coefficient[S, x, Exponent[S, x]], " = ±2^", Log2[Abs[Coefficient[S, x, Exponent[S, x]]]],
    "   C: deg ", Exponent[C, x], " lc ", Coefficient[C, x, Exponent[C, x]], " = ±2^", Log2[Abs[Coefficient[C, x, Exponent[C, x]]]]]], {m, 1, 9}];

Print["=== Chebyshev degree for 1e-16 on [-a,a]: coefficients of sin(x+pi/4) are sqrt2 |J_k(a)|, truncation error ~ first omitted ==="];
chebDeg[a_, eps_] := Module[{d = Max[1, Ceiling[a]]}, While[Sqrt[2] Abs[BesselJ[d + 1, a]] > eps, d++]; d];
Do[Module[{d = chebDeg[N[a, 40], 10^-16]},
  Print["a=", a, "  periods=", N[a/Pi, 3], "  d=", d, "  d - a = ", N[d - a, 3], "  multiplications: Horner/Clenshaw ~", d, ", Paterson-Stockmeyer ~", Ceiling[2 Sqrt[d]]]], {a, {Pi/4, Pi/2, Pi, 2 Pi, 3 Pi, 5 Pi, 10 Pi, 30 Pi, 100 Pi, 1000 Pi}}];

Print["=== recurrence on [-X,X]: level m from the law, sup error on a 2001-point grid, multiplications 2(m-1) ==="];
approx[x_, m_] := Total[sinCosDoubling[x, m]]/Sqrt[2];
Do[Module[{m = Ceiling[Log[4, (8/3) X^3/10^-16]], g, e},
  g = Table[N[X (2 k/2000 - 1), 60], {k, 0, 2000}];
  e = Max[Table[Abs[approx[t, m] - (Sin[t] + Cos[t])/Sqrt[2]], {t, g}]];
  Print["X=", X, "  periods=", N[X/Pi, 3], "  m=", m, "  sup error ", N[e, 3], "  law (8/3)X^3/4^m=", N[(8/3) X^3/4^m, 3], "  multiplications ", 2 (m - 1), "  hidden degree ", N[Ceiling[2^m/3], 3],
    "  Chebyshev degree for the same interval ", chebDeg[N[X, 40], 10^-16]]], {X, {Pi, 10 Pi, 100 Pi}}];
Print["multiplications of the recurrence ~ 3 log2 X + log2(1/eps) + 1.4 at eps=1e-16: ", N[Table[3 Log2[X] + Log2[10^16] + 1.4, {X, {Pi, 10 Pi, 100 Pi}}], 4]];
Print["crossover where Horner-Chebyshev costs more than the recurrence (d(a) > 2(m-1)): ", Select[Table[{N[a/Pi, 3], chebDeg[N[a, 40], 10^-16], 2 (Ceiling[Log[4, (8/3) a^3/10^-16]] - 1)}, {a, Pi Range[1, 40]}], #[[2]] > #[[3]] &][[1]]];
