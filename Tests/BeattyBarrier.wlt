BeginTestSection["BeattyBarrier"]

(* ============================================================ *)
(* BeattyBarrierConstant: C(alpha) via the Sparre Andersen series *)
(*   barrier y <= Floor[alpha x], walk from (1,0), slope alpha > 1 *)
(* ============================================================ *)

(* integer slopes: C(k) = 1 - 1/tau_k, multinacci *)
VerificationTest[
  Abs[BeattyBarrierConstant[2] - 1/GoldenRatio^2] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-slope2-golden"
]

VerificationTest[
  Abs[BeattyBarrierConstant[3] - Root[#^3 - 4 #^2 + 6 # - 2 &, 1]] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-slope3-cubic-root"
]

(* rational slope 3/2: degree-6 algebraic value from the boundary system *)
VerificationTest[
  Abs[BeattyBarrierConstant[3/2] -
      Root[#^6 - 10 #^5 + 39 #^4 - 69 #^3 + 39 #^2 - 10 # + 1 &, 1]] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-slope32-degree6-root"
]

(* irrational slope: 45 digits of C(phi) from exact dynamic programming (paper, Remark lll) *)
VerificationTest[
  Abs[BeattyBarrierConstant[GoldenRatio, WorkingPrecision -> 50] -
      0.268433656297249835629080126665117111276220900`50] < 10^-44,
  True,
  TestID -> "BeattyBarrierConstant-phi-45digits"
]

VerificationTest[
  Abs[BeattyBarrierConstant[Sqrt[2], WorkingPrecision -> 50] -
      0.210868174592091049628512311018633334058850271`50] < 10^-44,
  True,
  TestID -> "BeattyBarrierConstant-sqrt2-45digits"
]

(* strict barrier = left limit C^-(alpha) *)
VerificationTest[
  Abs[BeattyBarrierConstant[3/2, "Barrier" -> "Strict", WorkingPrecision -> 25] -
      0.22455588184189684427544960872824`25] < 10^-18,
  True,
  TestID -> "BeattyBarrierConstant-strict-slope32"
]

(* integer slopes: C^-(k) = (tau_k - 1)/2 *)
VerificationTest[
  Abs[BeattyBarrierConstant[2, "Barrier" -> "Strict"] - (GoldenRatio - 1)/2] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-strict-slope2"
]

(* at irrational slopes the strict and weak barriers coincide term by term *)
VerificationTest[
  BeattyBarrierConstant[Sqrt[2], "Barrier" -> "Strict"] ==
    BeattyBarrierConstant[Sqrt[2]],
  True,
  TestID -> "BeattyBarrierConstant-strict-equals-weak-irrational"
]

(* independent column dynamic programming agrees with the series *)
VerificationTest[
  Abs[BeattyBarrierConstant[3/2, Method -> "DynamicProgramming", WorkingPrecision -> 12] -
      BeattyBarrierConstant[3/2, WorkingPrecision -> 12]] < 10^-9,
  True,
  TestID -> "BeattyBarrierConstant-DP-agrees-series"
]

VerificationTest[
  Abs[BeattyBarrierConstant[2, Method -> "DynamicProgramming", "Barrier" -> "Strict",
        WorkingPrecision -> 12] - (GoldenRatio - 1)/2] < 10^-8,
  True,
  TestID -> "BeattyBarrierConstant-DP-strict-slope2"
]

(* boundary behaviour: no survival at or below the diagonal, 1/2 at infinity *)
VerificationTest[
  {BeattyBarrierConstant[1], BeattyBarrierConstant[1/2]},
  {0, 0},
  TestID -> "BeattyBarrierConstant-slope-le-1-is-zero"
]

VerificationTest[
  Abs[BeattyBarrierConstant[40] - 1/2] < 10^-10,
  True,
  TestID -> "BeattyBarrierConstant-large-slope-half"
]

(* monotone in the slope *)
VerificationTest[
  Less @@ BeattyBarrierConstant /@ {5/4, 3/2, 5/3, 2, 5/2, 3},
  True,
  TestID -> "BeattyBarrierConstant-monotone"
]

(* bridge to the diagonal path count: a_alpha(n) = BeattyBallotCount[1/alpha, {n, n}] ~ C 4^n/Sqrt[Pi n] *)
VerificationTest[
  Abs[BeattyBallotCount[1/2, {200, 200}] Sqrt[Pi 200]/4^200 - BeattyBarrierConstant[2]] < 2 10^-3,
  True,
  TestID -> "BeattyBarrierConstant-diagonal-count-bridge"
]

(* unknown method *)
VerificationTest[
  BeattyBarrierConstant[2, Method -> "Nonsense"],
  $Failed,
  {BeattyBarrierConstant::method},
  TestID -> "BeattyBarrierConstant-bad-method"
]

(* ============================================================ *)
(* BeattyBarrierSurvival: exact finite-horizon survival sigma_n  *)
(* ============================================================ *)

(* survive column 1 iff G_1 <= Floor[alpha]: sigma_1 = 1 - 2^-(Floor[alpha]+1) *)
VerificationTest[
  {BeattyBarrierSurvival[2, 1], BeattyBarrierSurvival[3/2, 1], BeattyBarrierSurvival[Pi, 1]},
  {7/8, 3/4, 15/16},
  TestID -> "BeattyBarrierSurvival-first-column"
]

(* strict barrier in column 1: G_1 <= Ceiling[alpha] - 1 *)
VerificationTest[
  {BeattyBarrierSurvival[2, 1, "Barrier" -> "Strict"], BeattyBarrierSurvival[3/2, 1, "Barrier" -> "Strict"]},
  {3/4, 3/4},
  TestID -> "BeattyBarrierSurvival-first-column-strict"
]

(* exact dyadic rationals, also for exact irrational slopes *)
VerificationTest[
  {Head[BeattyBarrierSurvival[3/2, 20]], Head[BeattyBarrierSurvival[Sqrt[2], 10]],
   IntegerQ[Log2[Denominator[BeattyBarrierSurvival[Sqrt[2], 10]]]]},
  {Rational, Rational, True},
  TestID -> "BeattyBarrierSurvival-exact-dyadic"
]

(* the list form is the sequence of scalar values, and it is non-increasing *)
VerificationTest[
  With[{s = BeattyBarrierSurvival[5/3, All, 9]},
    {s === Table[BeattyBarrierSurvival[5/3, n], {n, 1, 9}],
     And @@ GreaterEqual @@@ Partition[s, 2, 1]}],
  {True, True},
  TestID -> "BeattyBarrierSurvival-All-consistent-monotone"
]

(* first-ruin probabilities are lattice path counts (paper, Lemma "First ruin in a column"):
   sigma_{x-1} - sigma_x = BeattyBallotCount[1/alpha, x] 2^-(x + Floor[alpha x]) *)
VerificationTest[
  With[{s = Prepend[BeattyBarrierSurvival[3/2, All, 12], 1]},
    -Differences[s] === Table[BeattyBallotCount[2/3, x] 2^-(x + Floor[3 x/2]), {x, 1, 12}]],
  True,
  TestID -> "BeattyBarrierSurvival-first-ruin-is-path-count"
]

(* at the end of the first period the first-ruin probability is the ballot number
   (p+q-1)!/(p! q!) 2^-(p+q): slope 5/3, x = q = 3 *)
VerificationTest[
  BeattyBarrierSurvival[5/3, 2] - BeattyBarrierSurvival[5/3, 3],
  7!/(5! 3!) 2^-8,
  TestID -> "BeattyBarrierSurvival-first-period-ballot-number"
]

(* sigma_n decreases to 2 C(alpha), error at most mu^(n+1)/(1-mu) *)
VerificationTest[
  With[{mu = 27/32},
    0 <= BeattyBarrierSurvival[2, 60]/2 - BeattyBarrierConstant[2] <= mu^61/(1 - mu)/2 + 10^-15],
  True,
  TestID -> "BeattyBarrierSurvival-converges-to-constant"
]

(* ============================================================ *)
(* BeattyBarrierSeries: symbolic k-term truncation of the series *)
(* ============================================================ *)

(* exact rational slope: terms are exact; slope 3/2, two terms:
   P(S_1 > 1) = 1/4, P(S_2 > 3) = 3/16, exponent 1/4 + 3/32 = 11/32 *)
VerificationTest[
  BeattyBarrierSeries[3/2, 2],
  Exp[-11/32]/2,
  TestID -> "BeattyBarrierSeries-slope32-two-terms"
]

VerificationTest[
  BeattyBarrierSeries[3/2, 2, "Form" -> "Exponent"],
  11/32,
  TestID -> "BeattyBarrierSeries-exponent-form"
]

(* weak vs strict barrier in the first column at slope 2: caps 2 and 1 *)
VerificationTest[
  {BeattyBarrierSeries[2, 1], BeattyBarrierSeries[2, 1, "Barrier" -> "Strict"]},
  {Exp[-1/8]/2, Exp[-1/4]/2},
  TestID -> "BeattyBarrierSeries-weak-vs-strict"
]

(* zero terms: the unconstrained value 1/2 *)
VerificationTest[
  BeattyBarrierSeries[GoldenRatio, 0],
  1/2,
  TestID -> "BeattyBarrierSeries-zero-terms"
]

(* symbolic slope: the expression depends on the slope through Floor, and specializes correctly *)
VerificationTest[
  With[{e = BeattyBarrierSeries[\[Alpha], 3]},
    {FreeQ[e, \[Alpha]], FreeQ[e, Floor], (e /. \[Alpha] -> 3/2) == BeattyBarrierSeries[3/2, 3]}],
  {False, False, True},
  TestID -> "BeattyBarrierSeries-symbolic-slope"
]

(* symbolic number of terms: an inactive sum that activates to the explicit truncation *)
VerificationTest[
  With[{e = BeattyBarrierSeries[\[Alpha], k]},
    {!FreeQ[e, Inactive[Sum]],
     Activate[e /. {\[Alpha] -> 2, k -> 5}] == BeattyBarrierSeries[2, 5]}],
  {True, True},
  TestID -> "BeattyBarrierSeries-symbolic-order"
]

(* error bound: 0 <= truncation - C(alpha) <= bound, numerically and after symbolic substitution *)
VerificationTest[
  With[{ab = BeattyBarrierSeries[2, 40, "ErrorBound" -> True]},
    {Length[ab], 0 <= N[ab[[1]], 20] - BeattyBarrierConstant[2] <= N[ab[[2]], 20]}],
  {2, True},
  TestID -> "BeattyBarrierSeries-error-bound-numeric"
]

VerificationTest[
  With[{ab = BeattyBarrierSeries[\[Alpha], 30, "ErrorBound" -> True] /. \[Alpha] -> 5/2},
    0 <= N[ab[[1]], 20] - BeattyBarrierConstant[5/2] <= N[ab[[2]], 20]],
  True,
  TestID -> "BeattyBarrierSeries-error-bound-symbolic"
]

(* the truncations converge to the constant *)
VerificationTest[
  Abs[N[BeattyBarrierSeries[3, 120], 20] - BeattyBarrierConstant[3]] < 10^-12,
  True,
  TestID -> "BeattyBarrierSeries-converges"
]

(* without the floor the series converges to the smooth envelope: weak -> U = 1 - rho0,
   strict -> L = (1 - rho0^alpha)/2, rho0 the larger sub-unit root of rho^(alpha+1) = 2 rho - 1;
   for 3/2: rho0^5 = (2 rho0 - 1)^2, rho0 = Root[#^4 + #^3 + #^2 - 3 # + 1 &, 2] = 0.71974... *)
VerificationTest[
  With[{rho0 = Root[#^4 + #^3 + #^2 - 3 # + 1 &, 2]},
    {Abs[N[BeattyBarrierSeries[3/2, 400, "Floor" -> False], 20] - (1 - rho0)] < 10^-9,
     Abs[N[BeattyBarrierSeries[3/2, 400, "Floor" -> False, "Barrier" -> "Strict"], 20]
         - (1 - rho0^(3/2))/2] < 10^-9}],
  {True, True},
  TestID -> "BeattyBarrierSeries-floor-free-smooth-envelope"
]

(* at integer slopes the floor is invisible: floor-free and exact truncations coincide *)
VerificationTest[
  BeattyBarrierSeries[2, 6, "Floor" -> False] == BeattyBarrierSeries[2, 6],
  True,
  TestID -> "BeattyBarrierSeries-floor-free-integer-slope"
]

(* ============================================================ *)
(* BeattyBarrierJump: J(p/q) = C(p/q) - C^-(p/q)                *)
(* ============================================================ *)

VerificationTest[
  Abs[BeattyBarrierJump[2] - (7 - 3 Sqrt[5])/4] < 10^-15,
  True,
  TestID -> "BeattyBarrierJump-slope2-closed-form"
]

VerificationTest[
  Abs[BeattyBarrierJump[3/2, WorkingPrecision -> 25] -
      0.0272922839943896186391087557399579`25] < 10^-18,
  True,
  TestID -> "BeattyBarrierJump-slope32-paper-value"
]

(* jump = difference of weak and strict constants *)
VerificationTest[
  Abs[BeattyBarrierJump[5/3] -
      (BeattyBarrierConstant[5/3] - BeattyBarrierConstant[5/3, "Barrier" -> "Strict"])] < 10^-15,
  True,
  TestID -> "BeattyBarrierJump-equals-difference"
]

(* integer slopes: J(k) = (tau_k - 1)/(2 tau_k^(k+1)) *)
VerificationTest[
  With[{tau = Max[Cases[x /. NSolve[x^3 == x^2 + x + 1, x, WorkingPrecision -> 30], _Real]]},
    Abs[BeattyBarrierJump[3] - (tau - 1)/(2 tau^4)] < 10^-15],
  True,
  TestID -> "BeattyBarrierJump-slope3-multinacci"
]

(* no jump at irrational slopes *)
VerificationTest[
  BeattyBarrierJump[Sqrt[2]],
  0,
  TestID -> "BeattyBarrierJump-irrational-zero"
]

(* inexact rational input is rationalized with a message *)
VerificationTest[
  Abs[BeattyBarrierJump[1.5] - BeattyBarrierJump[3/2]] < 10^-12,
  True,
  {BeattyBarrierJump::inexact},
  TestID -> "BeattyBarrierJump-inexact-input"
]

(* ============================================================ *)
(* BizleyCount / BizleyGeneratingFunction                        *)
(*   Phi_k = #paths (0,0)->(kq,kp) weakly below y = (p/q) x      *)
(* ============================================================ *)

(* Bizley's own example m = 3, n = 2 *)
VerificationTest[
  BizleyCount[3/2, All, 5],
  {1, 2, 23, 377, 7229, 151491},
  TestID -> "BizleyCount-slope32-sequence"
]

(* integer slope k: Fuss-Catalan numbers *)
VerificationTest[
  BizleyCount[2, All, 6],
  Table[Binomial[3 k, k]/(2 k + 1), {k, 0, 6}],
  TestID -> "BizleyCount-slope2-fuss-catalan"
]

VerificationTest[
  BizleyCount[5/3, 2],
  525,
  TestID -> "BizleyCount-slope53-k2"
]

(* agrees with the lattice-path DP (paths from (0,0) start with a forced right-step) *)
VerificationTest[
  {BizleyCount[3/2, 3], BizleyCount[5/3, 2]},
  {BeattyBallotCount[2/3, {6, 9}], BeattyBallotCount[3/5, {6, 10}]},
  TestID -> "BizleyCount-agrees-BeattyBallotCount"
]

(* truncated generating function, symbolic t *)
VerificationTest[
  BizleyGeneratingFunction[3/2, t, 3],
  1 + 2 t + 23 t^2 + 377 t^3,
  TestID -> "BizleyGeneratingFunction-truncated-symbolic"
]

(* value at 2^-(p+q) is the jump ratio sigma/sigma~, algebraic of degree 6 for 3/2 *)
VerificationTest[
  Abs[BizleyGeneratingFunction[3/2, 2^-5] -
      Root[#^6 + 2 #^5 + 16 #^3 + 32 # - 64 &, 2]] < 10^-15,
  True,
  TestID -> "BizleyGeneratingFunction-slope32-degree6"
]

(* integer slopes: Phi_k(2^-(k+1)) = 2 rho_k, twice the ruin probability *)
VerificationTest[
  And @@ Table[
    With[{tau = Max[Cases[x /. NSolve[x^k == Sum[x^j, {j, 0, k - 1}], x, WorkingPrecision -> 30], _Real]]},
      Abs[BizleyGeneratingFunction[k, 2^-(k + 1)] - 2/tau] < 10^-15],
    {k, 2, 5}],
  True,
  TestID -> "BizleyGeneratingFunction-integer-2rho"
]

(* jump ratio identity: C/C^- = Phi(2^-(p+q)) *)
VerificationTest[
  Abs[BeattyBarrierConstant[5/2]/BeattyBarrierConstant[5/2, "Barrier" -> "Strict"] -
      BizleyGeneratingFunction[5/2, 2^-7]] < 10^-14,
  True,
  TestID -> "BizleyGeneratingFunction-jump-ratio-identity"
]

(* outside the radius of convergence *)
VerificationTest[
  BizleyGeneratingFunction[3/2, 1/10],
  $Failed,
  {BizleyGeneratingFunction::diverge},
  TestID -> "BizleyGeneratingFunction-diverges"
]

(* ============================================ *)
(* BeattyBallotCount: paths under Beatty staircase *)
(* ============================================ *)

(* Convergent hits — should equal ballot numbers *)
VerificationTest[
  BeattyBallotCount[Sqrt[7], 8],
  Binomial[8 + 3 - 1, 3] / 8, (* = 15, convergent 8/3 *)
  TestID -> "BeattyBallotCount-sqrt7-conv8"
]

VerificationTest[
  BeattyBallotCount[Pi, 22],
  Binomial[22 + 7 - 1, 7] / 22, (* = 53820, convergent 22/7 *)
  TestID -> "BeattyBallotCount-pi-conv22"
]

VerificationTest[
  BeattyBallotCount[GoldenRatio, 8],
  Binomial[8 + 5 - 1, 5] / 8, (* = 99, shadow: 8/5 convergent, S(8)=4, B(8,5)=99 *)
  SameTest -> Equal,
  TestID -> "BeattyBallotCount-phi-conv8"
]

(* Shadow hits — DP = B(p, S(p)+1) *)
VerificationTest[
  BeattyBallotCount[Sqrt[7], 5],
  Binomial[5 + 2 - 1, 2] / 5, (* = 3, shadow: 5/2 convergent *)
  TestID -> "BeattyBallotCount-sqrt7-shadow5"
]

(* Non-convergent — NOT a ballot number *)
VerificationTest[
  BeattyBallotCount[Pi, 9],
  15, (* direct DP value, not B(9,2)=5 nor B(9,3)=55/3 *)
  TestID -> "BeattyBallotCount-pi-nonconv9"
]

(* Explicit target form *)
VerificationTest[
  BeattyBallotCount[Sqrt[7], {8, 3}],
  BeattyBallotCount[Sqrt[7], 8],
  TestID -> "BeattyBallotCount-explicit-target"
]

(* Trivial case *)
VerificationTest[
  BeattyBallotCount[Pi, 1],
  1,
  TestID -> "BeattyBallotCount-trivial"
]

(* Agrees with PellBallotCount at convergent for alpha = Sqrt[d] *)
VerificationTest[
  BeattyBallotCount[Sqrt[2], 3],
  PellBallotCount[2, 3], (* both = 2 = C_2 *)
  TestID -> "BeattyBallotCount-agrees-PellBallot-d2"
]

(* Sequence form: All counts in single DP pass *)
VerificationTest[
  BeattyBallotCount[Pi, All, 5],
  Table[BeattyBallotCount[Pi, k], {k, 1, 5}],
  TestID -> "BeattyBallotCount-All-pi-5"
]

VerificationTest[
  BeattyBallotCount[Sqrt[7], All, 8],
  Table[BeattyBallotCount[Sqrt[7], k], {k, 1, 8}],
  TestID -> "BeattyBallotCount-All-sqrt7-8"
]

VerificationTest[
  BeattyBallotCount[GoldenRatio, All, 1],
  {1},
  TestID -> "BeattyBallotCount-All-trivial"
]

(* BeattyBallotCount[alpha, All, {n, m}]: fixed-height row *)

(* entry at convergent column must match the scalar form *)
VerificationTest[
  BeattyBallotCount[Pi, All, {22, 7}][[22]],
  BeattyBallotCount[Pi, 22],
  TestID -> "BeattyBallotCount-All-nm-pi-convergent"
]

(* leading entries where Floor[x/Pi] < 7 must be zero *)
VerificationTest[
  Take[BeattyBallotCount[Pi, All, {22, 7}], 21],
  Table[0, {21}],
  TestID -> "BeattyBallotCount-All-nm-pi-zeros"
]

(* row at height 0 is all ones *)
VerificationTest[
  BeattyBallotCount[Pi, All, {5, 0}],
  {1, 1, 1, 1, 1},
  TestID -> "BeattyBallotCount-All-nm-height0"
]

(* consistency: row at height S(n) must match All-n form *)
VerificationTest[
  BeattyBallotCount[Sqrt[7], All, {8, Floor[8/Sqrt[7]]}][[8]],
  BeattyBallotCount[Sqrt[7], 8],
  TestID -> "BeattyBallotCount-All-nm-sqrt7-conv8"
]

(* ============================================ *)
(* BeattyBallotQ                                *)
(* ============================================ *)

VerificationTest[
  BeattyBallotQ[Pi, 22],
  True,
  TestID -> "BeattyBallotQ-pi-conv22-True"
]

VerificationTest[
  BeattyBallotQ[Pi, 9],
  False,
  TestID -> "BeattyBallotQ-pi-nonconv9-False"
]

VerificationTest[
  BeattyBallotQ[Pi, 25],
  True, (* semi-convergent *)
  TestID -> "BeattyBallotQ-pi-semiconv25-True"
]

VerificationTest[
  BeattyBallotQ[Sqrt[7], 5],
  True, (* shadow convergent *)
  TestID -> "BeattyBallotQ-sqrt7-shadow5-True"
]

VerificationTest[
  BeattyBallotQ[Sqrt[7], 6],
  False,
  TestID -> "BeattyBallotQ-sqrt7-nonconv6-False"
]

(* ============================================================ *)
(* BeattyBarrierConstant, Method -> "KernelRoots"                *)
(*   C(p/q) = Product (1 - y_i) over the q small roots of        *)
(*   (y^(p+q) - 2 y^q + 1)/(y - 1)                               *)
(* ============================================================ *)

(* anchored on the exact algebraic values, as the Series tests above *)
VerificationTest[
  Abs[BeattyBarrierConstant[2, Method -> "KernelRoots"] - 1/GoldenRatio^2] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-kernelroots-slope2-golden"
]

VerificationTest[
  Abs[BeattyBarrierConstant[3, Method -> "KernelRoots"] -
      Root[#^3 - 4 #^2 + 6 # - 2 &, 1]] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-kernelroots-slope3-cubic-root"
]

VerificationTest[
  Abs[BeattyBarrierConstant[3/2, Method -> "KernelRoots"] -
      Root[#^6 - 10 #^5 + 39 #^4 - 69 #^3 + 39 #^2 - 10 # + 1 &, 1]] < 10^-15,
  True,
  TestID -> "BeattyBarrierConstant-kernelroots-slope32-degree6-root"
]

(* cross-method agreement at higher precision, on a slope with q > 2 *)
VerificationTest[
  Abs[BeattyBarrierConstant[7/4, Method -> "KernelRoots", WorkingPrecision -> 40] -
      BeattyBarrierConstant[7/4, Method -> "Series", WorkingPrecision -> 40]] < 10^-35,
  True,
  TestID -> "BeattyBarrierConstant-kernelroots-vs-series-74"
]

VerificationTest[
  Abs[BeattyBarrierConstant[22/7, Method -> "KernelRoots", WorkingPrecision -> 40] -
      BeattyBarrierConstant[22/7, Method -> "Series", WorkingPrecision -> 40]] < 10^-35,
  True,
  TestID -> "BeattyBarrierConstant-kernelroots-vs-series-227"
]

(* identity, not a value: Product over ALL roots of (1 - y_i) = N(1) = p - q,
   so C(p/q) times the large-root product is p - q *)
VerificationTest[
  Module[{p = 7, q = 3, poly, roots, small, large},
    poly = Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
    roots = y /. NSolve[poly == 0, y, WorkingPrecision -> 60];
    small = Select[roots, Abs[#] < 1 &]; large = Select[roots, Abs[#] >= 1 &];
    Length[small] == q &&
      Abs[Re[Times @@ (1 - small)] - BeattyBarrierConstant[p/q, Method -> "KernelRoots",
           WorkingPrecision -> 40]] < 10^-30 &&
      Abs[(Times @@ (1 - roots)) - (p - q)] < 10^-30],
  True,
  TestID -> "BeattyBarrierConstant-kernelroots-N1-identity-73"
]

(* ---- exact results: WorkingPrecision -> Infinity ---- *)

(* the exact value IS the algebraic number, not an approximation of it *)
VerificationTest[
  BeattyBarrierConstant[3/2, Method -> "KernelRoots", WorkingPrecision -> Infinity],
  Root[#^6 - 10 #^5 + 39 #^4 - 69 #^3 + 39 #^2 - 10 # + 1 &, 1],
  TestID -> "BeattyBarrierConstant-exact-32-root"
]

VerificationTest[
  BeattyBarrierConstant[2, Method -> "KernelRoots", WorkingPrecision -> Infinity],
  (3 - Sqrt[5])/2,
  SameTest -> (RootReduce[#1 - #2] === 0 &),
  TestID -> "BeattyBarrierConstant-exact-2-radical"
]

(* degree of the exact value is Binomial[n, q] where the conjugate polynomial is irreducible,
   and drops to 9 at 5/2, the one slope where the kernel polynomial factors *)
VerificationTest[
  {Exponent[MinimalPolynomial[
     BeattyBarrierConstant[4/3, Method -> "KernelRoots", WorkingPrecision -> Infinity], x], x],
   Exponent[MinimalPolynomial[
     BeattyBarrierConstant[5/2, Method -> "KernelRoots", WorkingPrecision -> Infinity], x], x]},
  {20, 9},
  TestID -> "BeattyBarrierConstant-exact-degrees-43-52"
]

(* exact and numeric paths agree *)
VerificationTest[
  Abs[N[BeattyBarrierConstant[7/3, Method -> "KernelRoots", WorkingPrecision -> Infinity], 40] -
      BeattyBarrierConstant[7/3, Method -> "KernelRoots", WorkingPrecision -> 40]] < 10^-35,
  True,
  TestID -> "BeattyBarrierConstant-exact-vs-numeric-73"
]

(* high degree is no longer a limit: 6/5 (degree 252) and 7/5 (degree 462) come back as
   canonical Root objects of the conjugate polynomial, verified against the numeric value *)
VerificationTest[
  With[{r = BeattyBarrierConstant[6/5, Method -> "KernelRoots", WorkingPrecision -> Infinity]},
    {Head[r], Exponent[MinimalPolynomial[r, x], x],
     Abs[N[r, 40] - BeattyBarrierConstant[6/5, Method -> "KernelRoots", WorkingPrecision -> 40]] < 10^-35}],
  {Root, 252, True},
  TestID -> "BeattyBarrierConstant-exact-canonical-65"
]

VerificationTest[
  With[{r = BeattyBarrierConstant[7/5, Method -> "KernelRoots", WorkingPrecision -> Infinity]},
    {Head[r], Exponent[MinimalPolynomial[r, x], x],
     Abs[N[r, 40] - BeattyBarrierConstant[7/5, Method -> "KernelRoots", WorkingPrecision -> 40]] < 10^-35}],
  {Root, 462, True},
  TestID -> "BeattyBarrierConstant-exact-canonical-75"
]

(* the canonical route and RootReduce of the product agree where both are feasible *)
VerificationTest[
  BeattyBarrierConstant[5/3, Method -> "KernelRoots", WorkingPrecision -> Infinity] ===
    RootReduce[BeattyBarrierConstant[5/3, Method -> "KernelRoots", WorkingPrecision -> Infinity,
      "Reduce" -> False]],
  True,
  TestID -> "BeattyBarrierConstant-exact-canonical-vs-rootreduce-53"
]

(* "Reduce" -> False keeps the product even below the limit *)
VerificationTest[
  Head[BeattyBarrierConstant[3/2, Method -> "KernelRoots", WorkingPrecision -> Infinity,
    "Reduce" -> False]],
  Times,
  TestID -> "BeattyBarrierConstant-exact-reduce-false-32"
]

(* exact output needs the algebraic method *)
VerificationTest[
  BeattyBarrierConstant[3/2, WorkingPrecision -> Infinity],
  $Failed,
  {BeattyBarrierConstant::exactmethod},
  TestID -> "BeattyBarrierConstant-exact-series-fails"
]

(* the method is rational-slope, weak-barrier only *)
VerificationTest[
  BeattyBarrierConstant[GoldenRatio, Method -> "KernelRoots"],
  $Failed,
  {BeattyBarrierConstant::ratonly},
  TestID -> "BeattyBarrierConstant-kernelroots-irrational-fails"
]

VerificationTest[
  BeattyBarrierConstant[3/2, Method -> "KernelRoots", "Barrier" -> "Strict"],
  $Failed,
  {BeattyBarrierConstant::weakonly},
  TestID -> "BeattyBarrierConstant-kernelroots-strict-fails"
]

(* ---- BeattyBarrierPolynomial: the conjugate polynomial without root-finding ---- *)

(* the sextic of the paper, and the golden-ratio quadratic *)
VerificationTest[
  {BeattyBarrierPolynomial[3/2, x], BeattyBarrierPolynomial[2, x]},
  {x^6 - 10 x^5 + 39 x^4 - 69 x^3 + 39 x^2 - 10 x + 1, x^2 - 3 x + 1},
  SameTest -> (Expand[#1 - #2] === {0, 0} &),
  TestID -> "BeattyBarrierPolynomial-32-and-2"
]

(* the exact constant is a root of its conjugate polynomial *)
VerificationTest[
  RootReduce[BeattyBarrierPolynomial[4/3, x] /. x ->
    BeattyBarrierConstant[4/3, Method -> "KernelRoots", WorkingPrecision -> Infinity]],
  0,
  TestID -> "BeattyBarrierPolynomial-43-annihilates-C"
]

(* trace = Binomial[p+q, q], norm = (p-q)^Binomial[p+q-2, q-1], degree = Binomial[p+q-1, q] *)
VerificationTest[
  With[{P = BeattyBarrierPolynomial[7/3, x]},
    {Exponent[P, x], -Coefficient[P, x, Exponent[P, x] - 1], Abs[P /. x -> 0]}],
  {84, Binomial[10, 3], 4^Binomial[8, 2]},
  TestID -> "BeattyBarrierPolynomial-73-invariants"
]

(* 5/2: the one reducible slope, minimal polynomial (degree 9) times two cubics *)
VerificationTest[
  Sort[Exponent[#, x] & /@ Select[First /@ FactorList[BeattyBarrierPolynomial[5/2, x]], Exponent[#, x] > 0 &]],
  {3, 3, 9},
  TestID -> "BeattyBarrierPolynomial-52-factors"
]

(* symbolic integer slope: alternating Pascal row, checked at k = 3 and against the exact value *)
VerificationTest[
  {Expand[BeattyBarrierPolynomial[k, x] /. k -> 3],
   RootReduce[(BeattyBarrierPolynomial[k, x] /. k -> 4) /. x ->
     BeattyBarrierConstant[4, Method -> "KernelRoots", WorkingPrecision -> Infinity]]},
  {x^3 - 4 x^2 + 6 x - 2, 0},
  TestID -> "BeattyBarrierPolynomial-symbolic-k"
]

(* symbolic p, fixed q: the leading coefficients are polynomials in p, valid for p > q j *)
VerificationTest[
  Module[{lead = BeattyBarrierPolynomial[{p, 2}, x, 2], P = BeattyBarrierPolynomial[9/2, x], d},
    d = Exponent[P, x];
    {Expand[(lead /. p -> 9) - (x^d + Coefficient[P, x, d - 1] x^(d - 1) + Coefficient[P, x, d - 2] x^(d - 2))],
     Coefficient[lead, x, Binomial[p + 1, 2] - 2]}],
  {0, p (p + 1) (p + 2) (p + 3)/8},
  SameTest -> (#1[[1]] === 0 && Expand[#1[[2]] - #2[[2]]] === 0 &),
  TestID -> "BeattyBarrierPolynomial-symbolic-p-q2"
]

(* high degree is cheap: 7/6 has degree 924 *)
VerificationTest[
  Exponent[BeattyBarrierPolynomial[7/6, x], x],
  924,
  TestID -> "BeattyBarrierPolynomial-76-degree-924"
]

(* ============================================================ *)
(* BeattyBarrierPlateau: q_-+ staircase and the rise of a plateau *)
(* ============================================================ *)

VerificationTest[
  KeyTake[BeattyBarrierPlateau[GoldenRatio, -10^-6],
    {"Side", "Denominator", "Rational", "Step", "FamilySize", "Truncated"}],
  <|"Side" -> "Left", "Denominator" -> 1597, "Rational" -> 2584/1597, "Step" -> 987,
    "FamilySize" -> 1, "Truncated" -> False|>,
  TestID -> "BeattyBarrierPlateau-phi-fibonacci"
]

(* the staircase is the smallest denominator in the one-sided interval *)
VerificationTest[
  Module[{qMin, qMinRight},
    qMin[lo_, hi_] := Module[{q = 1}, While[Floor[hi q] <= lo q, q++]; q];
    qMinRight[lo_, hi_] := Module[{q = 1}, While[Ceiling[lo q] >= hi q, q++]; q];
    And @@ Flatten[Table[With[{e = 10^(-j/3)},
        {BeattyBarrierPlateau[al, -e]["Denominator"] == qMin[al - e, al],
         BeattyBarrierPlateau[al, e]["Denominator"] == qMinRight[al, al + e],
         Between[e, BeattyBarrierPlateau[al, -e]["Plateau"]]}],
      {al, {Sqrt[2], E, Pi}}, {j, 3, 12}]]],
  True,
  TestID -> "BeattyBarrierPlateau-staircase-brute-force"
]

(* the leading-order rise against the direct difference of C, family of 30 under a_2 = 30 *)
VerificationTest[
  With[{al = 1 + 1/(1 + 1/(30 + 1/GoldenRatio))},
    And @@ Table[With[{P = BeattyBarrierPlateau[al, -e, WorkingPrecision -> 30]},
        Abs[P["Rise"]/(BeattyBarrierConstant[al, WorkingPrecision -> 40] -
                       BeattyBarrierConstant[al - e, WorkingPrecision -> 40]) - 1] < P["ErrorScale"]],
      {e, {10^-2, 10^-3, 2 10^-4}}]],
  True,
  TestID -> "BeattyBarrierPlateau-rise-vs-increment"
]

(* the normalized rise is an exact dyadic-type rational *)
VerificationTest[
  BeattyBarrierPlateau[GoldenRatio, -10^-3]["RiseRational"],
  Binomial[89, 55] 2^-89/89,
  TestID -> "BeattyBarrierPlateau-rise-rational"
]

(* large partial quotients: the answer is a semiconvergent, which Rationalize would miss *)
VerificationTest[
  {BeattyBarrierPlateau[Pi, -1/10]["Rational"], BeattyBarrierPlateau[Pi, 1/10]["Rational"],
   BeattyBarrierPlateau[1 + 1/(1 + 1/(30 + 1/GoldenRatio)), -0.02]["FamilySize"]},
  {25/8, 16/5, 12},
  TestID -> "BeattyBarrierPlateau-semiconvergent-not-convergent"
]

(* below slope 1: staircase only, C vanishes on (0, 1] *)
VerificationTest[
  With[{P = BeattyBarrierPlateau[Sqrt[7/11], 1/7], Q = BeattyBarrierPlateau[Sqrt[7/11], 1/2]},
    {P["Rational"], P["Rise"], Q["Rise"]}],
  {4/5, 0, Missing["IntervalCrossesOne"]},
  TestID -> "BeattyBarrierPlateau-slope-below-one"
]

(* near slope 1 the series for C is slow; a supplied constant skips it *)
VerificationTest[
  With[{P = BeattyBarrierPlateau[Pi GoldenRatio EulerGamma/E, -1/20, "Constant" -> 0.0607988409959]},
    {P["Rational"], P["RiseRational"], Abs[P["Rise"]/(0.0607988409959 185725/2^25) - 1] < 10^-3}],
  {14/13, 185725/33554432, True},
  TestID -> "BeattyBarrierPlateau-constant-option-near-one"
]

VerificationTest[
  With[{P = BeattyBarrierPlateau[Sqrt[2], 10^-30]},
    {P["Denominator"], P["Rise"], P["LogRise"] < -10^13}],
  {723573111879672, Missing["Underflow"], True},
  TestID -> "BeattyBarrierPlateau-deep-log-rise"
]

(* Corollary [Norm of the subset products]: norm of C(p/q) = (p-q)^Binomial[p+q-2, q-1] *)
VerificationTest[
  Coefficient[BeattyBarrierPolynomial[7/3, x], x, 0],
  4^28,
  TestID -> "BeattyBarrierPolynomial-norm-7-3"
]

(* Corollary [Degree of C(p/q)]: irreducible for every coprime slope except 5/2, both parities of p+q *)
VerificationTest[
  IrreduciblePolynomialQ[BeattyBarrierPolynomial[#, x]] & /@ {2, 3, 3/2, 4/3, 5/3, 7/2, 7/3, 5/4, 9/2, 7/5},
  ConstantArray[True, 10],
  TestID -> "BeattyBarrierPolynomial-irreducible"
]

VerificationTest[
  Sort[Exponent[#, x] & /@ Select[First /@ FactorList[BeattyBarrierPolynomial[5/2, x]], Exponent[#, x] > 0 &]],
  {3, 3, 9},
  TestID -> "BeattyBarrierPolynomial-5-2-factors"
]

(* the canonical exact value is found without factoring: the Root object carries the full degree *)
VerificationTest[
  With[{c = BeattyBarrierConstant[7/3, Method -> "KernelRoots", WorkingPrecision -> Infinity]},
    {Head[c], Exponent[MinimalPolynomial[c, x], x],
     Abs[N[c, 30] - BeattyBarrierConstant[7/3, WorkingPrecision -> 30]] < 10^-25}],
  {Root, 84, True},
  TestID -> "BeattyBarrierConstant-exact-7-3-full-degree"
]

VerificationTest[
  With[{c = BeattyBarrierConstant[5/2, Method -> "KernelRoots", WorkingPrecision -> Infinity]},
    {Exponent[MinimalPolynomial[c, x], x],
     Abs[N[c, 30] - BeattyBarrierConstant[5/2, WorkingPrecision -> 30]] < 10^-25}],
  {9, True},
  TestID -> "BeattyBarrierConstant-exact-5-2-degree-9"
]

(* leading coefficients in closed form: c_j = Binomial[Binomial[p+q, q], j] while q j < p *)
VerificationTest[
  Table[With[{P = BeattyBarrierPolynomial[r, x], p = Numerator[r], q = Denominator[r]},
    Table[(-1)^j Coefficient[P, x, Exponent[P, x] - j] == Binomial[Binomial[p + q, q], j],
      {j, 0, Ceiling[p/q] - 1}]], {r, {7/2, 11/2, 7/3, 10/3, 9/4, 8/5}}] // Flatten // Union,
  {True},
  TestID -> "BeattyBarrierPolynomial-leading-coefficients-closed-form"
]

VerificationTest[
  Table[FullSimplify[FunctionExpand[Coefficient[BeattyBarrierPolynomial[{p, q}, x, 3], x, Binomial[p + q - 1, q] - i] -
      (-1)^i Binomial[Binomial[p + q, q], i]]], {q, 1, 3}, {i, 1, 3}] // Flatten // Union,
  {0},
  TestID -> "BeattyBarrierPolynomial-symbolic-closed-form"
]

(* ---------------------------------------------------------- *)
(* BeattyBarrierConjugates and the product form               *)
(* ---------------------------------------------------------- *)

VerificationTest[
  Length[BeattyBarrierConjugates[#]] & /@ {2, 3, 3/2, 5/3, 7/3, 5/2},
  {2, 3, 6, 35, 84, 9},
  TestID -> "BeattyBarrierConjugates-count"
]

(* C(p/q) comes first *)
VerificationTest[
  Table[Abs[N[First[BeattyBarrierConjugates[r]], 30] - BeattyBarrierConstant[r, WorkingPrecision -> 30]] < 10^-25,
    {r, {2, 3/2, 5/2, 7/3, 5/4}}],
  {True, True, True, True, True},
  TestID -> "BeattyBarrierConjugates-first-is-C"
]

(* exact: products of 1 - Root[...], and they are the roots of the conjugate polynomial *)
VerificationTest[
  With[{c = BeattyBarrierConjugates[3/2]},
    {FreeQ[c, _Real | _Complex], ! FreeQ[c, Root],
     Max[Abs[BeattyBarrierPolynomial[3/2, x] /. x -> N[c, 60]]] < 10^-30,
     RootReduce[First[c]] === Root[#^6 - 10 #^5 + 39 #^4 - 69 #^3 + 39 #^2 - 10 # + 1 &, 1]}],
  {True, True, True, True},
  TestID -> "BeattyBarrierConjugates-exact-3-2"
]

(* integer slope: the conjugates are 1 - y_i *)
VerificationTest[
  Sort[N[BeattyBarrierConjugates[3], 20]],
  Sort[N[x /. Solve[x^3 - 4 x^2 + 6 x - 2 == 0, x], 20]],
  SameTest -> (Max[Abs[#1 - #2]] < 10^-15 &),
  TestID -> "BeattyBarrierConjugates-integer-slope"
]

(* norm and trace from the conjugates: (p-q)^Binomial[p+q-2, q-1] and Binomial[p+q, q] *)
VerificationTest[
  With[{c = BeattyBarrierConjugates[7/3, WorkingPrecision -> 60]},
    {Abs[Times @@ c - 4^28]/4^28 < 10^-40, Abs[Total[c] - Binomial[10, 3]] < 10^-40}],
  {True, True},
  TestID -> "BeattyBarrierConjugates-norm-trace-7-3"
]

(* at 5/2 the nine conjugates are the roots of the degree-9 factor *)
VerificationTest[
  With[{c = BeattyBarrierConjugates[5/2, WorkingPrecision -> 40],
     m = First[Select[First /@ FactorList[BeattyBarrierPolynomial[5/2, x]], Exponent[#, x] == 9 &]]},
    Max[Abs[m /. x -> c]] < 10^-25],
  True,
  TestID -> "BeattyBarrierConjugates-5-2-degree-9"
]

(* the product form equals the expanded polynomial, also at 5/2 where it has all 15 factors *)
VerificationTest[
  Table[With[{x0 = 17/10 + 3 I/7},
    Abs[N[BeattyBarrierPolynomial[r, x0, "Form" -> "Product"], 40]/BeattyBarrierPolynomial[r, x0] - 1] < 10^-30],
    {r, {2, 3/2, 5/2, 5/3, 7/3}}],
  {True, True, True, True, True},
  TestID -> "BeattyBarrierPolynomial-product-form"
]

VerificationTest[
  Length[BeattyBarrierPolynomial[5/2, x, "Form" -> "Product"]],
  15,
  TestID -> "BeattyBarrierPolynomial-product-form-5-2-factors"
]

(* numerical conjugates where the expanded polynomial is out of reach *)
VerificationTest[
  With[{c = TimeConstrained[BeattyBarrierConjugates[11/8, WorkingPrecision -> 25], 60]},
    {Length[c], Abs[First[c] - BeattyBarrierConstant[11/8, WorkingPrecision -> 25]] < 10^-18}],
  {43758, True},
  TestID -> "BeattyBarrierConjugates-large-numeric"
]

VerificationTest[
  BeattyBarrierPolynomial[3/2, x, "Form" -> "Nonsense"],
  $Failed,
  {BeattyBarrierPolynomial::form},
  TestID -> "BeattyBarrierPolynomial-bad-form"
]

VerificationTest[
  Head[BeattyBarrierConjugates[1/2]] === BeattyBarrierConjugates,
  True,
  TestID -> "BeattyBarrierConjugates-slope-below-one"
]

(* the inactive form keeps the subsets unenumerated and activates to the product form *)
VerificationTest[
  With[{in = BeattyBarrierPolynomial[7/3, x, "Form" -> "Inactive"], x0 = 17/10 + 3 I/7},
    {Head[in] === Inactive[Product], LeafCount[in] < 2000, ! FreeQ[in, Inactive[Subsets]],
     Abs[N[Activate[in] /. x -> x0, 40]/BeattyBarrierPolynomial[7/3, x0] - 1] < 10^-30,
     Length[Activate[in]]}],
  {True, True, True, True, 84},
  TestID -> "BeattyBarrierPolynomial-inactive-form"
]

EndTestSection[]
