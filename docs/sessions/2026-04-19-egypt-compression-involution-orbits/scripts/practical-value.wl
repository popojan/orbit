(* Practical value audit: is T-count reduction actually useful? *)
<< Orbit`

(* Compare representations by: tuple count, bit complexity, expanded term count, max denominator *)
rep2stats[tuples_] := Module[{expanded, maxDen, bits},
  expanded = Flatten[ExpandRawFraction /@ tuples];
  maxDen = Max[Denominator /@ expanded];
  bits = Total[If[#[[2]] == 0, Log2[#[[1]]], Log2[#[[1]]] + Log2[#[[2]]] + Log2[#[[4]]]] & /@ tuples];
  <|"T" -> Length[tuples], "Bits" -> N[bits, 3], "Expanded" -> Length[expanded], "MaxDen" -> maxDen|>
]

(* Vanilla CF-based Egypt *)
vanillaRep[q_] := RawFractionsSymbolic[q]

(* BFS-only (simulate old MinimalEgyptianRep: disable theorem) *)
bfsOnly[q_] := Module[{seen, frontier, sigma, kappa, iota, current, newFrontier, next, data, best},
  sigma[x_] := (1-x)/(1+x); kappa[x_] := 1-x; iota[x_] := 1/x;
  seen = <|q -> True|>;
  frontier = {q};
  Do[
    newFrontier = {};
    Do[
      Do[
        next = f[current];
        If[NumberQ[next] && 0 < next < 1 && Denominator[next] <= 10000 && !KeyExistsQ[seen, next],
          seen[next] = True;
          AppendTo[newFrontier, next]
        ],
        {f, {sigma, kappa, iota}}
      ],
      {current, frontier}
    ];
    frontier = newFrontier,
    {6}
  ];
  data = {#, RawFractionsSymbolic[#]} & /@ Keys[seen];
  best = First[SortBy[data, {Length[#[[2]]], Denominator[#[[1]]]} &]];
  best[[2]]
]

Print["============================================================"];
Print["  Comparison on 19/40 (the GAP case)"];
Print["============================================================"];
Print["Vanilla (no orbit moves):"];
Print["  ", rep2stats[vanillaRep[19/40]]];
Print["BFS-only (simulates pre-theorem MinimalEgyptianRep):"];
Print["  ", rep2stats[bfsOnly[19/40]]];
Print["Theorem (new, via OrbitT1Witness):"];
Print["  ", rep2stats[MinimalEgyptianRep[19/40, Method -> "Raw"][[1]]]];

Print["\n============================================================"];
Print["  Spot check: larger orbit, canonical T=3 → T_min=1"];
Print["============================================================"];
(* Orbit {27, 43}: canonical 27/70 has CF length 5 → T=3 *)
q = 27/70;
Print["q = ", q, " canonical of orbit ", OrbitSignature[q]];
Print["CF = ", ContinuedFraction[q]];
Print["Vanilla: ", rep2stats[vanillaRep[q]]];
Print["Theorem-based: ", rep2stats[MinimalEgyptianRep[q, Method -> "Raw"][[1]]]];

Print["\n============================================================"];
Print["  Scan: for all orbits with canonical T >= 3, does theorem help?"];
Print["============================================================"];
Module[{results = {}, canonQ, canonT, thmT, sig, q},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3 && aa*bb <= 500,
      sig = {aa, bb};
      canonQ = aa/(aa + bb);
      canonT = Length[vanillaRep[canonQ]];
      If[canonT >= 3,
        thmT = Length[MinimalEgyptianRep[canonQ, Method -> "Raw"][[1]]];
        AppendTo[results, {sig, canonT, thmT, canonT - thmT}]
      ]
    ],
    {aa, 1, 25, 2}, {bb, 1, 25, 2}];
  Print[" {A, B}       canon T   thm T   reduction"];
  Do[Print["  ", r[[1]], "     ", r[[2]], "        ", r[[3]], "       ", r[[4]]], {r, results}];
]

Print["\n============================================================"];
Print["  How common is T_min >= 3?  (Thm 2 says never)"];
Print["============================================================"];
Module[{totalCanonT3plus = 0, thmT3plus = 0, canonQ, canonT, thmT},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3 && aa*bb <= 2000,
      canonQ = aa/(aa + bb);
      canonT = Length[vanillaRep[canonQ]];
      If[canonT >= 3,
        totalCanonT3plus++;
        thmT = Length[MinimalEgyptianRep[canonQ, Method -> "Raw"][[1]]];
        If[thmT >= 3, thmT3plus++]
      ]
    ],
    {aa, 1, 40, 2}, {bb, 1, 60, 2}];
  Print["Orbits with canonical T >= 3: ", totalCanonT3plus];
  Print["Orbits where theorem ALSO gives T >= 3: ", thmT3plus];
  If[thmT3plus == 0,
    Print["→ Empirical: Thm 2 conjecture confirmed (T_min always ≤ 2)."]
  ]
]
