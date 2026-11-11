BeginTestSection["MoebiusInvolutions"]

(* ============================================ *)
(* INVOLUTION PROPERTY: f(f(x)) = x             *)
(* ============================================ *)

VerificationTest[
  MoebiusSigma[MoebiusSigma[3/7]],
  3/7,
  TestID -> "Sigma-involution"
]

VerificationTest[
  MoebiusKappa[MoebiusKappa[3/7]],
  3/7,
  TestID -> "Kappa-involution"
]

VerificationTest[
  MoebiusIota[MoebiusIota[3/7]],
  3/7,
  TestID -> "Iota-involution"
]

(* ============================================ *)
(* INVARIANT PRESERVED                          *)
(* ============================================ *)

VerificationTest[
  OrbitInvariant[MoebiusSigma[3/7]],
  OrbitInvariant[3/7],
  TestID -> "Invariant-preserved-sigma"
]

VerificationTest[
  OrbitInvariant[MoebiusKappa[3/7]],
  OrbitInvariant[3/7],
  TestID -> "Invariant-preserved-kappa"
]

(* ============================================ *)
(* SAME ORBIT                                   *)
(* ============================================ *)

VerificationTest[
  SameOrbit[3/7, MoebiusSigma[3/7]],
  True,
  TestID -> "SameOrbit-sigma-related"
]

VerificationTest[
  SameOrbit[1/3, 2/7],
  False,
  TestID -> "SameOrbit-different"
]

(* ============================================ *)
(* CANONICAL REPRESENTATIVE                     *)
(* ============================================ *)

VerificationTest[
  Module[{can = CanonicalRep[3/7]},
    0 < can < 1
  ],
  True,
  TestID -> "CanonicalRep-valid"
]

(* ============================================ *)
(* PATH FINDING                                 *)
(* ============================================ *)

VerificationTest[
  Module[{q1 = 3/7, q2 = MoebiusSigma[MoebiusKappa[3/7]],
          path, result},
    path = OrbitPath[q1, q2];
    result = Fold[
      Switch[#2,
        "σ", MoebiusSigma[#1],
        "κ", MoebiusKappa[#1],
        "ι", MoebiusIota[#1]
      ] &, q1, path];
    result === q2
  ],
  True,
  TestID -> "OrbitPath-reaches-target"
]

(* ============================================ *)
(* UTILITY                                      *)
(* ============================================ *)

VerificationTest[
  OddPart[24],
  3,
  TestID -> "OddPart-24"
]

(* ============================================ *)
(* T=1 WITNESS (theorem-based, session 2026-04-19) *)
(* ============================================ *)

(* Paper example {3,5} — canonical 3/8 has T=2, but T=1 reachable. *)
VerificationTest[
  Length[RawFractionsSymbolic[OrbitT1Witness[3/8]]],
  1,
  TestID -> "OrbitT1Witness-easy-3-5"
]

(* Same orbit check: witness must be in same orbit as input. *)
VerificationTest[
  SameOrbit[3/8, OrbitT1Witness[3/8]],
  True,
  TestID -> "OrbitT1Witness-sameorbit"
]

(* Hard orbit {7,17} — no T=1 witness exists. *)
VerificationTest[
  MissingQ[OrbitT1Witness[7/24]],
  True,
  TestID -> "OrbitT1Witness-hard-7-17"
]

(* Unit-fraction orbit ({1,3}) — witness exists. *)
VerificationTest[
  Length[RawFractionsSymbolic[OrbitT1Witness[1/7]]],
  1,
  TestID -> "OrbitT1Witness-unit-1-7"
]

(* Large-β case: {19,21} needs β=17 giving denom 2752531. *)
VerificationTest[
  Length[RawFractionsSymbolic[OrbitT1Witness[19/40]]],
  1,
  TestID -> "OrbitT1Witness-large-beta-19-21"
]

(* MinimalEgyptianRep now finds T=1 where BFS alone failed. *)
VerificationTest[
  Length[MinimalEgyptianRep[19/40, Method -> "Raw"][[1]]],
  1,
  TestID -> "MinimalEgyptianRep-uses-theorem-witness"
]

(* MinimalEgyptianRep's toMinimal ∘ toOriginal identity round-trip. *)
VerificationTest[
  Module[{triple, toMin, toOrig, witness},
    triple = MinimalEgyptianRep[19/40, Method -> "Raw"];
    toMin = triple[[2]]; toOrig = triple[[3]];
    witness = toMin[19/40];
    toOrig[witness]
  ],
  19/40,
  TestID -> "MinimalEgyptianRep-roundtrip-gap-case"
]

(* Hard orbit falls back to BFS, returns T=2. *)
VerificationTest[
  Length[MinimalEgyptianRep[7/24, Method -> "Raw"][[1]]],
  2,
  TestID -> "MinimalEgyptianRep-hard-orbit-fallback"
]

(* --- Exact orbit minimum (coset criterion, session 2026-11-11) --- *)

tupleCount[x_] := Length[RawFractionsSymbolic[x]]

(* Agrees with the T = 1 characterization on a grid of signatures. *)
VerificationTest[
  And @@ Flatten@Table[
    If[CoprimeQ[a, b],
      (tupleCount[OrbitMinimalWitness[a/(a + b)]] == 1) === !MissingQ[OrbitT1Witness[a/(a + b)]],
      True],
    {a, 3, 41, 2}, {b, a + 2, 41, 2}],
  True,
  TestID -> "OrbitMinimalWitness-agrees-with-T1-theorem"
]

(* Witness stays in the orbit. *)
VerificationTest[
  And @@ (SameOrbit[#, OrbitMinimalWitness[#]] & /@ {3/8, 7/24, 73/278, 19/40, 610/987}),
  True,
  TestID -> "OrbitMinimalWitness-sameorbit"
]

(* "T_min <= 2 always" is false: the eight orbits with A < B <= 300 and T_min = 3. *)
VerificationTest[
  tupleCount[OrbitMinimalWitness[#[[1]]/Total[#]]] & /@
    {{73, 205}, {105, 127}, {127, 205}, {127, 219}, {165, 257}, {165, 259}, {205, 241}, {219, 257}},
  ConstantArray[3, 8],
  TestID -> "OrbitMinimalWitness-counterexamples-Tmin-3"
]

(* Mersenne law: signature {2^a - 1, 2^b - 1} has T_min = Ceiling[l(a/b)/2]. *)
VerificationTest[
  And @@ Flatten@Table[
    If[CoprimeQ[a, b],
      tupleCount[OrbitMinimalWitness[(2^a - 1)/(2^a + 2^b - 2)]] ==
        Ceiling[(Length[ContinuedFraction[a/b]] - 1)/2],
      True],
    {a, 2, 13}, {b, a + 1, 14}],
  True,
  TestID -> "OrbitMinimalWitness-Mersenne-law"
]

VerificationTest[
  tupleCount[OrbitMinimalWitness[(2^21 - 1)/(2^21 + 2^34 - 2)]],
  4,
  TestID -> "OrbitMinimalWitness-Mersenne-21-34"
]

(* April's Fibonacci witnesses. *)
VerificationTest[
  {OrbitMinimalWitness[610/987], OrbitMinimalWitness[75025/121393]},
  {305/24433, 1449/80557480347049},
  TestID -> "OrbitMinimalWitness-Fibonacci-witnesses"
]

(* MinimalEgyptianRep reaches the true minimum beyond the BFS horizon, and round-trips. *)
VerificationTest[
  Module[{egypt, toMin, toOrig},
    {egypt, toMin, toOrig} = MinimalEgyptianRep[75025/121393, Method -> "Raw"];
    {Length[egypt], toOrig[toMin[75025/121393]]}
  ],
  {2, 75025/121393},
  TestID -> "MinimalEgyptianRep-exact-minimum-F25"
]

VerificationTest[
  Length[MinimalEgyptianRep[73/278, Method -> "Raw"][[1]]],
  3,
  TestID -> "MinimalEgyptianRep-counterexample-73-278"
]

VerificationTest[
  OrbitMinimalWitness[3/8, "MaxOrder" -> 3],
  Missing["OrderTooLarge"],
  TestID -> "OrbitMinimalWitness-MaxOrder"
]

EndTestSection[]
