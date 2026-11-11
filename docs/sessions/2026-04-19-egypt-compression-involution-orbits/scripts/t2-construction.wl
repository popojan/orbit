(* Can we construct T=2 witness in closed form?

   Two flavors:
   (a) CF length 3 ≡ T=2: p = a2·a3 + 1, q = a1·p + a3.
       In orbit, α = 0 gives X = a2·a3 + 1, so a3 must be divisor of X-1.
       Condition: 2^β·Y ≡ a3 (mod X) for some β, where a3 | (X-1).

   (b) CF length 4 ≡ T=2: more complex parametric form.

   Test: for each orbit, can we find T=2 witness via (a)? If not, fall to (b).
*)

<< Orbit`

tcount[q_] := Length[RawFractionsSymbolic[q]]

(* Construction (a): search for T=2 witness via CF-length-3 with divisor enumeration *)
(* Returns {witness, α, β, d} or Missing *)
t2WitnessCFlen3[aa_Integer, bb_Integer, alphaMax_: 5] := Module[
  {N, divisors, witness = Missing["NotFoundT2CF3"], targetInv, beta, ord},
  Catch[
    Do[
      Do[
        Module[{X = If[side === "A", aa, bb], Y = If[side === "A", bb, aa],
                Nval, divs, d, target, b},
          Nval = 2^alpha * X - 1;
          If[Nval <= 0, Continue[]];
          divs = Divisors[Nval];
          Do[
            (* d = a_3, need 2^β · Y ≡ d (mod 2^α X) *)
            target = Mod[d * PowerMod[Y, -1, 2^alpha * X], 2^alpha * X];
            ord = MultiplicativeOrder[2, 2^alpha * X];
            b = SelectFirst[Range[0, ord - 1], Mod[2^#, 2^alpha * X] == target &, Missing];
            If[!MissingQ[b],
              (* Verify a_1 >= 1, i.e., 2^β Y > d *)
              If[2^b * Y > d,
                witness = (2^alpha * X) / (2^alpha * X + 2^b * Y);
                Throw[{witness, alpha, b, d, side}]
              ]
            ],
            {d, divs}
          ];
        ],
        {side, {"A", "B"}}
      ],
      {alpha, 0, alphaMax}
    ];
    Missing["NotFoundT2CF3"]
  ]
]

(* Just parametrized scan for T=2 via any CF length *)
t2WitnessScan[aa_Integer, bb_Integer, betaMax_: 35] := Module[
  {best = Missing["NotFoundT2"], bestT = Infinity, t, x},
  Do[
    Do[
      Do[
        x = If[side === "A",
          (2^alpha * aa)/(2^alpha * aa + 2^beta * bb),
          (2^alpha * bb)/(2^alpha * bb + 2^beta * aa)];
        t = tcount[x];
        If[t < bestT,
          bestT = t;
          best = {x, alpha, beta, side, t}
        ],
        {side, {"A", "B"}}
      ],
      {beta, 0, betaMax}
    ],
    {alpha, 0, 5}
  ];
  best
]

Print["============================================================"];
Print["  Test closed-form CF-length-3 construction on hard orbits"];
Print["============================================================"];
Do[
  Module[{r = t2WitnessCFlen3[pair[[1]], pair[[2]], 5]},
    If[MissingQ[r],
      Print["  orbit ", pair, ": CF-length-3 construction FAILED at α ≤ 5"],
      Print["  orbit ", pair, ": α=", r[[2]], " β=", r[[3]], " d=", r[[4]],
            " side=", r[[5]], " witness=", r[[1]], " CF=", ContinuedFraction[r[[1]]]]
    ]
  ],
  {pair, {{7, 17}, {7, 31}, {17, 23}, {17, 31}, {21, 31}, {31, 43},
          {305, 377}, {1449, 75025}}}
]

Print["\n============================================================"];
Print["  Fallback: parametrized scan (handles CF length 4)"];
Print["============================================================"];
Do[
  Module[{r = t2WitnessScan[pair[[1]], pair[[2]], 35]},
    Print["  orbit ", pair, ": α=", r[[2]], " β=", r[[3]], " side=", r[[4]],
          " T=", r[[5]], " witness=", r[[1]]]
  ],
  {pair, {{7, 17}, {305, 377}, {1449, 75025}}}
]

Print["\n============================================================"];
Print["  Complexity: how large does β need to be?"];
Print["============================================================"];
Print["  orbit           ord(2,max)    required β"];
Do[
  Module[{a = pair[[1]], b = pair[[2]], r, maxOrd},
    maxOrd = Max[MultiplicativeOrder[2, a], MultiplicativeOrder[2, b]];
    r = t2WitnessScan[a, b, 40];
    Print["  ", pair, "   max ord=", maxOrd, "   β=", r[[3]]]
  ],
  {pair, {{7, 17}, {17, 23}, {17, 31}, {305, 377}, {1449, 75025}}}
]

Print["\n============================================================"];
Print["  How often does α=0 alone suffice for CF-length-3?"];
Print["============================================================"];
Module[{total = 0, cf3Works = 0, a, b},
  Do[
    If[GCD[aa, bb] == 1 && OddQ[aa] && OddQ[bb] && aa <= bb && aa >= 3,
      a = aa; b = bb;
      Module[{witness = t2WitnessCFlen3[a, b, 0]},
        total++;
        If[!MissingQ[witness], cf3Works++]
      ]
    ],
    {aa, 3, 25, 2}, {bb, 3, 35, 2}];
  Print["  Orbits tested: ", total];
  Print["  CF-length-3 works at α=0: ", cf3Works, "/", total];
  Print["  Fraction: ", N[cf3Works/total]];
]
