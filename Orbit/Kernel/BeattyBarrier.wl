(* ::Package:: *)

(* BeattyBarrier: monotone lattice paths under a Beatty staircase.

   Two families of functions live here, with two (reciprocal) slope conventions,
   each matching the paper that introduced it:

   * Ballot counts (BeattyBallotCount, BeattyBallotQ; paper beatty-ballot.tex):
       staircase S(x) = Floor[x/alpha], walk from (1,0), hits at convergent numerators of alpha.
   * Barrier constant (BeattyBarrierConstant, BeattyBarrierJump, BizleyCount,
     BizleyGeneratingFunction; paper lattice-paths-beatty-barrier.tex):
       barrier y <= Floor[alpha x] with slope alpha > 1, walk from (1,0),
       a_alpha(n) = #paths to (n,n) ~ C(alpha) 4^n/Sqrt[Pi n].

   Bridge: a_alpha(n) = BeattyBallotCount[1/alpha, {n, n}].

   C(alpha) is computed from the column representation of the fair-coin walk
   (up-steps per column i.i.d. Geometric(1/2), partial sums S_n negative binomial)
   through the Sparre Andersen formula
       2 C(alpha) = Exp[-Sum_{n>=1} P(S_n > alpha n)/n],
   the strict barrier (left limit C^-) using P(S_n >= alpha n), and the jump at a
   rational slope from Bizley's generating function
       C(p/q)/C^-(p/q) = Phi_{p/q}(2^-(p+q)),  Phi_{p/q}(t) = Sum_k Phi_k t^k,
   Phi_k the number of paths (0,0) -> (kq, kp) weakly below y = (p/q) x. *)

BeginPackage["Orbit`"];

BeattyBarrierConstant::usage = "BeattyBarrierConstant[alpha] gives the asymptotic constant C(alpha) of the
number of monotone lattice paths from (1,0) to (n,n) staying weakly below the barrier
y <= Floor[alpha x], a_alpha(n) ~ C(alpha) 4^n/Sqrt[Pi n], for any real slope alpha > 1.
For alpha <= 1 the result is 0.

C(alpha) is half the survival probability of the fair-coin gap walk and is computed from
the Sparre Andersen series 2 C(alpha) = Exp[-Sum P(S_n > alpha n)/n], S_n a sum of n
independent Geometric(1/2) variables, which converges geometrically with ratio
mu(alpha) = (alpha+1)^(alpha+1)/(2^(alpha+1) alpha^alpha).

Options:
  WorkingPrecision -> 20      digits of the result
  \"Barrier\" -> \"Weak\"         paths may touch the barrier (C, right-continuous value)
  \"Barrier\" -> \"Strict\"       paths stay strictly below (the left limit C^-(alpha);
                              equal to C at irrational slopes)
  Method -> \"Series\"           Sparre Andersen series (default)
  Method -> \"DynamicProgramming\"  independent column dynamic programming: the exact
                              finite-horizon value BeattyBarrierSurvival[alpha, n]/2 with n
                              chosen from WorkingPrecision, then rounded
  Method -> \"KernelRoots\"      rational slopes and the weak barrier only:
                              C(p/q) = Product (1 - y_i) over the q roots of modulus < 1 of
                              (y^(p+q) - 2 y^q + 1)/(y - 1), the small branches of the
                              Banderier-Flajolet kernel. One root-find, no truncation error
  WorkingPrecision -> Infinity  exact algebraic result (\"KernelRoots\" only): C(p/q) is an
                              algebraic integer of degree at most Binomial[p+q-1, q]
  \"Reduce\" -> Automatic        collapse the exact product to a single Root when the degree is
                              at most 120 (Automatic), always (True), or never (False).
                              The unreduced form is a product over complex-conjugate small
                              roots, so it is exactly real but numericizes with a 0.*I tail;
                              RootReduce (or Re) removes it

Convention: alpha is the slope y/x of the barrier line, as in lattice-paths-beatty-barrier.tex;
the ballot functions use the reciprocal convention, a_alpha(n) = BeattyBallotCount[1/alpha, {n, n}].

Examples:
  BeattyBarrierConstant[2]                        (* -> 0.381966..., = 1/GoldenRatio^2 *)
  BeattyBarrierConstant[GoldenRatio, WorkingPrecision -> 40]
  BeattyBarrierConstant[3/2, \"Barrier\" -> \"Strict\"]   (* -> C^-(3/2) = 0.224555... *)";

BeattyBarrierSurvival::usage = "BeattyBarrierSurvival[alpha, n] gives the exact probability sigma_n that
the fair-coin gap walk of slope alpha survives its first n columns, P(S_j <= Floor[alpha j] for
j = 1, ..., n), where S_j counts the up-steps made before the j-th right-step. For exact alpha
the result is an exact dyadic rational: sigma_n = Sum_s c_n(s) 2^-(n+s) with c_n(s) the number
of monotone paths from (1,0) to (n, s) under the barrier (c_n(s) = BeattyBallotCount[1/alpha, {n, s}]).

sigma_n decreases to 2 BeattyBarrierConstant[alpha] as n -> Infinity, with
0 <= sigma_n - 2 C(alpha) <= mu(alpha)^(n+1)/(1 - mu(alpha)) for alpha > 1.

BeattyBarrierSurvival[alpha, All, n] gives {sigma_1, ..., sigma_n}. The first-ruin probabilities
are the differences: sigma_{x-1} - sigma_x = BeattyBallotCount[1/alpha, x] 2^-(x + Floor[alpha x]),
which at x = q for alpha = p/q is the ballot number (p+q-1)!/(p! q!) 2^-(p+q).

Option: \"Barrier\" -> \"Weak\" (default) or \"Strict\" (S_j < alpha j).

Examples:
  BeattyBarrierSurvival[2, 1]            (* -> 7/8 *)
  BeattyBarrierSurvival[3/2, All, 4]     (* -> {3/4, 11/16, 81/128, 625/1024} *)
  BeattyBarrierSurvival[Sqrt[2], 10]     (* exact dyadic rational *)";

BeattyBarrierSeries::usage = "BeattyBarrierSeries[alpha, k] gives the k-term truncation of the Sparre
Andersen series for C(alpha) as an explicit expression,
  1/2 Exp[-Sum_{n=1}^{k} (1 - BetaRegularized[1/2, n, Floor[n alpha] + 1])/n],
in which the slope enters only through the Beatty sequence Floor[n alpha]. For an exact rational
slope the expression is exact; for a symbolic slope it stays symbolic and can be specialized by
substitution. A symbolic k gives an inactive sum over the formal index \[FormalN].

Options:
  \"Barrier\" -> \"Weak\" | \"Strict\"   Floor[n alpha] or Ceiling[n alpha] - 1 as the cap (C or C^-)
  \"Form\" -> \"Constant\"             the approximation of C(alpha) (default)
  \"Form\" -> \"Exponent\"             the partial sum of the exponent, -Log[2 C(alpha)]
  \"ErrorBound\" -> True             returns {approximation, bound} with
                                   0 <= approximation - C(alpha) <= bound  (\"Constant\")
                                   0 <= -Log[2 C(alpha)] - partial sum <= bound  (\"Exponent\")
                                 for alpha > 1, from the tail estimate
                                 Sum_{n>k} mu^n/n <= mu^(k+1)/((k+1)(1 - mu)), mu = mu(alpha).
  \"Floor\" -> False                replaces the integer cap Floor[n alpha] by the real n alpha
                                 (Ceiling[n alpha] - 1 by n alpha - 1 for \"Strict\"): the terms
                                 become P(Gamma(n) > Gamma(n alpha + 1)) (resp. P(Gamma(n) > Gamma(n alpha))),
                                 the Poisson embedding with continuous up-mass, and the series
                                 converges to the smooth envelope U(alpha) = 1 - rho0(alpha)
                                 (resp. L(alpha) = (1 - rho0^alpha)/2), rho0^(alpha+1) = 2 rho0 - 1,
                                 which coincides with C (resp. C^-) exactly at integer slopes.
                                 The same error bound applies.

Examples:
  BeattyBarrierSeries[3/2, 2]                      (* -> Exp[-11/32]/2 *)
  BeattyBarrierSeries[3/2, 400, \"Floor\" -> False] // N   (* -> 0.280260..., = 1 - rho0(3/2) *)
  BeattyBarrierSeries[\[Alpha], 3]
  BeattyBarrierSeries[2, 40, \"ErrorBound\" -> True]";

BeattyBarrierJump::usage = "BeattyBarrierJump[p/q] gives the jump J(p/q) = C(p/q) - C^-(p/q) of the
barrier constant at the rational slope p/q > 1, computed as C^-(p/q) (Phi(2^-(p+q)) - 1) with
Phi = BizleyGeneratingFunction[p/q, 2^-(p+q)]. Returns 0 at irrational slopes and for p/q <= 1.
An inexact real argument is rationalized (with a message).

Option: WorkingPrecision -> 20.

Examples:
  BeattyBarrierJump[2]      (* -> 0.0729490..., = (7 - 3 Sqrt[5])/4 *)
  BeattyBarrierJump[3/2]    (* -> 0.0272922839... *)";

BizleyCount::usage = "BizleyCount[p/q, k] gives the number Phi_k of monotone lattice paths from (0,0)
to (k q, k p) that stay weakly below the line y = (p/q) x, for a positive rational p/q in lowest
terms (Bizley 1954): Sum_k Phi_k t^k = Exp[Sum_j Binomial[j(p+q), j p]/(j(p+q)) t^j].
For an integer slope these are the Fuss-Catalan numbers Binomial[(k+1) j, j]/(k j + 1).

BizleyCount[p/q, All, k] gives {Phi_0, ..., Phi_k}.

Examples:
  BizleyCount[3/2, All, 4]   (* -> {1, 2, 23, 377, 7229} *)
  BizleyCount[2, 3]          (* -> 12 *)";

BizleyGeneratingFunction::usage = "BizleyGeneratingFunction[p/q, t] evaluates Bizley's generating function
Phi(t) = Sum_k BizleyCount[p/q, k] t^k = Exp[Sum_j Binomial[j(p+q), j p]/(j(p+q)) t^j] at a
numeric t inside the radius of convergence 2^-(p+q)/mu(p/q)^q. At t = 2^-(p+q) the value is the
jump ratio C(p/q)/C^-(p/q); for an integer slope k it equals 2 rho_k, twice the ruin
probability of the {+k, -1} walk.

BizleyGeneratingFunction[p/q, t, order] gives the truncated series Sum_{k<=order} Phi_k t^k
for symbolic t.

Option: WorkingPrecision -> 20.

Examples:
  BizleyGeneratingFunction[3/2, 2^-5]      (* -> 1.12153894..., root of x^6+2x^5+16x^3+32x-64 *)
  BizleyGeneratingFunction[2, 1/8]         (* -> Sqrt[5] - 1 = 2/GoldenRatio *)
  BizleyGeneratingFunction[3/2, t, 3]      (* -> 1 + 2 t + 23 t^2 + 377 t^3 *)";

BeattyBallotCount::usage = "BeattyBallotCount[alpha, n] counts monotonic lattice paths
from (1,0) to (n, Floor[n/alpha]) staying weakly below the Beatty staircase
S(x) = Floor[x/alpha].

BeattyBallotCount[alpha, {n, m}] counts paths to explicit target (n, m) under
the same staircase (requires m <= Floor[n/alpha]).

BeattyBallotCount[alpha, All, n] returns {count_1, ..., count_n} in a single DP pass,
where count_k = BeattyBallotCount[alpha, k]. Linear in the cost of the largest call.

BeattyBallotCount[alpha, All, {n, m}] returns the row at fixed height m of the full
lattice path count matrix: {c_1, ..., c_n} where c_x = number of paths from (1,0)
to (x, m) staying under the staircase. Entries with Floor[x/alpha] < m are 0.

Uses dynamic programming. For alpha = Sqrt[d], this generalizes PellBallotCount
(the boundary is the Beatty staircase instead of the Pell hyperbola).

By the Beatty Ballot Theorem, BeattyBallotCount[alpha, p] equals the ballot number
Binomial[p+q-1, q]/p precisely when p/q is a convergent or semi-convergent of alpha.

Examples:
  BeattyBallotCount[Sqrt[7], 8]        (* -> 15 = B(8,3), convergent 8/3 *)
  BeattyBallotCount[Pi, 22]            (* -> 53820 = B(22,7), convergent 22/7 *)
  BeattyBallotCount[Pi, 9]             (* -> 15, not a ballot number *)
  BeattyBallotCount[GoldenRatio, 13]   (* -> 9690 = B(13,8), convergent *)
  BeattyBallotCount[Pi, All, 5]        (* -> {1, 1, 3, 7, 15} *)
  BeattyBallotCount[Pi, All, {22, 7}]  (* -> row at height 7, entry 22 = 53820 *)";

BeattyBallotQ::usage = "BeattyBallotQ[alpha, n] returns True if BeattyBallotCount[alpha, n]
equals a ballot number B(n, q) for q = Floor[n/alpha] or q = Floor[n/alpha] + 1.

True iff n is a convergent or semi-convergent numerator of alpha.

Examples:
  BeattyBallotQ[Pi, 22]     (* -> True, convergent *)
  BeattyBallotQ[Pi, 9]      (* -> False *)
  BeattyBallotQ[Pi, 25]     (* -> True, semi-convergent *)";

Begin["`Private`"];

(* ================================================================== *)
(* Helpers                                                             *)
(* ================================================================== *)

cramerRate[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);

digitsOf[wp_] := If[wp === MachinePrecision, 16, Ceiling[wp]];

(* number of terms so that the geometric tail with ratio r is below 10^-digits *)
termsFor[r_?NumericQ, digits_] := Max[1, Ceiling[(digits + 2) Log[10]/(-Log[N[r, 20]])]];

(* P(S_n <= m) for S_n = sum of n i.i.d. Geometric(1/2) on {0,1,...} *)
negBinCDF[n_, m_, wp_] := If[m < 0, 0, BetaRegularized[N[1/2, wp], n, m + 1]];

(* allowed maximum of S_n in column n: weak barrier Floor[alpha n], strict Ceiling[alpha n] - 1 *)
columnCap[alpha_, n_, strict_] := If[strict, Ceiling[alpha n] - 1, Floor[alpha n]];

barrierStrictQ[opt_, sym_] := Switch[opt,
  "Weak", False,
  "Strict", True,
  _, Message[MessageName[sym, "barrier"], opt]; $Failed];

(* Column dynamic programming on exact path counts.
   c_n(s) = number of valid coin prefixes ending with the n-th right-step at height s
          = number of monotone paths (1,0) -> (n, s) under the barrier,
   c_n(s) = c_n(s-1) + c_{n-1}(s)  (prefix sums of the previous column),
   sigma_n = Sum_s c_n(s) 2^-(n+s).
   Returns sigma_nmax, or the list {sigma_1, ..., sigma_nmax} if all is True. *)
columnDP[alpha_, strict_, nmax_, all_] :=
  Module[{c = {1}, cap, new, acc, sig},
    sig = If[all, ConstantArray[0, nmax], Null];
    Do[
      cap = columnCap[alpha, n, strict];
      new = ConstantArray[0, cap + 1];
      acc = 0;
      Do[
        acc += If[s < Length[c], c[[s + 1]], 0];
        new[[s + 1]] = acc,
        {s, 0, cap}];
      c = new;
      If[all, sig[[n]] = Sum[c[[s + 1]] 2^-(n + s), {s, 0, cap}]],
      {n, 1, nmax}];
    If[all, sig, Sum[c[[s + 1]] 2^-(nmax + s), {s, 0, Length[c] - 1}]]
  ];

(* ================================================================== *)
(* BeattyBarrierSurvival                                               *)
(* ================================================================== *)

BeattyBarrierSurvival::barrier = "Unknown \"Barrier\" value `1`; use \"Weak\" or \"Strict\".";

Options[BeattyBarrierSurvival] = {"Barrier" -> "Weak"};

BeattyBarrierSurvival[alpha_?NumericQ, n_Integer?Positive, OptionsPattern[]] /; TrueQ[alpha > 0] :=
  Module[{strict = barrierStrictQ[OptionValue["Barrier"], BeattyBarrierSurvival]},
    If[strict === $Failed, Return[$Failed]];
    columnDP[alpha, strict, n, False]
  ];

BeattyBarrierSurvival[alpha_?NumericQ, All, n_Integer?Positive, OptionsPattern[]] /; TrueQ[alpha > 0] :=
  Module[{strict = barrierStrictQ[OptionValue["Barrier"], BeattyBarrierSurvival]},
    If[strict === $Failed, Return[$Failed]];
    columnDP[alpha, strict, n, True]
  ];

(* ================================================================== *)
(* BeattyBarrierConstant                                               *)
(* ================================================================== *)

BeattyBarrierConstant::method =
  "Unknown Method `1`; use \"Series\", \"DynamicProgramming\" or \"KernelRoots\".";
BeattyBarrierConstant::barrier = "Unknown \"Barrier\" value `1`; use \"Weak\" or \"Strict\".";
BeattyBarrierConstant::ratonly =
  "Method -> \"KernelRoots\" needs a rational slope; `1` is not rational.";
BeattyBarrierConstant::weakonly =
  "Method -> \"KernelRoots\" implements the weak barrier only; use \"Series\" for C^-.";
BeattyBarrierConstant::smallroots =
  "Expected `1` roots of modulus < 1 for slope `2`, found `3`; raise WorkingPrecision.";
BeattyBarrierConstant::exactmethod =
  "WorkingPrecision -> Infinity needs Method -> \"KernelRoots\"; `1` is approximate by nature.";
BeattyBarrierConstant::unreduced =
  "C[`1`] has degree `2` over the rationals, above the reduction limit `3`; returning the \
unreduced product of Root objects. Apply RootReduce, or set \"Reduce\" -> True, to collapse it.";

Options[BeattyBarrierConstant] =
  {WorkingPrecision -> 20, Method -> "Series", "Barrier" -> "Weak", "Reduce" -> Automatic};

(* Sparre Andersen series: -Log[sigma] = Sum P(S_n > cap_n)/n *)
survivalSeries[alpha_, strict_, wp_] :=
  Module[{digits = digitsOf[wp], nmax},
    nmax = termsFor[cramerRate[alpha], digits];
    Exp[-Sum[N[1 - negBinCDF[n, columnCap[alpha, n, strict], wp], wp]/n, {n, 1, nmax}]]
  ];

(* Exact finite-horizon survival after nmax columns, rounded; nmax chosen so that
   the truncation mu^(nmax+1)/(1-mu) is below the requested precision. *)
survivalDP[alpha_, strict_, wp_] :=
  Module[{digits = digitsOf[wp], mu = N[cramerRate[alpha], 20], nmax},
    nmax = termsFor[mu, digits + Ceiling[Log10[1/(1 - mu)]]];
    N[columnDP[alpha, strict, nmax, False], wp]
  ];

(* Kernel-root product: for a rational slope p/q the conjugates of C are the q-subset products
   of (1 - y_i) over the roots of N(y) = (y^(p+q) - 2 y^q + 1)/(y - 1), and C itself is the
   product over the q roots of modulus < 1 (the small branches of the Banderier-Flajolet
   kernel).  One root-find of degree p+q-1 instead of a series or a DP.
   See docs/sessions/2026-09-21-cs-closed-form-palindromic/. *)
kernelPolyY[alpha_] :=
  With[{p = Numerator[alpha], q = Denominator[alpha]},
    Cancel[(\[FormalY]^(p + q) - 2 \[FormalY]^q + 1)/(\[FormalY] - 1)]];

kernelRootsC[alpha_Rational | alpha_Integer, wp_] :=
  Module[{q = Denominator[alpha], roots, small},
    roots = \[FormalY] /. NSolve[kernelPolyY[alpha] == 0, \[FormalY],
      WorkingPrecision -> wp + 10];
    small = Select[roots, Abs[#] < 1 &];
    If[Length[small] =!= q,
      Message[BeattyBarrierConstant::smallroots, q, alpha, Length[small]];
      Return[$Failed]];
    Re[Times @@ (1 - small)]
  ];

(* Exact value: the same product taken over exact Root objects.  Selecting the small roots is
   cheap at any slope; collapsing the product to a single Root is not, so it is done only when
   the conjugate count Binomial[n, q] -- the degree of the result -- is at most
   $kernelReduceLimit.  Measured RootReduce cost: 1 s at degree 91, 7 s at 120, 119 s at 210,
   > 300 s at 252. *)
$kernelReduceLimit = 120;

kernelRootsExact[alpha_Rational | alpha_Integer, reduce_] :=
  Module[{p = Numerator[alpha], q = Denominator[alpha], small, prod, nConj},
    small = Select[SolveValues[kernelPolyY[alpha] == 0, \[FormalY]], Abs[#] < 1 &];
    If[Length[small] =!= q,
      Message[BeattyBarrierConstant::smallroots, q, alpha, Length[small]];
      Return[$Failed]];
    prod = Times @@ (1 - small);
    nConj = Binomial[p + q - 1, q];
    Which[
      reduce === True, RootReduce[prod],
      reduce === False, prod,
      nConj <= $kernelReduceLimit, RootReduce[prod],
      True, Message[BeattyBarrierConstant::unreduced, alpha, nConj, $kernelReduceLimit]; prod]
  ];

BeattyBarrierConstant[alpha_?NumericQ, OptionsPattern[]] /; TrueQ[alpha <= 1] := 0;

BeattyBarrierConstant[alpha_?NumericQ, OptionsPattern[]] /; TrueQ[alpha > 1] :=
  Module[{wp = OptionValue[WorkingPrecision], method = OptionValue[Method], strict, exact, sigma},
    strict = barrierStrictQ[OptionValue["Barrier"], BeattyBarrierConstant];
    If[strict === $Failed, Return[$Failed]];
    exact = (wp === Infinity);
    If[exact && method =!= "KernelRoots",
      Message[BeattyBarrierConstant::exactmethod, method]; Return[$Failed]];
    sigma = Switch[method,
      "Series", survivalSeries[alpha, strict, wp],
      "DynamicProgramming", survivalDP[alpha, strict, wp],
      "KernelRoots",
        Which[
          ! (Head[alpha] === Rational || IntegerQ[alpha]),
            Message[BeattyBarrierConstant::ratonly, alpha]; Return[$Failed],
          strict,
            Message[BeattyBarrierConstant::weakonly]; Return[$Failed],
          exact, With[{c = kernelRootsExact[alpha, OptionValue["Reduce"]]},
            If[c === $Failed, Return[$Failed], 2 c]],
          True, With[{c = kernelRootsC[alpha, wp]},
            If[c === $Failed, Return[$Failed], 2 c]]],
      _, Message[BeattyBarrierConstant::method, method]; Return[$Failed]];
    If[exact, sigma/2, N[sigma/2, wp]]
  ];

(* ================================================================== *)
(* BeattyBarrierSeries                                                 *)
(* ================================================================== *)

BeattyBarrierSeries::barrier = "Unknown \"Barrier\" value `1`; use \"Weak\" or \"Strict\".";
BeattyBarrierSeries::form = "Unknown \"Form\" value `1`; use \"Constant\" or \"Exponent\".";

Options[BeattyBarrierSeries] = {"Barrier" -> "Weak", "Form" -> "Constant", "ErrorBound" -> False,
  "Floor" -> True};

(* n-th term of -Log[2 C(alpha)] = Sum P(S_n > cap_n)/n, P(S_n <= m) = BetaRegularized[1/2, n, m+1].
   With "Floor" -> False the integer cap Floor[alpha n] (resp. Ceiling[alpha n] - 1) is replaced by
   the real alpha n (resp. alpha n - 1): the terms become P(Gamma(n) > Gamma(alpha n + 1)) (resp.
   P(Gamma(n) > Gamma(alpha n))), the Poisson embedding of the walk with continuous up-mass, and the
   series converges to the smooth envelope U(alpha) = 1 - rho0 (resp. L(alpha) = (1 - rho0^alpha)/2),
   rho0^(alpha+1) = 2 rho0 - 1. *)
seriesTerm[alpha_, n_, strict_, floor_] :=
  (1 - BetaRegularized[1/2, n,
     If[floor, columnCap[alpha, n, strict] + 1, If[strict, alpha n, alpha n + 1]]])/n;

(* tail of the exponent after k terms: Sum_{n>k} mu^n/n <= mu^(k+1)/((k+1)(1-mu)) *)
seriesTail[alpha_, k_] := With[{mu = cramerRate[alpha]}, mu^(k + 1)/((k + 1) (1 - mu))];

BeattyBarrierSeries[alpha_, k_, OptionsPattern[]] :=
  Module[{strict, form = OptionValue["Form"], expo, expr, tail},
    strict = barrierStrictQ[OptionValue["Barrier"], BeattyBarrierSeries];
    If[strict === $Failed, Return[$Failed]];
    If[!MatchQ[form, "Constant" | "Exponent"],
      Message[BeattyBarrierSeries::form, form]; Return[$Failed]];
    expo = With[{floor = TrueQ[OptionValue["Floor"]]},
      If[IntegerQ[k] && k >= 0,
        Sum[seriesTerm[alpha, n, strict, floor], {n, 1, k}],
        Inactive[Sum][seriesTerm[alpha, \[FormalN], strict, floor], {\[FormalN], 1, k}]]];
    expr = If[form === "Constant", Exp[-expo]/2, expo];
    If[TrueQ[OptionValue["ErrorBound"]],
      tail = seriesTail[alpha, k];
      {expr, If[form === "Constant", (Exp[tail] - 1)/2, tail]},
      expr]
  ];

(* ================================================================== *)
(* BizleyCount / BizleyGeneratingFunction                              *)
(* ================================================================== *)

positiveRationalQ[r_] := (IntegerQ[r] || Head[r] === Rational) && r > 0;

(* exponent coefficients F_j = Binomial[j(p+q), jp]/(j(p+q)) *)
bizleyExponent[p_, q_, j_] := Binomial[j (p + q), j p]/(j (p + q));

(* Phi_0..Phi_k from Phi' = F' Phi:  m Phi_m = Sum_{j=1}^m j F_j Phi_{m-j} *)
bizleySequence[r_, k_] :=
  Module[{p = Numerator[r], q = Denominator[r], F, Phi},
    F = Table[bizleyExponent[p, q, j], {j, 1, k}];
    Phi = ConstantArray[0, k + 1];
    Phi[[1]] = 1;
    Do[Phi[[m + 1]] = Sum[j F[[j]] Phi[[m - j + 1]], {j, 1, m}]/m, {m, 1, k}];
    Phi
  ];

BizleyCount[r_?positiveRationalQ, All, k_Integer?NonNegative] := bizleySequence[r, k];
BizleyCount[r_?positiveRationalQ, k_Integer?NonNegative] := Last[bizleySequence[r, k]];

BizleyGeneratingFunction::diverge = "The series for slope `1` diverges at t = `2`; the radius of convergence is `3`.";

Options[BizleyGeneratingFunction] = {WorkingPrecision -> 20};

BizleyGeneratingFunction[r_?positiveRationalQ, t_, order_Integer?NonNegative] :=
  bizleySequence[r, order] . t^Range[0, order];

BizleyGeneratingFunction[r_?positiveRationalQ, t_?NumericQ, OptionsPattern[]] :=
  Module[{wp = OptionValue[WorkingPrecision], p = Numerator[r], q = Denominator[r],
          radius, ratio, nmax},
    radius = 2^-(p + q)/cramerRate[r]^q;
    ratio = N[Abs[t]/radius, 20];
    If[ratio >= 1,
      Message[BizleyGeneratingFunction::diverge, r, t, N[radius, 6]];
      Return[$Failed]];
    nmax = termsFor[ratio, digitsOf[wp]];
    N[Exp[Sum[N[bizleyExponent[p, q, j] t^j, wp], {j, 1, nmax}]], wp]
  ];

(* ================================================================== *)
(* BeattyBarrierJump                                                   *)
(* ================================================================== *)

BeattyBarrierJump::inexact = "Inexact slope `1` interpreted as the rational `2`.";

Options[BeattyBarrierJump] = {WorkingPrecision -> 20};

BeattyBarrierJump[r_Real, opts : OptionsPattern[]] :=
  With[{rat = Rationalize[r, 0]},
    Message[BeattyBarrierJump::inexact, r, rat];
    BeattyBarrierJump[rat, opts]
  ];

BeattyBarrierJump[r_?positiveRationalQ, OptionsPattern[]] /; r > 1 :=
  Module[{wp = OptionValue[WorkingPrecision], p = Numerator[r], q = Denominator[r], cMinus, phi},
    cMinus = BeattyBarrierConstant[r, WorkingPrecision -> wp, "Barrier" -> "Strict"];
    phi = BizleyGeneratingFunction[r, 2^-(p + q), WorkingPrecision -> wp];
    N[cMinus (phi - 1), wp]
  ];

(* rational slopes <= 1 and irrational slopes carry no jump *)
BeattyBarrierJump[r_?NumericQ, OptionsPattern[]] := 0;

(* ================================================================== *)
(* BeattyBallotCount: lattice paths under Beatty staircase (DP)        *)
(* ================================================================== *)

(* Two-argument form: explicit target (n, m) *)
BeattyBallotCount[alpha_, {n_Integer, m_Integer}] /; n >= 1 && m >= 0 :=
  Module[{S, dp},
    If[m == 0, Return[1]];
    S = Table[Min[Floor[x/alpha], m], {x, 1, n}];
    If[m > S[[n]], Return[0]]; (* target above staircase *)
    dp = Table[0, {n}, {m + 1}];
    Do[
      Do[
        If[y <= S[[x]],
          dp[[x, y + 1]] =
            If[x == 1 && y == 0, 1, 0] +
            If[x > 1 && y <= S[[x - 1]], dp[[x - 1, y + 1]], 0] +
            If[y > 0, dp[[x, y]], 0]
        ],
        {y, 0, Min[m, S[[x]]]}],
      {x, 1, n}];
    dp[[n, m + 1]]
  ]

(* One-argument form: target = (n, S(n)) where S(n) = Floor[n/alpha] *)
BeattyBallotCount[alpha_, n_Integer] /; n >= 1 :=
  BeattyBallotCount[alpha, {n, Floor[n/alpha]}]

(* Sequence form: all counts 1..n in a single DP pass *)
BeattyBallotCount[alpha_, All, n_Integer] /; n >= 1 :=
  Module[{S, mMax, dp, results},
    S = Table[Floor[x/alpha], {x, 1, n}];
    mMax = S[[n]];
    If[mMax == 0, Return[Table[1, {n}]]];
    dp = Table[0, {n}, {mMax + 1}];
    results = Table[0, {n}];
    Do[
      Do[
        If[y <= S[[x]],
          dp[[x, y + 1]] =
            If[x == 1 && y == 0, 1, 0] +
            If[x > 1 && y <= S[[x - 1]], dp[[x - 1, y + 1]], 0] +
            If[y > 0, dp[[x, y]], 0]
        ],
        {y, 0, Min[mMax, S[[x]]]}];
      results[[x]] = dp[[x, S[[x]] + 1]],
      {x, 1, n}];
    results
  ]

(* Fixed-height row form: row at height m for all columns 1..n *)
BeattyBallotCount[alpha_, All, {n_Integer, m_Integer}] /; n >= 1 && m >= 0 :=
  Module[{S, dp, results},
    If[m == 0, Return[Table[1, {n}]]];
    S = Table[Min[Floor[x/alpha], m], {x, 1, n}];
    dp = Table[0, {n}, {m + 1}];
    results = Table[0, {n}];
    Do[
      Do[
        If[y <= S[[x]],
          dp[[x, y + 1]] =
            If[x == 1 && y == 0, 1, 0] +
            If[x > 1 && y <= S[[x - 1]], dp[[x - 1, y + 1]], 0] +
            If[y > 0, dp[[x, y]], 0]
        ],
        {y, 0, S[[x]]}];
      results[[x]] = dp[[x, m + 1]],
      {x, 1, n}];
    results
  ]

(* ================================================================== *)
(* BeattyBallotQ: test if path count = ballot number                   *)
(* ================================================================== *)

BeattyBallotQ[alpha_, n_Integer] /; n >= 2 :=
  Module[{s, count, b1, b2},
    s = Floor[n/alpha];
    count = BeattyBallotCount[alpha, n];
    b1 = If[s >= 1 && GCD[n, s] == 1, Binomial[n + s - 1, s] / n, None];
    b2 = If[GCD[n, s + 1] == 1, Binomial[n + s, s + 1] / n, None];
    count === b1 || count === b2
  ]

End[];

EndPackage[];
