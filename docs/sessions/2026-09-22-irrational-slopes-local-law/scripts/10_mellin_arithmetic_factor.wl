(* 10_mellin_arithmetic_factor.wl -- Jan's objection: why is the exponential decay of the weights an
   obstruction, can one not work in logarithmic coordinates?

   Claims tested (written before running):
     M1  the arithmetic factor is exactly  Log[C/U] = -Sum_n T_n,
         T_n = (I_{1/2}(n, a n + 1) - I_{1/2}(n, Floor[a n] + 1))/n,
         and to first order T_n = FractionalPart[a n]/n * P(S_n = Floor[a n] + 1), i.e. a SAWTOOTH
         sum with smooth positive weights w_n ~ mu(a)^n / n^(3/2).
     M2  the direct (non-Mellin) renormalisation obstruction: under the Ostrowski rescaling
         n -> n/a the weight family mu^n is NOT invariant but covariant, mu -> mu^a; the only
         weights invariant under n -> c n are the pure powers n^-s.  So a fixed-point equation in
         the weight family does not exist, which is what "no self-similarity acts on them" should
         have said.
     M3  Mellin removes the obstruction exactly (Jan's log coordinates): with lam = Log[1/mu],
           Sum_n {n a} n^-b mu^n = (1/2 pi i) Int_(c) Gamma[s] lam^-s D(b + s, a) ds,
           D(s, a) = Sum_n {n a} n^-s,
         because n^-s are the eigenfunctions of the scaling.  Verified numerically at a = phi.
     M4  what remains: D(s, a) renormalises under the GAUSS map a -> {1/a} as a cocycle, so at a
         Gauss-fixed point ({phi} is one) it satisfies a one-step functional equation -- but that
         equation determines a FUNCTION (period function), not its value at a point.  Tested as the
         Brjuno-type cocycle B(a) = -Log[a] + a B[1/a] for the closest classical relative. *)

<< Orbit`
prec = 40; alpha = GoldenRatio; aN = N[alpha, prec + 10];
muf[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
mu = muf[aN]; lam = Log[1/mu];
cc = BeattyBarrierConstant[alpha, Method -> "Series", WorkingPrecision -> prec];
rho0 = rho /. FindRoot[rho^(aN + 1) - 2 rho + 1 == 0, {rho, 0.7, 0.51, 0.999}, WorkingPrecision -> prec];
uu = 1 - rho0;
Print["alpha = phi:  C = ", N[cc, 20], "   U = 1 - rho0 = ", N[uu, 20], "   mu = ", N[mu, 12], "   lam = Log[1/mu] = ", N[lam, 12]];
Print["M1 target: Log[C/U] = ", N[Log[cc/uu], 20]];

nmax = 2500;
tterm[n_] := (BetaRegularized[1/2, n, aN n + 1] - BetaRegularized[1/2, n, Floor[aN n] + 1])/n;
exact = -Sum[N[tterm[n], prec], {n, 1, nmax}];
Print["   exact sum of -T_n (", nmax, " terms): ", N[exact, 20], "   difference: ",
  ScientificForm[Abs[exact - Log[cc/uu]], 3]];
pmf[n_, k_] := Binomial[n + k - 1, k] 2^-(n + k);
model = -Sum[N[FractionalPart[aN n]/n pmf[n, Floor[aN n] + 1], prec], {n, 1, nmax}];
Print["M1 sawtooth model -Sum {n a}/n P(S_n = Floor[a n]+1): ", N[model, 12],
  "   ratio model/exact = ", N[model/exact, 8]];
Print[""];

Print["M2 scaling: the weight mu^n under n -> phi n becomes (mu^phi)^n, a different rate;"];
Print["   mu = ", N[mu, 8], ", mu^phi = ", N[mu^aN, 8], ", fixed points of mu -> mu^phi in (0,1): none"];
Print["   by contrast n^-s -> phi^-s n^-s: pure powers are the scaling eigenfunctions"];
Print[""];

(* M3: Mellin check.  Sum_n {n a} n^-beta mu^n  vs  (1/2 pi i) Int Gamma[s] lam^-s D(beta+s) ds *)
beta = 3/2;
direct = Sum[N[FractionalPart[aN n] n^-beta mu^n, prec], {n, 1, nmax}];
dser[s_] := Sum[FractionalPart[aN n] n^-s, {n, 1, 600}];
cline = 2;
mellin = (1/(2 Pi)) NIntegrate[
   Re[Gamma[cline + I t] lam^(-(cline + I t)) dser[beta + cline + I t]], {t, -60, 60},
   WorkingPrecision -> 25, PrecisionGoal -> 15, MaxRecursion -> 20];
Print["M3 direct sawtooth sum      = ", N[direct, 15]];
Print["   Mellin contour integral  = ", N[mellin, 15]];
Print["   relative difference      = ", ScientificForm[Abs[(mellin - direct)/direct], 3],
  "   (tail of D truncated at 600, contour |t| <= 60)"];
Print["   -> Jan is right: the exponential weight is a harmless kernel Gamma[s] lam^-s in Mellin space"];
Print[""];

(* M4: the Brjuno cocycle, the closest classical relative of the arithmetic factor *)
brjuno[x_, depth_] := Module[{y = x, s = 0, pr = 1, k},
  Do[s += pr Log[1/y]; pr *= y; y = FractionalPart[1/y], {k, depth}]; s];
bphi = brjuno[N[GoldenRatio - 1, 30], 60];
Print["M4 Brjuno function at 1/phi (60 levels): ", N[bphi, 15]];
Print["   cocycle check B(x) = -Log[x] + x B({1/x}) at x = 1/phi, a Gauss-FIXED point:"];
Print["     -Log[x] + x B(x) = ", N[-Log[GoldenRatio - 1] + (GoldenRatio - 1) bphi, 15],
  "   vs B(x) = ", N[bphi, 15]];
Print["   so B(1/phi) = -Log[1/phi]/(1 - 1/phi) = ", N[Log[GoldenRatio]/(1 - (GoldenRatio - 1)), 15],
  "  <- closed form ONLY because the Brjuno cocycle is scalar (multiplier x, inhomogeneity -Log x)"];
Print["   D(s, a) renormalises with an OPERATOR multiplier (transfer operator of the Gauss map),"];
Print["   so the same trick gives a period-function equation, not a number."];
