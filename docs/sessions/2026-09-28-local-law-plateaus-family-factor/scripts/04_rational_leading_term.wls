(* 04: the normalized rise D/C(alpha) of a plateau against the rational leading term Sum b(s) over the
   family (b = first term of Lambda, Theorem [Exact jump]); and trace / norm of C(p/q) from the conjugate
   polynomial.  README section 4a. *)
<< Orbit`
prec = 25;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
qMin[lo_, hi_] := Module[{q = 1}, While[Floor[hi q] <= lo q, q++]; q];
qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q];
pRange[n_, m1_, m2_] := Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, m1 + 1, m2}];
incr[a_, eps_, side_, cA_] := Module[{x = a + side eps, q, nmax, s = 0, f1, f2},
  q = If[side < 0, qMin[x, a], qMinRight[a, x]];
  nmax = q + Ceiling[prec Log[10]/Log[1/mu[N[a]]]] + 400;
  Do[f1 = Floor[a n]; f2 = Floor[x n];
   If[f1 != f2, s += N[pRange[n, Min[f1, f2], Max[f1, f2]], prec]/n], {n, 1, nmax}];
  {q, If[side < 0, cA (1 - Exp[-s]), cA (Exp[s] - 1)]}];
b[r_] := With[{p = Numerator[r], q = Denominator[r]}, Binomial[p + q, p] 2^-(p + q)/(p + q)];
test[name_, cf_, fam_, side_, ms_] := Module[{al = FromContinuedFraction[cf], cA, dist},
  cA = BeattyBarrierConstant[al, WorkingPrecision -> prec]; dist = Abs[al - #] & /@ fam;
  Print["=== ", name, "  mu = ", N[mu[al], 6]];
  Print["m*  q    (D/C)/Sum b - 1     mu^q"];
  Do[Module[{eps = If[m == 1, 3/2 dist[[1]], Sqrt[dist[[m]] dist[[m - 1]]]], q, D, rb},
     {q, D} = incr[al, eps, side, cA]; rb = Total[b /@ fam[[m ;;]]];
     Print[m, "   ", q, "   ", ScientificForm[N[D/cA/rb - 1, 4], 4], "   ", ScientificForm[N[mu[al]^q, 3], 3]]], {m, ms}]];
test["one-big, left", Join[{1, 1, 30}, ConstantArray[1, 40]], Table[(1 + 2 m)/(1 + m), {m, 1, 30}], -1, {5, 10, 20, 25, 30}];
cfL = {1, 2, 4, 81}; q3 = Denominator[FromContinuedFraction[cfL]]; cfL = Append[cfL, q3^2];
q4 = Denominator[FromContinuedFraction[cfL]]; cfL = Join[cfL, {q4^2, 1}];
test["alpha_L, right", cfL, Table[(3 + 13 m)/(2 + 9 m), {m, 1, 81}], +1, {49, 65, 78, 80}];
Print["=== norms and traces of C(p/q) from the conjugate polynomial"];
Do[With[{P = BeattyBarrierPolynomial[r, x]},
   Print[r, ": degree ", Exponent[P, x], ", trace ", -Coefficient[P, x, Exponent[P, x] - 1], " (Binomial[p+q,q] = ", Binomial[Numerator[r] + Denominator[r], Denominator[r]], "), norm ", (-1)^Exponent[P, x] Coefficient[P, x, 0]]],
 {r, {2, 3, 4, 5, 3/2, 5/2, 7/2, 4/3, 5/3, 7/3, 5/4, 7/4, 6/5}}];
