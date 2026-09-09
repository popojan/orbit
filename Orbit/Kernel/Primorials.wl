(* ::Package:: *)

(* Primorial Exploration via Rational Sum Formula *)

BeginPackage["Orbit`"];

(* Usage messages *)
PrimorialRaw::usage = "PrimorialRaw[m] returns a rational number whose denominator is the primorial of all primes up to m. This uses the alternating factorial sum formula: 1/2 * Sum[(-1)^k * k!/(2k+1), {k, 0, Floor[(m-1)/2]}]. The option Method -> \"Rational\" | \"Integer\" | \"Reduced\" | \"BinarySplit\" | Automatic selects the evaluation strategy; all give identical exact results. Automatic never picks \"Reduced\": that strategy assumes the denominator theorem (it takes den(S_j) = (2j+1)# for granted at every step), so using it to obtain the primorial would be circular. It is an explicit opt-in, worth about 1.65x in peak intermediate size over \"Integer\" at roughly equal speed. It calls no PrimeQ: the recurrence detects its own primes, since (2j+1) divides G_j exactly when 2j+1 is composite.";

Primorial0::usage = "Primorial0[m] extracts the primorial directly from the denominator of PrimorialRaw[m]. Equivalent to Denominator[PrimorialRaw[m]]. Accepts the same Method option as PrimorialRaw.";

PrimorialSumParts::usage = "PrimorialSumParts[m] returns the unreduced pair {A, D} with A/D == PrimorialRaw[m], where D = 2*Product[2j+1, {j, 1, k}] and k = Floor[(m-1)/2]. Both entries are integers and no gcd is taken. The option Method -> \"Integer\" | \"BinarySplit\" | Automatic selects the accumulation strategy. PrimorialSumParts[block] returns the same pair from a PrimorialSumBlock covering {1, k}.";

PrimorialMethodTiming::usage = "PrimorialMethodTiming[m] times each evaluation method for PrimorialRaw[m] and checks that they agree. PrimorialMethodTiming[m, {method, ...}] restricts to the listed methods.";

PrimorialState::usage = "PrimorialState[m] returns the resumable state of the integer accumulation after k = Floor[(m-1)/2] steps, as PrimorialState[assoc] with keys \"Method\", \"n\", \"Numerator\", \"Denominator\", \"Increment\". Step it with RecurseState, read it with PrimorialRawFromState or PrimorialFromState. The option Method -> \"Integer\" (unreduced pair A/D) or \"Reduced\" (reduced pair N/m#) selects the accumulation. PrimorialState[] is the initial state.";

PrimorialStateList::usage = "PrimorialStateList[m] returns the full list of states from PrimorialState[] up to PrimorialState[m], one per step. Accepts the same Method option as PrimorialState.";

PrimorialRawFromState::usage = "PrimorialRawFromState[state] returns the partial sum S_j held by a PrimorialState or a PrimorialSumBlock covering {1, k}.";

PrimorialSumBlock::usage = "PrimorialSumBlock[{a, b}] returns the binary-splitting block for the index range a..b, as PrimorialSumBlock[assoc] with keys \"Range\", \"Pi\", \"G\", \"AHat\". Blocks over adjacent ranges combine with PrimorialSumJoin. Unlike PrimorialState the binary-splitting algorithm has no step-by-step state; a block is a range summary, and continuation works by joining a new range rather than by stepping.";

PrimorialSumJoin::usage = "PrimorialSumJoin[blockL, blockR, ...] merges blocks over adjacent index ranges into a single block. The operation is associative, so a computation can be checkpointed at any cut point and resumed by joining the remaining range.";

SieveState::usage = "SieveState[m] computes the iterative state {n, a, b} for the primorial sieve at position m, where the primorial is contained in the denominator of the rational b.";

RecurseState::usage = "RecurseState[{n, a, b}] computes the next state in the sieve iteration: {n+1, b, b + (a-b)*(n + 1/(3+2n))}.";

SieveStateList::usage = "SieveStateList[m] returns the full list of states from initialization to position m.";

PrimorialFromState::usage = "PrimorialFromState[state] extracts the primorial from a sieve state {n, a, b} using the formula 2*Denominator[-1 + b]. It also accepts a PrimorialState or a PrimorialSumBlock covering {1, k}.";

VerifyPrimorial::usage = "VerifyPrimorial[m, method] verifies that the primorial computed by the given method matches the standard computation Times @@ Prime @ Range @ PrimePi[m]. Methods: \"Primorial0\", \"Sieve\", \"Rational\", \"Integer\", \"Reduced\", \"BinarySplit\", \"State\", \"Block\", or \"ExactDivision\". The last one tests the denominator theorem directly: it checks that D/m# divides the unreduced numerator A exactly, which is equivalent to den(A/D) == m#.";

(* Batch verification *)
BatchVerifyPrimorial::usage = "BatchVerifyPrimorial[mmax] verifies primorial computation for all m from 2 to mmax across all methods.";

Begin["`Private`"];

(* Index conversion: the sum runs to k = Floor[(m-1)/2], so 2k+1 is the
   largest odd number <= m and the primes <= m are exactly the primes <= 2k+1. *)
sumIndex[m_Integer] := Max[0, Floor[(m - 1)/2]];

(* Crossover measured at k ~ 24000 (see
   docs/sessions/2026-08-26-convex-recurrence-conjugate/README.md, section 9.6). *)
$binarySplitThreshold = 20000;

(* ---------------------------------------------------------------------- *)
(* Evaluation strategies for the unreduced pair {A, D}, A/D == S_k, with   *)
(*     D_k = 2 Product[2j+1, {j, 1, k}]                                    *)
(*     A_k = Sum[(-1)^j j! Product[2i+1, {i != j}], {j, 1, k}]             *)
(* Both are integers, so the whole accumulation stays in Z: no rational    *)
(* normalization at any step. This is what makes the fast methods fast.    *)
(* ---------------------------------------------------------------------- *)

(* Linear recurrence. Carrying F_j = j! Product[2i+1, {i < j}] alongside makes
   every step a big-integer times a small integer:
     A_j = A_{j-1}(2j+1) + (-1)^j F_j,   F_{j+1} = F_j (j+1)(2j+1).        *)
partsLinear[k_Integer] := Module[{a = 0, f = 1, d = 2},
  Do[
    a = a*(2*j + 1) + (-1)^j*f;
    f = f*(j + 1)*(2*j + 1);
    d = d*(2*j + 1),
    {j, 1, k}];
  {a, d}
];

(* Binary splitting. The summand is hypergeometric-type, t_{j+1}/t_j =
   -(j+1)(2j+1)/(2j+3), so the sum splits over a product tree. Carry the triple
     Pi(a,b) = Product[2i+1, {i, a, b}]
     G(a,b)  = Product[-i, {i, a+1, b+1}]      (* the (-1)^j j! ratio *)
     Ah(a,b) = A(a,b) / ((-1)^a a!)            (* factorial scaled out *)
   with Ah = Ah_L Pi_R + Pi_L G_L Ah_R; then A_k = -Ah(1,k), D_k = 2 Pi(1,k). *)
bsTriple[a_Integer, b_Integer] := If[a == b,
  {2*a + 1, -(a + 1), 1},
  Module[{mid = Quotient[a + b, 2], left, right},
    left = bsTriple[a, mid];
    right = bsTriple[mid + 1, b];
    {
      left[[1]]*right[[1]],
      left[[2]]*right[[2]],
      left[[3]]*right[[1]] + left[[1]]*left[[2]]*right[[3]]
    }]
];

partsBinarySplit[k_Integer] := If[k < 1, {0, 2},
  Module[{t = bsTriple[1, k]}, {-t[[3]], 2*t[[1]]}]
];

(* Reduced accumulation. The unreduced numerator A_k carries the dead weight
   E_k = D_k/m#, which costs about a factor 1.6 in length. Carrying the reduced
   pair (N_j, P_j) with P_j = (2j+1)# instead keeps every intermediate at the
   size of the answer. The increment G_j = j! P_{j-1}/2 still updates by a small
   multiplier, G_{j+1} = G_j (j+1) (P_j/P_{j-1}), so the steps stay big-by-small.

   The branch needs to know whether 2j+1 is prime, and the recurrence answers
   that itself -- no PrimeQ, nothing imported:

       (2j+1) | G_j   <=>   2j+1 is composite,   with no exception.

   For prime 2j+1 = p we have p > 2j-1 so p does not divide P_{j-1}, and every
   factor of j! is < p, hence p does not divide G_j. For composite 2j+1, each
   odd p | 2j+1 with alpha = nu_p(2j+1) gets one factor of p from P_{j-1} and
   nu_p(j!) >= alpha - 1 more from Lemma "factorial", so p^alpha | G_j. (The
   j=4 exception of the freezing proposition does not arise here: it is exactly
   the extra factor of 3 that P_{j-1} supplies.)

   So one QuotientRemainder both decides the branch and returns the quotient the
   composite branch needs. The primes fall out of the recurrence as a by-product
   rather than being fed into it.

   This is NOT a useful primality test -- it is a big-by-small division per step,
   far worse than trial division. Its only purpose is to keep the strategy
   self-contained. Note the strategy still assumes the denominator theorem (it
   takes den(S_j) = P_j for granted at every step), so it cannot be used to
   discover the primorial -- only to compute the sum with smaller intermediates. *)
partsReduced[k_Integer] := If[k < 1, {0, 2},
  Module[{n = 0, p = 2, g = 1, quo, rem},
    Do[
      {quo, rem} = QuotientRemainder[g, 2*j + 1];
      If[rem === 0,
        (* 2j+1 composite: denominator unchanged, increment divides through *)
        n = n + (-1)^j*quo;
        g = g*(j + 1),
        (* 2j+1 prime: it enters the primorial *)
        n = n*(2*j + 1) + (-1)^j*g;
        p = p*(2*j + 1);
        g = g*(j + 1)*(2*j + 1)
      ],
      {j, 1, k}];
    {n, p}
  ]
];

(* Legacy strategy: accumulate as exact rationals (one gcd per addition). *)
sumRational[k_Integer] := 1/2*Sum[(-1)^j*(j!)/(2*j + 1), {j, 1, k}];

(* Automatic deliberately never selects "Reduced". That strategy is faster and
   uses smaller intermediates, but it assumes den(S_j) = (2j+1)# at every step,
   i.e. the very theorem the formula is meant to exhibit. Using it as the default
   for Primorial0 would make the extraction circular. "Integer" and
   "BinarySplit" form A/D and let the reduction discover the primorial. *)
resolveMethod[method_, k_Integer] := Switch[method,
  Automatic, If[k >= $binarySplitThreshold, "BinarySplit", "Integer"],
  _, method
];

(* ---------------------------------------------------------------------- *)
(* Public entry points                                                     *)
(* ---------------------------------------------------------------------- *)

Options[PrimorialSumParts] = {Method -> Automatic};

PrimorialSumParts[m_Integer, opts : OptionsPattern[]] :=
  Module[{k = sumIndex[m], method},
    method = resolveMethod[OptionValue[Method], k];
    Switch[method,
      "Integer", partsLinear[k],
      "BinarySplit", partsBinarySplit[k],
      _, Message[PrimorialSumParts::mthd, method]; $Failed
    ]
  ];

PrimorialSumParts::mthd = "Unknown Method `1`; expected Automatic, \"Integer\" or \"BinarySplit\".";

Options[PrimorialRaw] = {Method -> Automatic};

(* Core formula: rational sum whose denominator encodes the primorial.
   The reduction A/D performs a single gcd, which is negligible compared with
   the k intermediate normalizations the "Rational" method pays. *)
PrimorialRaw[m_Integer, opts : OptionsPattern[]] :=
  Module[{k = sumIndex[m], method, parts},
    method = resolveMethod[OptionValue[Method], k];
    Switch[method,
      "Rational", sumRational[k],
      "Reduced", Divide @@ partsReduced[k],
      _, parts = PrimorialSumParts[m, Method -> method];
         If[parts === $Failed, $Failed, Divide @@ parts]
    ]
  ];

(* ---------------------------------------------------------------------- *)
(* Resumable state for the two LINEAR strategies.                          *)
(* The state after j steps is (j, numerator, denominator, increment); each  *)
(* strategy is a pure state-transition function, exactly like RecurseState, *)
(* so it can be saved, stepped, inspected and resumed.                      *)
(* ---------------------------------------------------------------------- *)

Options[PrimorialState] = {Method -> "Integer"};

PrimorialState[opts : OptionsPattern[]] :=
  PrimorialState[<|
    "Method" -> OptionValue[Method], "n" -> 0,
    "Numerator" -> 0, "Denominator" -> 2, "Increment" -> 1
  |>];

PrimorialState[m_Integer, opts : OptionsPattern[]] :=
  Nest[RecurseState, PrimorialState[Method -> OptionValue[Method]], sumIndex[m]];

(* One step of the integer accumulation. j is the step being taken. *)
RecurseState[PrimorialState[s_Association]] :=
  Module[{j = s["n"] + 1, odd, num, den, inc, quo, rem},
    odd = 2*j + 1;
    Switch[s["Method"],
      "Integer",
        num = s["Numerator"]*odd + (-1)^j*s["Increment"];
        den = s["Denominator"]*odd;
        inc = s["Increment"]*(j + 1)*odd,
      "Reduced",
        (* rem == 0 iff odd is composite -- see partsReduced *)
        {quo, rem} = QuotientRemainder[s["Increment"], odd];
        If[rem === 0,
          num = s["Numerator"] + (-1)^j*quo;
          den = s["Denominator"];
          inc = s["Increment"]*(j + 1),
          num = s["Numerator"]*odd + (-1)^j*s["Increment"];
          den = s["Denominator"]*odd;
          inc = s["Increment"]*(j + 1)*odd
        ],
      _, Message[PrimorialState::mthd, s["Method"]]; Return[$Failed]
    ];
    PrimorialState[<|
      "Method" -> s["Method"], "n" -> j,
      "Numerator" -> num, "Denominator" -> den, "Increment" -> inc
    |>]
  ];

PrimorialState::mthd = "Unknown Method `1`; expected \"Integer\" or \"Reduced\".";

Options[PrimorialStateList] = {Method -> "Integer"};

PrimorialStateList[m_Integer, opts : OptionsPattern[]] :=
  NestList[RecurseState, PrimorialState[Method -> OptionValue[Method]], sumIndex[m]];

(* ---------------------------------------------------------------------- *)
(* Resumable blocks for BINARY SPLITTING.                                  *)
(* Binary splitting has no step-by-step state -- it is a recursion over a   *)
(* range, not a left-to-right iteration. What it has instead is an          *)
(* associative merge on range summaries, which is a stronger form of        *)
(* continuation: any cut point can be checkpointed and the remaining range  *)
(* joined on later, in either order.                                        *)
(* ---------------------------------------------------------------------- *)

PrimorialSumBlock[{a_Integer, b_Integer}] /; 1 <= a <= b :=
  Module[{t = bsTriple[a, b]},
    PrimorialSumBlock[<|"Range" -> {a, b}, "Pi" -> t[[1]], "G" -> t[[2]], "AHat" -> t[[3]]|>]
  ];

PrimorialSumJoin[PrimorialSumBlock[l_Association], PrimorialSumBlock[r_Association]] :=
  If[l["Range"][[2]] + 1 =!= r["Range"][[1]],
    Message[PrimorialSumJoin::adj, l["Range"], r["Range"]]; $Failed,
    PrimorialSumBlock[<|
      "Range" -> {l["Range"][[1]], r["Range"][[2]]},
      "Pi" -> l["Pi"]*r["Pi"],
      "G" -> l["G"]*r["G"],
      "AHat" -> l["AHat"]*r["Pi"] + l["Pi"]*l["G"]*r["AHat"]
    |>]
  ];

PrimorialSumJoin[a_, b_, rest__] := PrimorialSumJoin[PrimorialSumJoin[a, b], rest];

PrimorialSumJoin::adj = "Ranges `1` and `2` are not adjacent.";

(* ---------------------------------------------------------------------- *)
(* Readers                                                                  *)
(* ---------------------------------------------------------------------- *)

PrimorialRawFromState[PrimorialState[s_Association]] :=
  s["Numerator"]/s["Denominator"];

PrimorialRawFromState[PrimorialSumBlock[b_Association]] :=
  If[b["Range"][[1]] =!= 1,
    Message[PrimorialSumBlock::base, b["Range"]]; $Failed,
    -b["AHat"]/(2*b["Pi"])
  ];

PrimorialSumBlock::base = "Block range `1` does not start at 1; join it to a block covering the head of the range first.";

PrimorialSumParts[PrimorialSumBlock[b_Association]] :=
  If[b["Range"][[1]] =!= 1,
    Message[PrimorialSumBlock::base, b["Range"]]; $Failed,
    {-b["AHat"], 2*b["Pi"]}
  ];

Options[Primorial0] = {Method -> Automatic};

(* Extract primorial directly from denominator of raw sum *)
(* Special case: m=2 needs manual handling since Floor[(2-1)/2]=0 gives empty sum *)
Primorial0[m_Integer, opts : OptionsPattern[]] :=
  If[m == 2, 2, Denominator[PrimorialRaw[m, opts]]];

(* State recursion for iterative sieve *)
RecurseState[{n_, a_, b_}] := {n + 1, b, b + (a - b)*(n + 1/(3 + 2*n))};

(* Initial state for sieve *)
InitialSieveState[] := {0, 0, 1};

(* Compute state at position m using Nest *)
SieveState[m_Integer] := Module[{h = Floor[(m - 1)/2]},
  Nest[RecurseState, InitialSieveState[], Max[0, h]]
];

(* Compute full state list using NestList *)
SieveStateList[m_Integer] := Module[{h = Floor[(m - 1)/2]},
  NestList[RecurseState, InitialSieveState[], Max[0, h]]
];

(* Extract primorial from sieve state *)
PrimorialFromState[state_List] := 2 * Denominator[-1 + Last[state]];

(* Same reader for the integer-accumulation state and for a binary-split block.
   Both hold S_j directly rather than b_j = 1 + 2 S_j, so no offset is needed. *)
PrimorialFromState[state : (_PrimorialState | _PrimorialSumBlock)] :=
  Module[{s = PrimorialRawFromState[state]},
    If[s === $Failed, $Failed, If[s === 0, 2, Denominator[s]]]
  ];

(* Standard primorial for comparison *)
StandardPrimorial[m_Integer] := Times @@ Prime @ Range @ PrimePi[m];

(* Direct test of the denominator theorem: the reduction factor is known a
   priori to be D/m#, so both divisions must come out exact. Returns the
   primorial when they do, and $Failed when they do not -- which is what makes
   this a test rather than a computation (it takes m# as given). *)
primorialByExactDivision[m_Integer] := Module[{parts, a, d, mp, e},
  {a, d} = PrimorialSumParts[m];
  mp = StandardPrimorial[m];
  If[m == 2, Return[2]];
  e = d/mp;
  If[!IntegerQ[e] || !IntegerQ[a/e], $Failed, mp]
];

(* Verification function *)
VerifyPrimorial[m_Integer, method_String : "Primorial0"] := Module[{computed, standard, match},
  standard = StandardPrimorial[m];
  computed = Switch[method,
    "Primorial0", Primorial0[m],
    "Sieve", PrimorialFromState[SieveState[m]],
    "Rational", Primorial0[m, Method -> "Rational"],
    "Integer", Primorial0[m, Method -> "Integer"],
    "Reduced", Primorial0[m, Method -> "Reduced"],
    "BinarySplit", Primorial0[m, Method -> "BinarySplit"],
    "State", PrimorialFromState[PrimorialState[m]],
    "Block", If[sumIndex[m] < 1, 2, PrimorialFromState[PrimorialSumBlock[{1, sumIndex[m]}]]],
    "ExactDivision", primorialByExactDivision[m],
    _, Return[$Failed]
  ];
  match = (computed === standard);
  Association[{
    "m" -> m,
    "Method" -> method,
    "Standard" -> standard,
    "Computed" -> computed,
    "Match" -> match
  }]
];

(* Batch verification across range *)
BatchVerifyPrimorial[mmax_Integer, method_String : "Primorial0"] := Module[{results},
  results = Table[VerifyPrimorial[m, method], {m, 2, mmax}];
  Association[{
    "Total tested" -> Length[results],
    "All match" -> AllTrue[results, #["Match"] &],
    "Failures" -> Select[results, !#["Match"] &],
    "Results" -> results
  }]
];

(* Compare all methods *)
CompareAllMethods[m_Integer] := Module[{standard, methods, results},
  standard = StandardPrimorial[m];
  methods = {"Primorial0", "Sieve", "Rational", "Integer", "Reduced", "BinarySplit",
             "State", "Block", "ExactDivision"};
  results = Association[# -> VerifyPrimorial[m, #] & /@ methods];
  Association[{
    "m" -> m,
    "Standard primorial" -> standard,
    "PrimePi[m]" -> PrimePi[m],
    "All methods match" -> AllTrue[Values[results], #["Match"] &],
    "Method results" -> results
  }]
];

(* Timing comparison across evaluation strategies. Note "Rational" is the
   legacy strategy and becomes very slow well before the others do. *)
PrimorialMethodTiming[m_Integer, methods_List : {"Rational", "Integer", "Reduced", "BinarySplit"}] :=
  Module[{reference, rows},
    reference = PrimorialRaw[m, Method -> "BinarySplit"];
    rows = Table[
      Module[{t, v},
        {t, v} = AbsoluteTiming[PrimorialRaw[m, Method -> method]];
        method -> Association[{"Time" -> t, "Match" -> (v === reference)}]
      ],
      {method, methods}];
    Association[{
      "m" -> m,
      "k" -> sumIndex[m],
      "AllMatch" -> AllTrue[Values[Association[rows]], #["Match"] &],
      "Timings" -> Association[rows]
    }]
  ];

End[];
EndPackage[];
