(* ======================================================================
   v4: direct witness construction for ALL random rationals
   Replaces sampling-based Check 1.
   ====================================================================== *)

<< Orbit`

tupleCount[q_Rational /; 0 < q < 1] := Length[RawFractionsSymbolic[q]]

canonicalData[q_Rational /; 0 < q < 1] := Module[{p, d, aVal, bVal},
  {p, d} = {Numerator[q], Denominator[q]};
  aVal = p / 2^IntegerExponent[p, 2];
  bVal = (d - p) / 2^IntegerExponent[d - p, 2];
  {aVal, bVal}
]

(* Try construct T=1 witness from A-side or B-side; return T of witness *)
constructAndVerify[aa_, bb_] := Module[{tryOne, witA, witB, tA, tB},
  tryOne[xx_, yy_] := Module[{ord, yInv, found},
    If[xx == 1, Return[{0, 1/(1 + yy)}]];
    yInv = PowerMod[yy, -1, xx];
    ord = MultiplicativeOrder[2, xx];
    found = Catch[
      Do[If[Mod[2^k, xx] == yInv, Throw[k]], {k, 0, ord - 1}];
      Infinity
    ];
    If[found === Infinity, {Infinity, Null},
       {found, xx / (xx + 2^found * yy)}]
  ];
  witA = tryOne[aa, bb];
  witB = tryOne[bb, aa];
  tA = If[witA[[2]] === Null, Infinity, tupleCount[witA[[2]]]];
  tB = If[witB[[2]] === Null, Infinity, tupleCount[witB[[2]]]];
  {witA, witB, tA, tB}
]

t1Pred[aa_, bb_] := Module[{bInA, aInB, ordA, ordB},
  If[aa == 1 || bb == 1, Return[True]];
  ordA = MultiplicativeOrder[2, aa];
  ordB = MultiplicativeOrder[2, bb];
  bInA = MemberQ[Table[Mod[2^k, aa], {k, 0, ordA - 1}], Mod[bb, aa]];
  aInB = MemberQ[Table[Mod[2^k, bb], {k, 0, ordB - 1}], Mod[aa, bb]];
  bInA || aInB
]

Print["=========================================================="];
Print["RIGOROUS TEST: predicate vs. directly-constructed witness"];
Print["=========================================================="];
SeedRandom[42];
Module[{nTests = 300, ok = 0, fail = 0, p, q, g, aVal, bVal, predT1,
        witResult, minT, witA, witB, tA, tB},
  Do[
    {p, q} = {RandomInteger[{1, 500}], RandomInteger[{2, 1000}]};
    g = GCD[p, q];
    p = p/g; q = q/g;
    If[0 < p/q < 1,
      {aVal, bVal} = canonicalData[p/q];
      predT1 = t1Pred[aVal, bVal];
      {witA, witB, tA, tB} = constructAndVerify[aVal, bVal];
      minT = Min[tA, tB];
      If[predT1,
        (* predicate True → some witness should give T=1 *)
        If[minT == 1, ok++, fail++;
          Print["  FAIL: {A,B}={", aVal, ",", bVal, "} predT1=True minT=", minT]
        ],
        (* predicate False → no witness exists *)
        If[minT === Infinity, ok++, fail++;
          Print["  FAIL: {A,B}={", aVal, ",", bVal, "} predT1=False witT=", minT]
        ]
      ];
    ],
    {nTests}];
  Print["  Pass: ", ok, "/", ok + fail];
  Print["  Fail: ", fail];
]

Print["\n=========================================================="];
Print["T=2 WITNESSES for hard orbits — structure?"];
Print["=========================================================="];
Module[{hardOrbits = {}, scanDepth = 25},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3,
      If[!t1Pred[aa, bb], AppendTo[hardOrbits, {aa, bb}]]
    ],
    {aa, 3, 35, 2}, {bb, 3, 45, 2}];
  Print["Hard orbits in range: ", hardOrbits];

  (* For each hard orbit, find CF-length-3 and CF-length-4 reps with T=2 *)
  Do[
    Module[{aa, bb, samples, len3Reps, len4Reps, minBeta3, minBeta4},
      {aa, bb} = pair;
      samples = Flatten[Table[
        Module[{xa = (2^alpha * aa)/(2^alpha * aa + 2^beta * bb),
                xb = (2^alpha * bb)/(2^alpha * bb + 2^beta * aa)},
          {{xa, alpha, beta, "A-side"}, {xb, alpha, beta, "B-side"}}],
        {alpha, 0, scanDepth}, {beta, 0, scanDepth}], 2];
      samples = DeleteDuplicatesBy[samples, #[[1]] &];
      len3Reps = Select[samples, Length[ContinuedFraction[#[[1]]]] == 3 &];
      len4Reps = Select[samples, Length[ContinuedFraction[#[[1]]]] == 4 &];
      minBeta3 = If[Length[len3Reps] > 0,
        MinimalBy[len3Reps, #[[3]] &][[1]], Null];
      minBeta4 = If[Length[len4Reps] > 0,
        MinimalBy[len4Reps, #[[3]] &][[1]], Null];
      Print["  {", aa, ",", bb, "}: minBeta CF-len-3 = ",
            If[minBeta3 === Null, "none", minBeta3],
            ", minBeta CF-len-4 = ",
            If[minBeta4 === Null, "none", minBeta4]];
    ],
    {pair, Take[hardOrbits, Min[8, Length[hardOrbits]]]}];
]

Print["\n=========================================================="];
Print["SANITY: Is the predicate just a statement about 2 being a"];
Print["primitive root? Test: for A with 2 as primitive root, no hard orbit."];
Print["=========================================================="];
Module[{primitiveAs, nonPrimitiveAs, maxA = 50, hard, soft, total},
  primitiveAs = Select[Range[3, maxA, 2],
    GCD[2, #] == 1 && MultiplicativeOrder[2, #] == CarmichaelLambda[#] &];
  nonPrimitiveAs = Select[Range[3, maxA, 2],
    GCD[2, #] == 1 && MultiplicativeOrder[2, #] < CarmichaelLambda[#] &];
  Print["A in [3..", maxA, "] where 2 generates (Z/A)* (full Lambda order):"];
  Print["  ", primitiveAs];
  Print["A where 2 has SMALLER order than Lambda(A):"];
  Print["  ", nonPrimitiveAs];

  Print[""];
  Print["Claim: no hard orbit has A (or B) in 'primitive' set."];
  Print["Counter-test: find any hard orbit {X, Y} with X in primitiveAs:"];
  total = 0; hard = 0;
  Do[
    If[OddQ[aa] && OddQ[bb] && GCD[aa, bb] == 1 && aa != bb,
      total++;
      If[!t1Pred[aa, bb],
        hard++;
        If[MemberQ[primitiveAs, aa] || MemberQ[primitiveAs, bb],
          Print["  VIOLATION: {A,B}=", {aa, bb}, " is hard, but ",
                If[MemberQ[primitiveAs, aa], aa, bb], " is 'primitive'"]]]
    ],
    {aa, 3, maxA, 2}, {bb, 3, maxA, 2}];
  Print["  Total orbits checked: ", total, ", hard: ", hard];
  Print["  If no VIOLATION above: claim confirmed."];
]

Print["\n=========================================================="];
Print["GENERALIZATION: T_min=2 characterization attempt"];
Print["=========================================================="];
Print["Hypothesis: if T_min > 1 (hard orbit), T_min = 2 ALWAYS (never 3+)."];
Print[""];
Module[{hardOrbits, exhaustDepth = 30, unconfirmed = 0},
  hardOrbits = {};
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3 && aa <= 30 && bb <= 50,
      If[!t1Pred[aa, bb], AppendTo[hardOrbits, {aa, bb}]]
    ],
    {aa, 3, 30, 2}, {bb, 3, 50, 2}];
  Print["Testing ", Length[hardOrbits], " hard orbits for T_min = 2..."];
  Do[
    Module[{aa, bb, samples, mint},
      {aa, bb} = pair;
      samples = Flatten[Table[
        {(2^alpha * aa)/(2^alpha * aa + 2^beta * bb),
         (2^alpha * bb)/(2^alpha * bb + 2^beta * aa)},
        {alpha, 0, exhaustDepth}, {beta, 0, exhaustDepth}]];
      samples = DeleteDuplicates[samples];
      mint = Min[tupleCount /@ samples];
      If[mint != 2, unconfirmed++;
        Print["  NOT T=2: {", aa, ",", bb, "} observed T_min = ", mint]]
    ],
    {pair, hardOrbits}];
  Print["Hard orbits where T_min != 2: ", unconfirmed, "/", Length[hardOrbits]];
  If[unconfirmed == 0, Print["  HYPOTHESIS confirmed in range."]];
]
