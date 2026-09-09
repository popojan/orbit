(* 08_series_highprec.wl  (session 2026-09-09-spitzer-column-formula)

   High-precision values of C(alpha) from the Sparre Andersen series, for the table in the
   revised paper, and comparison with the 45/47-digit dynamic-programming values quoted there:
     C(phi)   = 0.268433656297249835629080126665117111276220900...
     C(Sqrt2) = 0.210868174592091049628512311018633334058850271...
     C(I0(2)/I1(2)) = 0.21591763249325913...
   Truncation: tail after N terms <= mu^N/(N(1-mu)), mu = (a+1)^(a+1)/(2^(a+1) a^a).
*)
wp = 60;
cdf[n_, m_] := If[m < 0, 0, BetaRegularized[1/2, n, m + 1]];
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
sigmaSeries[alpha_, digits_] := Module[{m = N[mu[alpha], 20], nmax, s},
  nmax = Ceiling[(digits + 2) Log[10]/(-Log[m])];
  s = Sum[N[1 - cdf[n, Floor[alpha n]], wp]/n, {n, 1, nmax}];
  {Exp[-s], nmax, N[m, 8]}];

Do[
  With[{name = a[[1]], alpha = a[[2]]},
    Module[{r = sigmaSeries[alpha, 50]},
      Print[name, ":  C = ", N[r[[1]]/2, 50], "   (N = ", r[[2]], ", mu = ", r[[3]], ")"]]],
  {a, {{"phi", GoldenRatio}, {"sqrt2", Sqrt[2]}, {"sqrt3", Sqrt[3]}, {"e", E}, {"pi", Pi},
        {"bessel I0(2)/I1(2)", BesselI[0, 2]/BesselI[1, 2]}}}];
Print["paper C(phi)   = 0.268433656297249835629080126665117111276220900"];
Print["paper C(sqrt2) = 0.210868174592091049628512311018633334058850271"];
Print["paper C(bessel)= 0.21591763249325913"];
