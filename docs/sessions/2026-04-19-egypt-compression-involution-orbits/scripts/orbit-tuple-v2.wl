(* ======================================================================
   v2: direct witness construction + exhaustive T_min verification
   ====================================================================== *)

<< Orbit`

tupleCount[q_Rational /; 0 < q < 1] := Length[RawFractionsSymbolic[q]]

fromCan[aa_, bb_, alpha_, beta_] := (2^alpha * aa) / (2^alpha * aa + 2^beta * bb)

(* Find minimum beta such that 2^beta * bb ≡ 1 mod aa.
   Returns {beta, witnessRational} or {Infinity, Null} if unreachable. *)
findT1Witness[aa_, bb_] := Module[{bInvA, ord, found},
  If[aa == 1,
    (* x = 1/(1+B): already T=1 *)
    Return[{0, 1/(1 + bb)}]
  ];
  bInvA = PowerMod[bb, -1, aa];
  ord = MultiplicativeOrder[2, aa];
  found = Catch[
    Do[If[Mod[2^beta, aa] == bInvA, Throw[beta]], {beta, 0, ord - 1}];
    Infinity
  ];
  If[found === Infinity, {Infinity, Null}, {found, fromCan[aa, bb, 0, found]}]
]

(* Best T=1 witness across (A,B) and (B,A) ordering *)
bestT1Witness[aa_, bb_] := Module[{wA, wB},
  wA = findT1Witness[aa, bb];       (* x = A/(A + 2^β B), need 2^β B ≡ 1 mod A *)
  wB = findT1Witness[bb, aa];       (* x = B/(B + 2^β A), need 2^β A ≡ 1 mod B *)
  {wA, wB}
]

(* Theoretical predicate *)
t1Predicate[aa_, bb_] :=
  (aa == 1) || (bb == 1) ||
  MemberQ[Table[Mod[2^k, aa], {k, 0, MultiplicativeOrder[2, aa] - 1}], Mod[PowerMod[bb, -1, aa], aa]] ||
  MemberQ[Table[Mod[2^k, bb], {k, 0, MultiplicativeOrder[2, bb] - 1}], Mod[PowerMod[aa, -1, bb], bb]]

(* Equivalent: bb ∈ <2> mod aa  OR  aa ∈ <2> mod bb *)
t1PredicateV2[aa_, bb_] := Module[{bInA, aInB},
  If[aa == 1 || bb == 1, Return[True]];
  bInA = MemberQ[Table[Mod[2^k, aa], {k, 0, MultiplicativeOrder[2, aa] - 1}], Mod[bb, aa]];
  aInB = MemberQ[Table[Mod[2^k, bb], {k, 0, MultiplicativeOrder[2, bb] - 1}], Mod[aa, bb]];
  bInA || aInB
]

Print["=========================================================="];
Print["PART A: verify T=1 witness construction for each orbit"];
Print["=========================================================="];
Print[" A   B   I    predicateT1  betaA  T(witA)  betaB  T(witB)"];
Print["------------------------------------------------------"];
Module[{wA, wB, tA, tB, ok, count = 0, failCount = 0},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb,
      {wA, wB} = bestT1Witness[aa, bb];
      tA = If[wA[[2]] === Null, "-", tupleCount[wA[[2]]]];
      tB = If[wB[[2]] === Null, "-", tupleCount[wB[[2]]]];
      ok = t1PredicateV2[aa, bb];
      (* Check consistency: if predicate true, at least one witness has T=1 *)
      count++;
      Module[{oneWorked =
        (tA =!= "-" && tA == 1) || (tB =!= "-" && tB == 1)},
        If[ok =!= oneWorked, failCount++;
          Print["  MISMATCH: ", {aa, bb, "pred=", ok, "witA=", wA, "T=", tA, "witB=", wB, "T=", tB}]
        ];
      ];
      Print[StringJoin @@ ToString /@
        {PaddedForm[aa, 3], PaddedForm[bb, 4], PaddedForm[aa*bb, 5],
         "    ", ok, "       ",
         PaddedForm[wA[[1]], 3], "    ", tA,
         "       ", PaddedForm[wB[[1]], 3], "    ", tB}];
    ],
    {aa, 1, 21, 2}, {bb, 1, 35, 2}];
  Print[""];
  Print["Total orbits: ", count, ", predicate mismatches: ", failCount];
]

Print["\n=========================================================="];
Print["PART B: orbits with NO T=1 witness — verify T_min = 2"];
Print["=========================================================="];
Module[{hard = {}, bigSample, minT, scanDepth = 20},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3 && bb >= 3,
      If[!t1PredicateV2[aa, bb], AppendTo[hard, {aa, bb}]]
    ],
    {aa, 1, 35, 2}, {bb, 1, 45, 2}];
  Print["Hard orbits (no T=1 witness) in range: ", Length[hard]];
  Print["First 15: ", Take[hard, Min[15, Length[hard]]]];
  Print[""];
  (* For each hard orbit, scan deeper and confirm T_min = 2 *)
  Print[" A   B   I    scan_T_min"];
  Print["------------------------"];
  Do[
    Module[{aa, bb, samples, mint},
      {aa, bb} = pair;
      samples = Flatten[Table[
        {fromCan[aa, bb, 0, beta], fromCan[bb, aa, 0, beta],
         fromCan[aa, bb, alpha, 0], fromCan[bb, aa, alpha, 0]},
        {alpha, 0, scanDepth}, {beta, 0, scanDepth}]];
      samples = DeleteDuplicates[samples];
      mint = Min[tupleCount /@ samples];
      Print[PaddedForm[aa, 3], " ", PaddedForm[bb, 4], " ", PaddedForm[aa*bb, 5], "      T_min=", mint];
    ],
    {pair, Take[hard, Min[10, Length[hard]]]}
  ]
]

Print["\n=========================================================="];
Print["PART C: statistical summary — how common are T_min>1 orbits?"];
Print["=========================================================="];
Module[{stats = {{0, 0}, {0, 0}}, tot1 = 0, tot2 = 0, maxAB = 100},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb,
      If[t1PredicateV2[aa, bb], tot1++, tot2++]
    ],
    {aa, 1, maxAB, 2}, {bb, 1, maxAB, 2}];
  Print["Range A, B odd, coprime, 1 ≤ A ≤ B ≤ ", maxAB, ":"];
  Print["  orbits with T_min = 1 (predicate): ", tot1];
  Print["  orbits with T_min ≥ 2 (predicate): ", tot2];
  Print["  fraction with T_min ≥ 2: ", N[tot2/(tot1+tot2)]];
]

Print["\n=========================================================="];
Print["PART D: density of hard orbits by A"];
Print["=========================================================="];
Module[{maxB = 200, aa, densRow},
  Print[" A   (ord of 2 mod A)   #orbits_hard / #orbits_total   density"];
  Do[
    If[OddQ[aa] && aa >= 3,
      Module[{ord = MultiplicativeOrder[2, aa], total = 0, hard = 0},
        Do[
          If[GCD[aa, bb] == 1 && OddQ[bb] && bb > aa && bb <= maxB,
            total++;
            If[!t1PredicateV2[aa, bb], hard++];
          ],
          {bb, 1, maxB, 2}];
        Print[PaddedForm[aa, 3], "   ", PaddedForm[ord, 3], "              ",
              PaddedForm[hard, 3], "/", PaddedForm[total, 3], "           ",
              N[hard/total]];
      ];
    ],
    {aa, 3, 31, 2}];
]
