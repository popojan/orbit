(* 11_floorfree_envelope.wl  (session 2026-09-09-spitzer-column-formula)

   Jan's question: is the floor in the Sparre Andersen series necessary for both barriers?
   Test: drop it, i.e. evaluate BetaRegularized[1/2, n, alpha n + 1] (weak) and
   BetaRegularized[1/2, n, alpha n] (strict) with the REAL second argument, and compare the
   resulting "floor-free" series with the paper's smooth envelopes
     U(alpha) = 1 - rho0(alpha),  L(alpha) = (1 - rho0^alpha)/2,  rho0^(alpha+1) = 2 rho0 - 1.
   Pre-registered expectation: some smooth interpolant through the integer values, not
   necessarily U or L.  Result: EQUALITY to the working precision at all slopes tested.
   Reading: 1 - I_{1/2}(n, alpha n) = P(Gamma(n) > Gamma(alpha n)) is P(W_n > 0) for the
   continuous walk W_n = Sum (E_i - A_i), E ~ Exp(1), A ~ Gamma(alpha) (Poisson embedding of
   the coin walk with continuous up-mass); Sparre Andersen gives P(sup W <= 0) = thetaStar =
   1 - rho0^alpha (exponential upward jumps, so P(sup W > x) = (1 - thetaStar) Exp[-thetaStar x];
   Lundberg root (1 - theta)(1 + theta)^alpha = 1, and rho0 = 1/(1 + thetaStar)); the weak
   variant is Spitzer's formula E[Exp[-sup W]] = Exp[-Sum E[(1 - Exp[-W_n])^+]/n] = P(sup W <= E_0)
   = 2 thetaStar/(1 + thetaStar) = 2 (1 - rho0).
*)
PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]]; Needs["Orbit`"];
wp = 30;
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
nmaxFor[a_] := Ceiling[34 Log[10]/(-Log[N[mu[a], 20]])];
(* floor-free variants: cap alpha n (weak-like) and alpha n - 1 (strict-like), BetaRegularized in a real 2nd argument *)
cFree[a_, shift_] := Exp[-Sum[N[1 - BetaRegularized[1/2, n, a n + shift], wp]/n, {n, 1, nmaxFor[a]}]]/2;
rho0[a_] := r /. FindRoot[r^(a + 1) == 2 r - 1, {r, 0.7}, WorkingPrecision -> wp, AccuracyGoal -> 25];
Do[
  Module[{r0 = rho0[a]},
    Print[a, ":  C = ", N[BeattyBarrierConstant[a, WorkingPrecision -> wp], 12],
      "  C^- = ", N[BeattyBarrierConstant[a, "Barrier" -> "Strict", WorkingPrecision -> wp], 12]];
    Print["    floor-free weak (cap a n)     = ", N[cFree[a, 1], 12], "   U = 1 - rho0 = ", N[1 - r0, 12]];
    Print["    floor-free strict (cap a n-1) = ", N[cFree[a, 0], 12], "   L = (1 - rho0^a)/2 = ", N[(1 - r0^a)/2, 12]]],
  {a, {3/2, 5/2, 8/5, GoldenRatio, 2}}];
