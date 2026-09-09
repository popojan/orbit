BeginTestSection["Primorials"]

(* ============================================ *)
(* Primorial0: edge cases and built-in checks   *)
(* ============================================ *)

VerificationTest[
  Primorial0[2],
  2,
  TestID -> "Primorial0-m2-edge"
]

VerificationTest[
  Primorial0[3],
  Times @@ Prime @ Range @ PrimePi[3],
  TestID -> "Primorial0-m3-vs-builtin"
]

VerificationTest[
  Primorial0[7],
  210,
  TestID -> "Primorial0-m7-vs-builtin"
]

VerificationTest[
  Primorial0[13],
  Times @@ Prime @ Range @ PrimePi[13],
  TestID -> "Primorial0-m13-vs-builtin"
]

(* ============================================ *)
(* Sieve method                                 *)
(* ============================================ *)

VerificationTest[
  PrimorialFromState[SieveState[7]],
  210,
  TestID -> "Sieve-m7-vs-builtin"
]

VerificationTest[
  PrimorialFromState[SieveState[11]],
  Times @@ Prime @ Range @ PrimePi[11],
  TestID -> "Sieve-m11-vs-builtin"
]

(* ============================================ *)
(* Cross-method consistency                     *)
(* ============================================ *)

VerificationTest[
  Primorial0[11],
  PrimorialFromState[SieveState[11]],
  TestID -> "Primorial0-vs-Sieve-m11"
]

(* ============================================ *)
(* Batch verification                           *)
(* ============================================ *)

VerificationTest[
  BatchVerifyPrimorial[20]["All match"],
  True,
  TestID -> "BatchVerify-to-20"
]

(* ============================================ *)
(* Fast evaluation strategies                   *)
(* ============================================ *)

(* All strategies must be bit-identical to the legacy rational sum. *)
VerificationTest[
  Table[PrimorialRaw[m, Method -> "Integer"], {m, 2, 40}],
  Table[PrimorialRaw[m, Method -> "Rational"], {m, 2, 40}],
  TestID -> "Method-Integer-matches-Rational"
]

VerificationTest[
  Table[PrimorialRaw[m, Method -> "BinarySplit"], {m, 2, 40}],
  Table[PrimorialRaw[m, Method -> "Rational"], {m, 2, 40}],
  TestID -> "Method-BinarySplit-matches-Rational"
]

VerificationTest[
  PrimorialRaw[201, Method -> "BinarySplit"],
  PrimorialRaw[201, Method -> "Integer"],
  TestID -> "Method-BinarySplit-matches-Integer-m201"
]

(* Automatic must agree with the explicit strategies. *)
VerificationTest[
  Table[PrimorialRaw[m], {m, 2, 40}],
  Table[PrimorialRaw[m, Method -> "Rational"], {m, 2, 40}],
  TestID -> "Method-Automatic-matches-Rational"
]

VerificationTest[
  PrimorialSumParts[13, Method -> "Integer"],
  PrimorialSumParts[13, Method -> "BinarySplit"],
  TestID -> "SumParts-strategies-agree"
]

(* ============================================ *)
(* Unreduced pair: closed-form denominator      *)
(* ============================================ *)

(* D_k = 2 Product[2j+1, {j, 1, k}], k = Floor[(m-1)/2] *)
VerificationTest[
  Table[Last[PrimorialSumParts[m]], {m, 2, 30}],
  Table[2 Product[2 j + 1, {j, 1, Floor[(m - 1)/2]}], {m, 2, 30}],
  TestID -> "SumParts-denominator-closed-form"
]

(* A/D must reproduce the rational sum without any reduction assumption *)
VerificationTest[
  Table[Divide @@ PrimorialSumParts[m], {m, 2, 30}],
  Table[PrimorialRaw[m, Method -> "Rational"], {m, 2, 30}],
  TestID -> "SumParts-quotient-is-the-sum"
]

(* Worked example from the paper: S_6 = 695971/30030 over m# = 13# *)
VerificationTest[
  PrimorialSumParts[13],
  {6263739, 270270},
  TestID -> "SumParts-paper-example-m13"
]

(* ============================================ *)
(* The denominator theorem as an exact division *)
(* ============================================ *)

(* gcd(A, D) = D/m# is the content of Theorem thm:main; if it holds, both
   divisions are exact.  This is a direct numerical test of the theorem. *)
VerificationTest[
  BatchVerifyPrimorial[60, "ExactDivision"]["All match"],
  True,
  TestID -> "ExactDivision-theorem-to-60"
]

VerificationTest[
  Table[
    Module[{a, d, mp},
      {a, d} = PrimorialSumParts[m];
      mp = Times @@ Prime @ Range @ PrimePi[m];
      GCD[a, d] === d/mp],
    {m, 3, 60}],
  Table[True, {m, 3, 60}],
  TestID -> "GCD-equals-D-over-primorial"
]

VerificationTest[
  BatchVerifyPrimorial[40, "BinarySplit"]["All match"],
  True,
  TestID -> "BatchVerify-BinarySplit-to-40"
]

(* ============================================ *)
(* Reduced strategy                             *)
(* ============================================ *)

VerificationTest[
  Table[PrimorialRaw[m, Method -> "Reduced"], {m, 2, 40}],
  Table[PrimorialRaw[m, Method -> "Rational"], {m, 2, 40}],
  TestID -> "Method-Reduced-matches-Rational"
]

VerificationTest[
  PrimorialRaw[401, Method -> "Reduced"],
  PrimorialRaw[401, Method -> "BinarySplit"],
  TestID -> "Method-Reduced-matches-BinarySplit-m401"
]

(* The reduced pair is already in lowest terms: no gcd is ever needed. *)
VerificationTest[
  Table[
    Module[{s = PrimorialRaw[m, Method -> "Reduced"]},
      Denominator[s] === Times @@ Prime @ Range @ PrimePi[m]],
    {m, 3, 60}],
  Table[True, {m, 3, 60}],
  TestID -> "Reduced-denominator-is-primorial"
]

VerificationTest[
  BatchVerifyPrimorial[40, "Reduced"]["All match"],
  True,
  TestID -> "BatchVerify-Reduced-to-40"
]

(* ============================================ *)
(* Resumable state: linear strategies           *)
(* ============================================ *)

(* Stepping k times from the initial state must equal the direct computation. *)
VerificationTest[
  PrimorialRawFromState[PrimorialState[41]],
  PrimorialRaw[41, Method -> "Rational"],
  TestID -> "State-Integer-matches-direct"
]

VerificationTest[
  PrimorialRawFromState[PrimorialState[41, Method -> "Reduced"]],
  PrimorialRaw[41, Method -> "Rational"],
  TestID -> "State-Reduced-matches-direct"
]

(* Explicit hand-stepping == Nest, i.e. the state really is resumable. *)
VerificationTest[
  Nest[RecurseState, Nest[RecurseState, PrimorialState[], 7], 6],
  PrimorialState[27],
  TestID -> "State-resume-from-checkpoint"
]

VerificationTest[
  Nest[RecurseState, Nest[RecurseState, PrimorialState[Method -> "Reduced"], 9], 11],
  PrimorialState[41, Method -> "Reduced"],
  TestID -> "State-Reduced-resume-from-checkpoint"
]

(* The step counter and the partial sums along the way. *)
VerificationTest[
  Through[{Length, (#[[-1]][[1]]["n"]) &}[PrimorialStateList[27]]],
  {14, 13},
  TestID -> "StateList-length-and-final-step"
]

VerificationTest[
  PrimorialRawFromState /@ Rest[PrimorialStateList[15]],
  Table[PrimorialRaw[2 j + 1, Method -> "Rational"], {j, 1, 7}],
  TestID -> "StateList-partial-sums"
]

VerificationTest[
  PrimorialFromState[PrimorialState[13]],
  30030,
  TestID -> "State-PrimorialFromState-m13"
]

(* The unreduced state carries exactly the pair of PrimorialSumParts. *)
VerificationTest[
  Module[{s = PrimorialState[13][[1]]}, {s["Numerator"], s["Denominator"]}],
  PrimorialSumParts[13],
  TestID -> "State-Integer-carries-unreduced-pair"
]

(* ============================================ *)
(* Resumable blocks: binary splitting           *)
(* ============================================ *)

VerificationTest[
  PrimorialSumParts[PrimorialSumBlock[{1, 6}]],
  PrimorialSumParts[13],
  TestID -> "Block-1-to-k-matches-SumParts"
]

(* Continuation by joining a later range, rather than by stepping. *)
VerificationTest[
  PrimorialSumJoin[PrimorialSumBlock[{1, 6}], PrimorialSumBlock[{7, 20}]],
  PrimorialSumBlock[{1, 20}],
  TestID -> "Block-join-continues-the-range"
]

(* Associativity: any cut point, in any grouping, gives the same block. *)
VerificationTest[
  PrimorialSumJoin[
    PrimorialSumJoin[PrimorialSumBlock[{1, 4}], PrimorialSumBlock[{5, 9}]],
    PrimorialSumBlock[{10, 17}]],
  PrimorialSumJoin[
    PrimorialSumBlock[{1, 4}],
    PrimorialSumJoin[PrimorialSumBlock[{5, 9}], PrimorialSumBlock[{10, 17}]]],
  TestID -> "Block-join-is-associative"
]

VerificationTest[
  PrimorialSumJoin @@ (PrimorialSumBlock /@ {{1, 3}, {4, 4}, {5, 11}, {12, 20}}),
  PrimorialSumBlock[{1, 20}],
  TestID -> "Block-join-variadic-arbitrary-cuts"
]

VerificationTest[
  PrimorialFromState[PrimorialSumBlock[{1, 6}]],
  30030,
  TestID -> "Block-PrimorialFromState-m13"
]

(* Non-adjacent ranges must be refused, not silently merged. *)
VerificationTest[
  PrimorialSumJoin[PrimorialSumBlock[{1, 5}], PrimorialSumBlock[{7, 9}]],
  $Failed,
  {PrimorialSumJoin::adj},
  TestID -> "Block-join-rejects-nonadjacent"
]

(* A block not starting at 1 is a partial summary, not a sum. *)
VerificationTest[
  PrimorialRawFromState[PrimorialSumBlock[{5, 9}]],
  $Failed,
  {PrimorialSumBlock::base},
  TestID -> "Block-rejects-non-initial-range"
]

(* All four routes to the primorial agree. *)
VerificationTest[
  BatchVerifyPrimorial[30, "Block"]["All match"] &&
    BatchVerifyPrimorial[30, "State"]["All match"],
  True,
  TestID -> "BatchVerify-State-and-Block-to-30"
]

(* ============================================ *)
(* Timing helper                                *)
(* ============================================ *)

VerificationTest[
  PrimorialMethodTiming[301]["AllMatch"],
  True,
  TestID -> "MethodTiming-all-agree-m301"
]

EndTestSection[]
