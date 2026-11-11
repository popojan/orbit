(* ======================================================================
   Adversarial checks for the T_min = 1 conjecture
   ====================================================================== *)

<< Orbit`

tupleCount[q_Rational /; 0 < q < 1] := Length[RawFractionsSymbolic[q]]

canonicalData[q_Rational /; 0 < q < 1] := Module[{p, d, aVal, bVal},
  {p, d} = {Numerator[q], Denominator[q]};
  aVal = p / 2^IntegerExponent[p, 2];
  bVal = (d - p) / 2^IntegerExponent[d - p, 2];
  {aVal, bVal}
]

(* Predicate *)
t1Pred[aa_, bb_] := Module[{bInA, aInB, ordA, ordB},
  If[aa == 1 || bb == 1, Return[True]];
  ordA = MultiplicativeOrder[2, aa];
  ordB = MultiplicativeOrder[2, bb];
  bInA = MemberQ[Table[Mod[2^k, aa], {k, 0, ordA - 1}], Mod[bb, aa]];
  aInB = MemberQ[Table[Mod[2^k, bb], {k, 0, ordB - 1}], Mod[aa, bb]];
  bInA || aInB
]

Print["=========================================================="];
Print["ADVERSARIAL CHECK 1: Random-rational verification"];
Print["Does predicate correctly classify T_min=1 for RANDOM inputs?"];
Print["=========================================================="];
SeedRandom[42];
Module[{nTests = 200, mismatches = 0, agreement = 0, p, q, g, aVal, bVal,
        predT1, actualTmin, scanDepth = 15, samples, reps},
  Do[
    {p, q} = {RandomInteger[{1, 200}], RandomInteger[{2, 300}]};
    g = GCD[p, q];
    p = p/g; q = q/g;
    If[0 < p/q < 1,
      {aVal, bVal} = canonicalData[p/q];
      predT1 = t1Pred[aVal, bVal];
      (* Sample orbit at bounded depth to estimate T_min *)
      samples = Flatten[Table[
        {(2^alpha * aVal)/(2^alpha * aVal + 2^beta * bVal),
         (2^alpha * bVal)/(2^alpha * bVal + 2^beta * aVal)},
        {alpha, 0, scanDepth}, {beta, 0, scanDepth}]];
      reps = DeleteDuplicates[samples];
      actualTmin = Min[tupleCount /@ reps];
      If[(predT1 && actualTmin == 1) || (!predT1 && actualTmin >= 2),
        agreement++,
        mismatches++;
        Print["  MISMATCH: p/q=", p, "/", q, " {A,B}={", aVal, ",", bVal,
              "} predT1=", predT1, " actualTmin=", actualTmin]
      ];
    ],
    {nTests}];
  Print["  Agreement: ", agreement, "/", agreement + mismatches];
  Print["  Mismatches: ", mismatches];
]

Print["\n=========================================================="];
Print["ADVERSARIAL CHECK 2: Is predicate tautological?"];
Print["Verify by taking orbits where A, B are UNRELATED to 2-adic structure"];
Print["=========================================================="];
(* Random (A, B) coprime odd pairs, check predicate independently *)
SeedRandom[123];
Module[{trials = 30, aVal, bVal, predT1, witness, tW},
  Do[
    While[True,
      aVal = 2 RandomInteger[{1, 25}] + 1;
      bVal = 2 RandomInteger[{1, 25}] + 1;
      If[GCD[aVal, bVal] == 1 && aVal != bVal, Break[]];
    ];
    predT1 = t1Pred[aVal, bVal];
    If[predT1,
      (* Construct witness and verify T=1 *)
      Module[{beta, ord = MultiplicativeOrder[2, aVal],
              bInv = If[aVal == 1, 0, PowerMod[bVal, -1, aVal]]},
        beta = -1;
        Do[If[Mod[2^b, aVal] == bInv, beta = b; Break[]], {b, 0, ord - 1}];
        If[beta >= 0,
          witness = aVal / (aVal + 2^beta * bVal);
          tW = tupleCount[witness];
          Print["  A=", aVal, " B=", bVal, " predT1=", predT1,
                " β=", beta, " witness=", witness, " T=", tW];
        ];
      ];
    ];
    ,
    {trials}];
]

Print["\n=========================================================="];
Print["ADVERSARIAL CHECK 3: Is the load-bearing structure really"];
Print["the orbit, or just CF-divisibility?"];
Print["=========================================================="];
(* If the CF-divisibility pattern A | 2^β B - 1 is what matters,
   maybe we don't need the full orbit structure — maybe any CF with
   first coefficient matching this pattern does the same.
   Test: for a rational x with CF [0; a, b], check if {A,B} orbit
   contains another rational x' with different CF structure but same T. *)
Module[{samples = {}, aVal, bVal, x, cf, t},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3,
      aVal = aa; bVal = bb;
      (* Canonical rep *)
      x = aVal/(aVal + bVal);
      cf = ContinuedFraction[x];
      t = tupleCount[x];
      AppendTo[samples, {aVal, bVal, x, cf, t}];
    ],
    {aa, 3, 11, 2}, {bb, 3, 13, 2}];
  Print["Canonical reps and their CFs:"];
  Do[Print["  {A,B}={", s[[1]], ",", s[[2]], "} x=", s[[3]],
           " CF=", s[[4]], " T=", s[[5]]],
    {s, samples}];
]

Print["\n=========================================================="];
Print["ADVERSARIAL CHECK 4: What about T_min=2 structure?"];
Print["Does a similar predicate characterize T_min=2?"];
Print["=========================================================="];
(* For each hard orbit, investigate how T=2 is achieved. *)
Module[{hard, samples, twoReps, x, cf, aVal, bVal},
  hard = {{7, 17}, {7, 31}, {7, 33}, {17, 23}, {17, 31}, {21, 31}};
  Print["T=2 witnesses for hard orbits:"];
  Do[
    {aVal, bVal} = pair;
    samples = Flatten[Table[
      (2^alpha * #[[1]])/(2^alpha * #[[1]] + 2^beta * #[[2]]) & /@
      {{aVal, bVal}, {bVal, aVal}},
      {alpha, 0, 15}, {beta, 0, 15}]];
    samples = DeleteDuplicates[samples];
    twoReps = Select[samples, tupleCount[#] == 2 &];
    (* Show first 3 *)
    Print["  {", aVal, ",", bVal, "}: 3 T=2 witnesses:"];
    Do[
      x = w;
      cf = ContinuedFraction[x];
      Print["    x=", x, " CF=", cf, " T=", tupleCount[x]],
      {w, Take[twoReps, Min[3, Length[twoReps]]]}
    ];
    ,
    {pair, hard}];
]

Print["\n=========================================================="];
Print["ADVERSARIAL CHECK 5: Proof sketch of forward direction"];
Print["=========================================================="];
Print["Claim: If A | 2^β·B - 1, then x = A/(A + 2^β·B) has T=1."];
Print[""];
Print["Proof: Let 2^β·B - 1 = k·A for some k >= 0. Then"];
Print["  x = A/(A + k·A + 1) = A/(A(k+1) + 1)"];
Print["Continued fraction of x = A/(A(k+1)+1):"];
Print["  A(k+1)+1 = A(k+1) · 1 + 1 ⟹ quotient = k+1"];
Print["  Wait, x < 1, so CF starts [0; floor((A(k+1)+1)/A), ...]"];
Print[""];
Print["Compute by direct Mathematica:"];
Module[{aVals = {3, 5, 7, 9}, bVals = {5, 7, 11, 23}, x, cf, tVal},
  Do[
    If[GCD[av, bv] == 1,
      Module[{ordA = MultiplicativeOrder[2, av], bInv = PowerMod[bv, -1, av], beta = -1},
        Do[If[Mod[2^b, av] == bInv, beta = b; Break[]], {b, 0, ordA - 1}];
        If[beta >= 0,
          x = av / (av + 2^beta * bv);
          cf = ContinuedFraction[x];
          tVal = tupleCount[x];
          Print["  A=", av, " B=", bv, " β=", beta, " x=", x,
                " CF=", cf, " T=", tVal];
        ];
      ]
    ],
    {av, aVals}, {bv, bVals}];
]

Print["\n=========================================================="];
Print["ADVERSARIAL CHECK 6: Extension to ι (full CW group)"];
Print["=========================================================="];
Print["ι: x ↦ 1/x. On (0,1), ι maps to (1,∞) — out of Egypt domain."];
Print["But ⟨σ,κ,ι⟩ acts transitively on Q+. Restricted to (0,1):"];
Print["  the ι-extension effectively unions ⟨σ,κ⟩-orbits."];
Print[""];
Print["For hard orbit {7,17}, try ι-image and re-orbit:"];
Module[{origP = 7, origQ = 24, iotaP, iotaQ, iotaRational},
  (* Canonical rep 7/24 from {7, 17} orbit: (A=7, B=17, α=β=0): 7/(7+17)=7/24 *)
  Print["  Canonical 7/24: {A,B} = ", canonicalData[7/24]];
  (* ι(7/24) = 24/7, out of domain. Take fractional part: 24/7 = 3 + 3/7. Frac = 3/7. *)
  (* {A,B} of 3/7: p=3, q-p=4. Odd parts: A=3, B=1. So {A,B}={1,3} → T=1 always. *)
  Print["  ι(7/24) = 24/7 → frac = 3/7, {A,B} = ", canonicalData[3/7]];
  (* This lands in a DIFFERENT orbit. So ι is an orbit-changing operator when
     combined with fractional-part reduction. *)
]
