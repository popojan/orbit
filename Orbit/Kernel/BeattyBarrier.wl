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
  \"Reduce\" -> Automatic        return the canonical Root[m, k] (Automatic or True) or the
                              unreduced product of (1 - y_i) over the exact kernel roots
                              (False). The canonical form is built from
                              BeattyBarrierPolynomial (exact power sums, no root-finding),
                              factored, with the index of C among the real roots located by
                              RootIntervals and verified numerically: degree 210 in 0.5 s,
                              degree 924 in about ten seconds, where RootReduce of the product
                              needs a minute at 210 and does not finish at 252. The unreduced
                              form is a product over complex-conjugate small roots, exactly
                              real but numericizing with a 0.*I tail

Convention: alpha is the slope y/x of the barrier line, as in lattice-paths-beatty-barrier.tex;
the ballot functions use the reciprocal convention, a_alpha(n) = BeattyBallotCount[1/alpha, {n, n}].

Examples:
  BeattyBarrierConstant[2]                        (* -> 0.381966..., = 1/GoldenRatio^2 *)
  BeattyBarrierConstant[GoldenRatio, WorkingPrecision -> 40]
  BeattyBarrierConstant[3/2, \"Barrier\" -> \"Strict\"]   (* -> C^-(3/2) = 0.224555... *)";

BeattyBarrierPolynomial::usage = "BeattyBarrierPolynomial[p/q, x] gives the polynomial
Product_S (x - Product_{i in S} (1 - y_i)) over the q-element subsets S of the roots y_i of the
kernel polynomial (y^(p+q) - 2 y^q + 1)/(y - 1), whose roots are the conjugates of
C(p/q) = BeattyBarrierConstant[p/q]. It is the characteristic polynomial of the q-th compound
(exterior power) of the companion matrix of Product_i (z - (1 - y_i)). For p/q in lowest terms
other than 5/2 it is irreducible, hence the minimal polynomial of C(p/q): the Galois group of the
kernel polynomial is the full symmetric group, which acts primitively on q-subsets. At 5/2 it is
the minimal polynomial (degree 9) times two cubics. Since S_n is not solvable for n >= 5, C(p/q)
has an expression in radicals only for p + q <= 5 and at 5/2. Degree Binomial[p+q-1, q]; computed
in exact integer arithmetic from power sums, with no root-finding.

BeattyBarrierPolynomial[k, x] with a symbolic k gives the closed form for integer slopes,
(-1)^(k+1) ((1 - x)^(k+1) + 2 x - 1)/x, the alternating Pascal row k+1.

BeattyBarrierPolynomial[{p, q}, x, j] with a symbolic p and an integer q gives the j leading
terms x^D - c_1 x^(D-1) + ... + (-1)^j c_j x^(D-j), D = Binomial[p+q-1, q], where
c_i = Binomial[Binomial[p+q, q], i], a polynomial in p of degree q i; valid for p > q j (below that
the last coefficients of the shifted kernel polynomial acquire the correction
-2 Binomial[q, p+q-m]). In other words Product_S (1 - t Pi_S) = (1 - t)^Binomial[p+q, q] modulo
t^Ceiling[p/q].

The elementary symmetric functions of the shifted roots 1 - y_i are
e_m = Binomial[p+q, m] - 2 Binomial[q, p+q-m]; the trace of C(p/q) is e_q = Binomial[p+q, q].
See docs/sessions/2026-09-22-irrational-slopes-local-law/ (scripts 05, 06).

Option \"Form\" -> \"Product\" returns the same polynomial unexpanded, as the product of x - Pi_S over
the q-element subsets S, each Pi_S a product of 1 - Root[...] over roots of the kernel polynomial of
degree p+q-1 (or a number, with WorkingPrecision -> prec). Nothing of size Binomial[p+q-1, q]^2 is
computed and no large integers appear, so this form exists where the expanded one is out of reach
(11/8: 43758 factors in a fraction of a second), and it evaluates stably at numerical x.
\"Form\" -> \"Inactive\" leaves the subsets unenumerated: an Inactive[Product] over
Inactive[Subsets][Inactive[Range][p+q-1], {q}] of size p+q-1, which Activate turns into the
product form.

Examples:
  BeattyBarrierPolynomial[3/2, x]        (* -> x^6 - 10 x^5 + 39 x^4 - 69 x^3 + 39 x^2 - 10 x + 1 *)
  BeattyBarrierPolynomial[k, x]          (* -> (-1)^(1+k) (-1 + 2 x + (1 - x)^(1+k))/x *)
  BeattyBarrierPolynomial[{p, 2}, x, 2]  (* -> x^D - Binomial[p+2, 2] x^(D-1) + p(p+1)(p+2)(p+3)/8 x^(D-2) *)
  BeattyBarrierPolynomial[3/2, x, \"Form\" -> \"Product\"]   (* six factors x - (1 - Root[..])(1 - Root[..]) *)";

BeattyBarrierConjugates::usage = "BeattyBarrierConjugates[p/q] gives the conjugates of
C(p/q) = BeattyBarrierConstant[p/q], with C(p/q) itself first: the products
Product_{i in S} (1 - y_i) over the q-element subsets S of the roots y_i of the kernel polynomial
(y^(p+q) - 2 y^q + 1)/(y - 1). For p/q other than 5/2 these are all Binomial[p+q-1, q] subset
products (the Galois group of the kernel polynomial is the full symmetric group); at 5/2, where the
kernel polynomial factors into two cubics, they are the 9 products taking one root from each
factor (the product form of BeattyBarrierPolynomial has all 15).

The result is exact, each conjugate a product of 1 - Root[...] over roots of a polynomial of degree
p+q-1; N gives any precision. WorkingPrecision -> prec computes numerically from the start, which
is much faster for large degrees.

Examples:
  BeattyBarrierConjugates[2]                             (* -> {1 + (1 - Sqrt[5])/2, 1 + (1 + Sqrt[5])/2}, the first is 1/GoldenRatio^2 *)
  N[BeattyBarrierConjugates[3/2]]                        (* six numbers, the first 0.251848 *)
  Length[BeattyBarrierConjugates[11/8, WorkingPrecision -> 20]]   (* -> 43758 *)";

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

BeattyBarrierPlateau::usage = "BeattyBarrierPlateau[alpha, eps] describes the plateau of the sharp local law
of C at an irrational slope alpha > 0 that contains the one-sided interval between alpha and alpha + eps
(eps < 0: the left interval (alpha + eps, alpha); eps > 0: the right interval (alpha, alpha + eps)).
It returns an Association with
  \"Denominator\"   q, the smallest denominator of a rational in the interval (q_-(|eps|) or q_+(|eps|))
  \"Rational\"      the rational realising it: the semiconvergent s_{n,m} = (p_{n-1} + m p_n)/(q_{n-1} + m q_n)
  \"Level\", \"Index\"  n and m; \"Step\" -> q_n, the denominator step of the family
  \"Plateau\"       {d_{n,m}, d_prev}: the plateau is |eps| in (d_{n,m}, d_prev], d = distance to alpha
  \"FamilySize\"    number of family members still inside the interval, s_{n,m}, ..., s_{n,a_{n+1}}
  \"RiseRational\"  Sum over those members of b(r) = Binomial[p+q, p] 2^-(p+q)/(p+q), an exact rational
  \"Rise\"          C(alpha) RiseRational, the increment |C(alpha + eps) - C(alpha)| to leading order
  \"LogRise\"       its logarithm, available when \"Rise\" underflows (q beyond about 10^7)
  \"ErrorScale\"    mu(alpha)^(q - q_n), the order of the relative error of \"Rise\"
For alpha < 1 the staircase keys are returned and the rise is 0, since C vanishes on (0, 1], or
Missing[\"IntervalCrossesOne\"] when the right interval reaches past 1.
The increment is the sum of the exact jumps at every rational of the interval (C is a pure jump
function); the family members carry all of it up to that relative error, and b(r) is the first term
of the exact jump ratio J/C^- = e^Lambda - 1. Members with p + q > 20000 are summed numerically
through Stirling's formula, and only the first MaxTerms members of a longer family are summed;
either case gives \"Truncated\" -> True and \"RiseRational\" -> None.

\"Rise\" and \"LogRise\" carry only the digits the error scale justifies (at least 3, at most
WorkingPrecision), and C(alpha) is computed to that precision once per slope and cached; near
slope 1 this matters, since the series for C needs about digits/Log[1/mu(alpha)] terms.

Options: WorkingPrecision -> 20, MaxTerms -> 10^5,
  \"Constant\" -> Automatic      a known value of C(alpha), to skip its computation.

Examples:
  BeattyBarrierPlateau[GoldenRatio, -10^-6]            (* Fibonacci plateau, q = 610 *)
  BeattyBarrierPlateau[Sqrt[2], 10^-4][\"Denominator\"]
  BeattyBarrierPlateau[1 + 1/(1 + 1/(30 + 1/GoldenRatio)), -0.02][\"FamilySize\"]   (* [1; 1, 30, 1, 1, ...] *)
  BeattyBarrierPlateau[Pi, -1/10][\"Rational\"]     (* 25/8, a semiconvergent; Rationalize gives convergents *)";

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
BeattyBarrierConstant::rootindex =
  "Could not certify the index of C[`1`] among the real roots of its conjugate polynomial; \
use \"Reduce\" -> False for the unreduced product.";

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

(* Exact value.  "Reduce" -> False keeps the product of (1 - y_i) over the exact Root objects of
   the kernel polynomial.  Otherwise the canonical Root[m, k] is built from the conjugate
   polynomial BeattyBarrierPolynomial (exact power sums, no root-finding), which is the minimal
   polynomial except at 5/2, where it is factored and the factor vanishing at a 60-digit
   approximation of C is taken; locate the index of C among its real roots
   with RootIntervals, and verify N[Root[m, k], 60] against the approximation.  Measured
   (2026-09-22, session scripts 06-08): degree 210 in 0.5 s and 924 in about 9 s in total, where
   RootReduce of the product needs 59 s at 210 and does not finish at 252. *)
kernelRootsExact[alpha_Rational | alpha_Integer, reduce_] :=
  If[reduce === False, kernelRootsProduct[alpha], kernelRootsCanonical[alpha]];

kernelRootsProduct[alpha_] :=
  Module[{q = Denominator[alpha], small},
    small = Select[SolveValues[kernelPolyY[alpha] == 0, \[FormalY]], Abs[#] < 1 &];
    If[Length[small] =!= q,
      Message[BeattyBarrierConstant::smallroots, q, alpha, Length[small]];
      Return[$Failed]];
    Times @@ (1 - small)];

kernelRootsCanonical[alpha_] :=
  Module[{poly, x0, factors, m, iv, k, r},
    x0 = kernelRootsC[alpha, 60];
    If[x0 === $Failed, Return[$Failed]];
    poly = BeattyBarrierPolynomial[alpha, \[FormalX]];
    (* irreducible except at 5/2 (Galois group S_n, paper Cor. [Degree of C(p/q)]): no factoring *)
    factors = If[alpha === 5/2,
      Select[First /@ FactorList[poly], Exponent[#, \[FormalX]] > 0 &], {poly}];
    m = First[MinimalBy[factors, Abs[N[# /. \[FormalX] -> x0, 60]] &]];
    iv = First[RootIntervals[m]];
    k = FirstPosition[iv, {a_, b_} /; a <= x0 <= b, {None}, {1}, Heads -> False][[1]];
    If[k === None, k = First[Ordering[Abs[(Total /@ iv)/2 - x0], 1]]];
    r = Root[Evaluate[m /. \[FormalX] -> #] &, k];
    If[Abs[N[r, 60] - x0] < 10^-45, r,
      Message[BeattyBarrierConstant::rootindex, alpha]; $Failed]];

(* Conjugate polynomial Prod_S (x - Pi_S(1)) by power sums.  With u_i = 1 - y_i the elementary
   symmetric functions are e_m(u) = Binomial[p+q, m] - 2 Binomial[q, p+q-m] (hockey-stick sums on
   N(1 - z)); Newton gives the power sums p_j(u), then E_m = e_q(u_1^m, ..., u_n^m) from
   p_m, p_2m, ..., p_qm, and E_m is the m-th power sum of the subset products, from which Newton
   again gives their elementary symmetric functions c_j.  Everything is exact integer arithmetic,
   O(D^2) big-integer operations for D = Binomial[p+q-1, q].  With nn = Infinity the same code
   runs on a symbolic p (only e_m = Binomial[p+q, m] is used, valid while m < p). *)
kernelShiftedE[p_, q_, m_] := Binomial[p + q, m] - 2 Binomial[q, p + q - m];

newtonPowerSums[e_List, nn_, len_] :=
  Module[{ps = ConstantArray[0, len]},
    Do[ps[[j]] = Sum[(-1)^(m - 1) e[[m]] ps[[j - m]], {m, 1, Min[j - 1, nn]}] +
       If[j <= nn, (-1)^(j - 1) j e[[j]], 0], {j, 1, len}];
    ps];

newtonElementary[ps_List, k_] :=
  Module[{ee = ConstantArray[0, k + 1]},
    ee[[1]] = 1;
    Do[ee[[i + 1]] = Sum[(-1)^(r - 1) ee[[i - r + 1]] ps[[r]], {r, 1, i}]/i, {i, 1, k}];
    Rest[ee]];

(* c_1 .. c_jmax; the coefficient of x^(D - j) is (-1)^j c_j *)
compoundCoefficients[e_List, nn_, q_, jmax_] :=
  Module[{ps, big},
    ps = newtonPowerSums[e, nn, q jmax];
    big = Table[Last[newtonElementary[Table[ps[[r m]], {r, 1, q}], q]], {m, 1, jmax}];
    newtonElementary[big, jmax]];

Options[BeattyBarrierPolynomial] = {"Form" -> "Expanded", WorkingPrecision -> Infinity};
Options[BeattyBarrierConjugates] = {WorkingPrecision -> Infinity};

BeattyBarrierPolynomial::form = "Form `1` should be \"Expanded\", \"Product\" or \"Inactive\".";

BeattyBarrierPolynomial[alpha_Rational | alpha_Integer, x_, OptionsPattern[]] /; alpha > 1 :=
  Switch[OptionValue["Form"],
    "Expanded", beattyBarrierPolynomialExpanded[alpha, x],
    "Product", Times @@ (x - First[kernelSubsetProducts[alpha, OptionValue[WorkingPrecision]]]),
    "Inactive", kernelInactiveProduct[alpha, x, OptionValue[WorkingPrecision]],
    _, Message[BeattyBarrierPolynomial::form, OptionValue["Form"]]; $Failed];

beattyBarrierPolynomialExpanded[alpha_, x_] :=
  Module[{p = Numerator[alpha], q = Denominator[alpha], nn, dd, e, c},
    nn = p + q - 1; dd = Binomial[nn, q];
    e = Table[kernelShiftedE[p, q, m], {m, 1, nn}];
    c = compoundCoefficients[e, nn, q, dd];
    x^dd + Sum[(-1)^j c[[j]] x^(dd - j), {j, 1, dd}]];

(* Roots of the kernel polynomial with the q roots inside the unit disk first, each tagged with the
   index of its irreducible factor (one factor except at 5/2).  wp = Infinity gives Root objects. *)
kernelRootsTagged[alpha_, wp_] :=
  Module[{facs, tagged, num, inside},
    facs = Select[First /@ FactorList[kernelPolyY[alpha]], Exponent[#, \[FormalY]] > 0 &];
    tagged = Flatten[MapIndexed[
       Function[{f, i}, {#, First[i]} & /@ If[wp === Infinity,
          Table[Root[Evaluate[f /. \[FormalY] -> #] &, k], {k, Exponent[f, \[FormalY]]}],
          \[FormalY] /. NSolve[f == 0, \[FormalY], WorkingPrecision -> wp]]], facs], 1];
    num = If[wp === Infinity, N[tagged[[All, 1]], 30], tagged[[All, 1]]];
    inside = TrueQ[Abs[#] < 1] & /@ num;
    Join[Pick[tagged, inside], Pick[tagged, inside, False]]];

(* The same product with the subsets left unenumerated: size p+q-1 instead of Binomial[p+q-1, q];
   Activate gives the "Product" form. *)
kernelInactiveProduct[alpha_, x_, wp_] :=
  With[{u = 1 - kernelRootsTagged[alpha, wp][[All, 1]], q = Denominator[alpha]},
    With[{n = Length[u]},
      Inactive[Product][x - Inactive[Apply][Times, Inactive[Part][u, \[FormalS]]],
        {\[FormalS], Inactive[Subsets][Inactive[Range][n], {q}]}]]];

(* {subset products, subsets, factor tags}; the first subset is S_0, the roots inside the disk *)
kernelSubsetProducts[alpha_, wp_] :=
  Module[{tagged = kernelRootsTagged[alpha, wp], u, subs},
    u = 1 - tagged[[All, 1]];
    subs = Subsets[Range[Length[u]], {Denominator[alpha]}];
    {Times @@ u[[#]] & /@ subs, subs, tagged[[All, 2]]}];

(* The conjugates are the subset products in the orbit of S_0: all of them when the kernel
   polynomial is irreducible, otherwise (5/2) those meeting each factor as often as S_0 does. *)
BeattyBarrierConjugates[alpha_Rational | alpha_Integer, OptionsPattern[]] /; alpha > 1 :=
  Module[{prods, subs, tags, type},
    {prods, subs, tags} = kernelSubsetProducts[alpha, OptionValue[WorkingPrecision]];
    If[Length[Union[tags]] == 1, prods,
      type = Sort[tags[[First[subs]]]];
      Pick[prods, Sort[tags[[#]]] === type & /@ subs]]];

BeattyBarrierPolynomial[k_, x_] /; ! NumericQ[k] :=
  (-1)^(k + 1) ((1 - x)^(k + 1) + 2 x - 1)/x;

(* While q i < p the power sums involved are those of p+q ones, so the subset products behave like
   Binomial[p+q, q] ones: c_i = Binomial[Binomial[p+q, q], i]. *)
BeattyBarrierPolynomial[{p_, q_Integer?Positive}, x_, j_Integer?NonNegative] /; ! NumericQ[p] :=
  Module[{dd = Binomial[p + q - 1, q], bb = Binomial[p + q, q]},
    x^dd + Sum[(-1)^i Factor[FunctionExpand[Binomial[bb, i]]] x^(dd - i), {i, 1, j}]];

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
(* BeattyBarrierPlateau: q_-+ staircase and the rise of a plateau      *)
(* ================================================================== *)

BeattyBarrierPlateau::rat = "The slope `1` is rational; plateaus are defined for irrational slopes.";
BeattyBarrierPlateau::inexact = "Give the slope `1` as an exact number.";

Options[BeattyBarrierPlateau] = {WorkingPrecision -> 20, MaxTerms -> 10^5, "Constant" -> Automatic};

(* C(alpha) is needed only to the digits the error scale justifies; near slope 1 the series
   needs ~ digits/Log[1/mu] terms (30000 for 20 digits at alpha = 1.08), so cache per slope *)
plateauCache = <||>;
plateauConstant[alpha_, d_] := Module[{c = Lookup[plateauCache, Key[alpha], None]},
  If[c === None || Precision[c] < d,
    c = BeattyBarrierConstant[alpha, WorkingPrecision -> d]; plateauCache[alpha] = c];
  N[c, d]];

plateauB[r_] := With[{p = Numerator[r], q = Denominator[r]},
  If[p + q <= 20000, Binomial[p + q, p] 2^-(p + q)/(p + q), None]];
(* log b by Stirling with two correction terms; exact enough once p + q > 20000 *)
plateauLogB[r_, wp_] := With[{p = Numerator[r], q = Denominator[r]},
  Module[{n = p + q, st},
    st[x_] := 1/(12 x) - 1/(360 x^3);
    N[n Log[n] - p Log[p] - q Log[q] - n Log[2] - Log[2 Pi p q/n]/2 - Log[n] + st[n] - st[p] - st[q],
      wp + Ceiling[Log10[n]]]]];

BeattyBarrierPlateau::slope = "The slope `1` must be positive.";
BeattyBarrierPlateau::eps = "The interval length eps must be nonzero.";
BeattyBarrierPlateau[alpha_?NumericQ, eps_?NumericQ, OptionsPattern[]] /; ! TrueQ[alpha > 0] :=
  (Message[BeattyBarrierPlateau::slope, alpha]; $Failed);
BeattyBarrierPlateau[alpha_?NumericQ, eps_?NumericQ, OptionsPattern[]] /; eps == 0 :=
  (Message[BeattyBarrierPlateau::eps]; $Failed);

BeattyBarrierPlateau[alpha_?NumericQ, eps_?NumericQ, OptionsPattern[]] /; TrueQ[alpha > 0] && eps != 0 :=
  Module[{wp = OptionValue[WorkingPrecision], maxT = OptionValue[MaxTerms], side, e, prec, cf, k = 16,
          pp, qq, dist, found = None, prev = Infinity, n, a, lo, hi, mid, fam, bs, exact, total, cA, q, step,
          lbs, logTotal, logRise, logErr, cD},
    If[InexactNumberQ[alpha], Message[BeattyBarrierPlateau::inexact, alpha]; Return[$Failed]];
    If[Element[alpha, Rationals] === True, Message[BeattyBarrierPlateau::rat, alpha]; Return[$Failed]];
    (* Rationalize[x, dx] is not a substitute for the search below: it returns convergents of x
       and misses semiconvergents, e.g. Rationalize[Pi, 1/10] = 22/7 although 16/5 also lies within
       1/10 and has a smaller denominator; the local law needs the smallest denominator, not the closest *)
    side = Sign[eps]; e = Abs[Rationalize[eps, 0]];
    prec = wp + 20 + Ceiling[2 Log10[1/e]];
    Block[{$MaxExtraPrecision = 2 prec + 100},
    dist[r_] := N[side (r - alpha), prec];     (* > 0 exactly when r lies on the requested side *)
    While[found === None,
      cf = ContinuedFraction[alpha, k];
      (* convergents with p_{-1}/q_{-1} = 1/0 at index 1: pp[[j + 2]] = p_j *)
      pp = Join[{1}, Numerator[FromContinuedFraction[Take[cf, #]] & /@ Range[Length[cf]]]];
      qq = Join[{0}, Denominator[FromContinuedFraction[Take[cf, #]] & /@ Range[Length[cf]]]];
      prev = Infinity;
      (* level -1: the integer a_0 (left side only) *)
      If[side < 0,
        If[dist[cf[[1]]] < e, found = {-1, cf[[1]], 0, {cf[[1]]}, dist[cf[[1]]]}, prev = dist[cf[[1]]]]];
      (* same-side levels n: below alpha for odd n, above for even n *)
      Do[If[found === None && Mod[n, 2] == If[side < 0, 1, 0],
          a = cf[[n + 2]];
          With[{s = Function[m, (pp[[n + 1]] + m pp[[n + 2]])/(qq[[n + 1]] + m qq[[n + 2]])]},
            If[dist[s[a]] < e,
              (* smallest m with distance < e, by bisection: distances decrease in m *)
              lo = 1; hi = a;
              While[lo < hi, mid = Quotient[lo + hi, 2]; If[dist[s[mid]] < e, hi = mid, lo = mid + 1]];
              If[lo > 1, prev = dist[s[lo - 1]]];
              found = {n, lo, qq[[n + 2]], s /@ Range[lo, Min[a, lo + maxT - 1]], dist[s[lo]], a - lo + 1},
              prev = dist[s[a]]]]],
        {n, 0, Length[cf] - 2}];
      k *= 2];
    {n, a, step, fam, lo} = Take[found, 5];
    hi = If[Length[found] == 6, found[[6]], 1];
    q = Denominator[First[fam]];
    bs = plateauB /@ fam;
    exact = FreeQ[bs, None] && Length[fam] == hi;
    (* sums in log space: deep plateaus underflow the exponent range *)
    If[exact, total = Total[bs]; logTotal = Log[N[total, wp + 10]],
      lbs = plateauLogB[#, wp + 10] & /@ fam;
      logTotal = Max[lbs] + Log[Total[Exp[Select[lbs - Max[lbs], # > -10^4 &]]]]];
    (* C vanishes on (0, 1]: below slope 1 only the staircase is meaningful *)
    If[TrueQ[alpha < 1],
      Return[<|"Side" -> If[side < 0, "Left", "Right"], "Denominator" -> q, "Rational" -> First[fam],
        "Level" -> n, "Index" -> a, "Step" -> step, "Plateau" -> N[{lo, prev}, wp], "FamilySize" -> hi,
        "RiseRational" -> None,
        "Rise" -> If[side < 0 || TrueQ[alpha + e <= 1], 0, Missing["IntervalCrossesOne"]],
        "LogRise" -> If[side < 0 || TrueQ[alpha + e <= 1], -Infinity, Missing["IntervalCrossesOne"]],
        "ErrorScale" -> 0, "Truncated" -> !exact|>]];
    logErr = N[(q - step) Log[((alpha + 1)^(alpha + 1))/(2^(alpha + 1) alpha^alpha)], 10];
    cD = Clip[Ceiling[-logErr/Log[10]] + 3, {3, wp}];
    cA = If[NumericQ[OptionValue["Constant"]], N[OptionValue["Constant"], cD], plateauConstant[alpha, cD]];
    logRise = N[Log[cA] + logTotal, cD];
    <|"Side" -> If[side < 0, "Left", "Right"], "Denominator" -> q, "Rational" -> First[fam],
      "Level" -> n, "Index" -> a, "Step" -> step,
      "Plateau" -> N[{lo, prev}, wp], "FamilySize" -> hi,
      "RiseRational" -> If[exact, total, None],
      "Rise" -> If[logRise > -10^6, Exp[logRise], Missing["Underflow"]], "LogRise" -> logRise,
      "ErrorScale" -> If[logErr > -10^6, N[Exp[logErr], 6], 0],
      "Truncated" -> !exact|>]
  ];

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
