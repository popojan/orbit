(* ======================================================================
   Egypt tuple count across Calkin-Wilf involution orbits
   ======================================================================

   Setup: for p/q in (0,1), write y = p/(q-p) = 2^alpha A / 2^beta B
   with A, B odd coprime, min(alpha, beta) = 0.
   The pair {A, B} is the complete orbit invariant under <sigma, kappa>.

   Hypothesis tests:
   - H1: canonical (alpha=beta=0) minimizes tuple count
   - H1': tuple count is constant on orbit
   - H2: T_min is a function of {A, B}
   - TcondT1: T_min = 1 iff  B in <2> mod A  OR  A in <2> mod B
*)

<< Orbit`

tupleCount[q_Rational /; 0 < q < 1] := Length[RawFractionsSymbolic[q]]
tupleCount[_] := Undefined

(* Rational from canonical data *)
fromCan[aa_, bb_, alpha_, beta_] := (2^alpha * aa) / (2^alpha * aa + 2^beta * bb)

(* Tuple counts at bounded depth for orbit {A,B} *)
orbitCounts[aa_, bb_, maxD_] := Module[{pairs, cts},
  pairs = Flatten[Table[
    {{aa, bb, alpha, beta}, {bb, aa, alpha, beta}},
    {alpha, 0, maxD}, {beta, 0, maxD}], 2];
  (* Enforce min(alpha, beta) = 0 to avoid duplicates *)
  pairs = Select[pairs, #[[3]] == 0 || #[[4]] == 0 &];
  cts = {#, fromCan @@ #, tupleCount[fromCan @@ #]} & /@ pairs;
  DeleteDuplicatesBy[cts, #[[2]] &]
]

(* Is B in <2> mod A?  (equiv: 2^beta * B == 1 mod A has solution) *)
(* Equivalent to: multiplicative order of 2 mod A generates B^(-1). *)
inTwoPower[aa_, bb_] := Module[{ordA, k, cur},
  If[aa == 1, Return[True]];
  (* Compute if B is in <2> mod A *)
  cur = Mod[bb, aa];
  ordA = MultiplicativeOrder[2, aa];
  AnyTrue[Range[0, ordA - 1], Mod[2^#, aa] == cur &]
]

(* Can T=1 be reached in orbit {A,B}? *)
canReachT1[aa_, bb_] := Module[{bInvA, aInvB},
  If[aa == 1 || bb == 1, Return[True]];
  (* Need 2^beta*B ≡ 1 mod A, i.e., 2^beta ≡ B^(-1) mod A *)
  bInvA = PowerMod[bb, -1, aa];
  aInvB = PowerMod[aa, -1, bb];
  inTwoPower[aa, bInvA] || inTwoPower[bb, aInvB]
]

(* Minimum beta to reach T=1 from A-side (0 if canonical works, Infinity if unreachable) *)
(* Use Catch/Throw because Return does not exit Do/Module in Wolfram Language. *)
minBetaT1[aa_, bb_] := Module[{bInvA, ord},
  If[aa == 1, Return[0]];
  bInvA = PowerMod[bb, -1, aa];
  ord = MultiplicativeOrder[2, aa];
  Catch[
    Do[If[Mod[2^beta, aa] == bInvA, Throw[beta]], {beta, 0, ord - 1}];
    Infinity
  ]
]

Print["=========================================================="];
Print["PART 1: paper's I=15 example — two orbits"];
Print["=========================================================="];
Print["Orbit {1, 15}:"];
Do[Print["  ", row], {row, orbitCounts[1, 15, 3]}];
Print[""];
Print["Orbit {3, 5}:"];
Do[Print["  ", row], {row, orbitCounts[3, 5, 3]}];

Print["\n=========================================================="];
Print["PART 2: H1 test — does canonical minimize tuple count?"];
Print["=========================================================="];
results = {};
Do[
  If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb,
    Module[{samples, tcanon, tmin, minReps},
      samples = orbitCounts[aa, bb, 4];
      tcanon = tupleCount[fromCan[aa, bb, 0, 0]];
      tmin = Min[samples[[All, 3]]];
      minReps = Select[samples, #[[3]] == tmin &];
      AppendTo[results, {aa, bb, aa*bb, tcanon, tmin, tcanon - tmin,
                         Length[minReps], minReps[[1, 1]]}];
    ]
  ],
  {aa, 1, 15, 2}, {bb, 1, 25, 2}];
Print["Cols: {A, B, I=AB, T_canonical, T_min, gap, #reps_achieving_min, first_min_rep}"];
Do[Print["  ", r], {r, Select[results, #[[6]] > 0 &]}];

Print["\nNumber of orbits tested: ", Length[results]];
Print["Orbits where canonical fails to minimize: ",
  Length[Select[results, #[[6]] > 0 &]]];

Print["\n=========================================================="];
Print["PART 3: T_min distribution and canReachT1 test"];
Print["=========================================================="];
t1Table = {};
Do[
  If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb,
    Module[{samples, tmin, canT1, mbA, mbB},
      samples = orbitCounts[aa, bb, 6];  (* deeper for better T_min *)
      tmin = Min[samples[[All, 3]]];
      canT1 = canReachT1[aa, bb];
      mbA = minBetaT1[aa, bb];
      mbB = minBetaT1[bb, aa];
      AppendTo[t1Table, {aa, bb, aa*bb, tmin, canT1, mbA, mbB}];
    ]
  ],
  {aa, 1, 21, 2}, {bb, 1, 35, 2}];
Print["Cols: {A, B, I, T_min@depth6, canReachT1?, minBeta(A-side), minBeta(B-side)}"];
Do[Print["  ", r], {r, t1Table}];

(* Consistency check: canReachT1 iff T_min = 1 *)
Print["\n--- Consistency: canReachT1 agrees with T_min=1? ---"];
mismatches = Select[t1Table, (#[[4]] == 1) =!= #[[5]] &];
Print["Mismatches: ", Length[mismatches]];
If[Length[mismatches] > 0,
  Print["  ", #] & /@ mismatches,
  Print["  Theorem (T_min=1 iff canReachT1) confirmed on this sample."]
];

Print["\n=========================================================="];
Print["PART 4: Counterexample hunt — orbits with T_min > 1"];
Print["=========================================================="];
hardOrbits = Select[t1Table, #[[4]] > 1 &];
Print["Orbits {A,B} with T_min > 1 (no single-tuple rep in orbit):"];
Do[Print["  {", r[[1]], ",", r[[2]], "}  I=", r[[3]], "  T_min=", r[[4]]], {r, hardOrbits}];

Print["\n=========================================================="];
Print["PART 5: is T_min > 1 ⟺ 2 not generating both inverses?"];
Print["=========================================================="];
Module[{testCases = hardOrbits, orbA, orbB, ordA, ordB},
  Do[
    {orbA, orbB} = r[[1 ;; 2]];
    ordA = If[orbA == 1, 1, MultiplicativeOrder[2, orbA]];
    ordB = If[orbB == 1, 1, MultiplicativeOrder[2, orbB]];
    Print["  {", orbA, ",", orbB, "}: ord(2 mod ", orbA, ")=", ordA,
          ", ord(2 mod ", orbB, ")=", ordB,
          ", B^-1 mod A=", If[orbA==1, 0, PowerMod[orbB, -1, orbA]],
          ", A^-1 mod B=", If[orbB==1, 0, PowerMod[orbA, -1, orbB]]];,
    {r, testCases}
  ]
]
