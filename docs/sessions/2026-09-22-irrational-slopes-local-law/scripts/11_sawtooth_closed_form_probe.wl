(* 11_sawtooth_closed_form_probe.wl -- adversarial follow-up to script 10: if the Mellin route puts
   the arithmetic factor into the Dirichlet series D(s, a) = Sum {n a} n^-s, is there a closed form
   at the Gauss-FIXED point a = phi, where the renormalisation closes in one step?

   Split:  D(s, a) = Zeta[s]/2 + Psi(s, a),  Psi(s, a) = Sum ((n a)) n^-s  (sawtooth, mean zero).
   The Zeta[s]/2 half contributes an ANALYTIC term (a polylogarithm in mu), so all the arithmetic
   sits in Psi.  Pre-registered probes at a = phi, 40 digits:
     P1  Psi(2, phi) and Psi(3, phi) against the basis {1, Zeta[s], Log[phi], Sqrt[5], Pi^2}
         by integer relation (LLL), height cap 10^6.  A relation of height <= 10^6 found at 40
         digits is meaningful; heights near 10^(40/k) are pigeonhole artefacts and are rejected.
     P2  the same for the exact arithmetic factor Log[C/U] itself.
   Falsified (i.e. a closed form EXISTS) by a low-height relation reproduced at higher precision. *)

<< Orbit`
prec = 40; aN = N[GoldenRatio, prec + 15];
sawtooth[x_] := FractionalPart[x] - 1/2;
psi[s_] := Sum[N[sawtooth[aN n] n^-s, prec + 10], {n, 1, 20000}];
p2 = psi[2]; p3 = psi[3];
Print["Psi(2, phi) = ", N[p2, 25]];
Print["Psi(3, phi) = ", N[p3, 25]];
Print["  (tail beyond n = 20000 is bounded by the Koksma bound, ~ log(n)/n^s, i.e. < 1e-7 at s=2;"];
Print["   so only the leading ~7 digits are trustworthy -- relations are searched at that level)"];
Print[""];

probe[val_, lbl_, basis_, names_] := Module[{v, rel},
  v = Prepend[N[basis, 12], N[val, 12]];
  rel = FindIntegerNullVector[v, 10^6];
  Print["  ", lbl, ": ", If[rel === $Failed || rel === {}, "no relation of height <= 10^6",
    ToString[rel] <> "  over {" <> ToString[Prepend[names, lbl]] <> "}"]]];

Print["P1 integer-relation probes (height cap 10^6, 12 trustworthy digits):"];
probe[p2, "Psi(2,phi)", {1, Zeta[2], Log[GoldenRatio], Sqrt[5]}, {"1", "Zeta[2]", "Log[phi]", "Sqrt[5]"}];
probe[p3, "Psi(3,phi)", {1, Zeta[3], Log[GoldenRatio], Sqrt[5]}, {"1", "Zeta[3]", "Log[phi]", "Sqrt[5]"}];
Print[""];

cc = BeattyBarrierConstant[GoldenRatio, Method -> "Series", WorkingPrecision -> prec];
rho0 = rho /. FindRoot[rho^(aN + 1) - 2 rho + 1 == 0, {rho, 0.7, 0.51, 0.999}, WorkingPrecision -> prec];
arith = Log[cc/(1 - rho0)];
Print["P2 the arithmetic factor itself, Log[C/U] at phi = ", N[arith, 25]];
probe[arith, "Log[C/U]", {1, Log[GoldenRatio], Sqrt[5], Pi^2, Log[2]},
  {"1", "Log[phi]", "Sqrt[5]", "Pi^2", "Log[2]"}];
Print["  control: a genuinely algebraic number of the same size, Log[(3-Sqrt[5])/2]/4 = ",
  N[Log[(3 - Sqrt[5])/2]/4, 12]];
probe[Log[(3 - Sqrt[5])/2]/4, "control", {1, Log[GoldenRatio], Sqrt[5], Pi^2, Log[2]},
  {"1", "Log[phi]", "Sqrt[5]", "Pi^2", "Log[2]"}];
