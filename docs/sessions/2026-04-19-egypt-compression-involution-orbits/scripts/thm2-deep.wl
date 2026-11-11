(* Focused deep scan on Fibonacci orbits where first run showed T>2.
   Question: is Thm 2 really FALSIFIED, or is BFS just too shallow? *)

<< Orbit`

tcount[q_] := Length[RawFractionsSymbolic[q]]

(* Directly enumerate orbit at depth D, find min T *)
deepScanMinT[aa_, bb_, maxD_] := Module[{samples, t, minSoFar = Infinity, witnesses = {}},
  Do[
    Do[
      Do[
        Module[{x1, x2},
          x1 = (2^alpha * aa)/(2^alpha * aa + 2^beta * bb);
          x2 = (2^alpha * bb)/(2^alpha * bb + 2^beta * aa);
          t = tcount[x1];
          If[t < minSoFar, minSoFar = t; witnesses = {{x1, alpha, beta, "A"}}];
          If[t == minSoFar, AppendTo[witnesses, {x1, alpha, beta, "A"}]];
          t = tcount[x2];
          If[t < minSoFar, minSoFar = t; witnesses = {{x2, alpha, beta, "B"}}];
          If[t == minSoFar, AppendTo[witnesses, {x2, alpha, beta, "B"}]];
        ],
        {beta, 0, maxD}
      ],
      {alpha, 0, maxD}
    ],
    {1}  (* wrapper *)
  ];
  {minSoFar, Take[witnesses, Min[3, Length[witnesses]]]}
]

Print["============================================================"];
Print["  Orbit {305, 377} (F_15/F_16) — deep scan to depth 25"];
Print["============================================================"];
Module[{result},
  result = deepScanMinT[305, 377, 25];
  Print["  T_min found: ", result[[1]]];
  Print["  Sample witnesses:"];
  Do[
    Module[{r = w},
      Print["    ", r[[1]], "  (α=", r[[2]], ", β=", r[[3]], ", side ", r[[4]], ")  CF=", ContinuedFraction[r[[1]]]]
    ],
    {w, result[[2]]}
  ]
]

Print["\n============================================================"];
Print["  Orbit {1449, 75025} (F_25/F_26) — depth 30"];
Print["============================================================"];
Module[{result},
  result = deepScanMinT[1449, 75025, 30];
  Print["  T_min found: ", result[[1]]];
  Print["  Sample witnesses:"];
  Do[
    Module[{r = w},
      Print["    ", r[[1]], "  (α=", r[[2]], ", β=", r[[3]], ", side ", r[[4]], ")"]
    ],
    {w, result[[2]]}
  ]
]

Print["\n============================================================"];
Print["  Also: T=1 predicate check for these orbits"];
Print["============================================================"];
Module[{a, b, bInA, aInB},
  (* {305, 377} *)
  {a, b} = {305, 377};
  bInA = MemberQ[Table[Mod[2^k, a], {k, 0, MultiplicativeOrder[2, a] - 1}], Mod[b, a]];
  aInB = MemberQ[Table[Mod[2^k, b], {k, 0, MultiplicativeOrder[2, b] - 1}], Mod[a, b]];
  Print["  {305, 377}: ord(2,305)=", MultiplicativeOrder[2, 305],
        " ord(2,377)=", MultiplicativeOrder[2, 377],
        "  B∈⟨2⟩_A=", bInA, "  A∈⟨2⟩_B=", aInB];

  (* {1449, 75025} *)
  {a, b} = {1449, 75025};
  bInA = MemberQ[Table[Mod[2^k, a], {k, 0, MultiplicativeOrder[2, a] - 1}], Mod[b, a]];
  aInB = MemberQ[Table[Mod[2^k, b], {k, 0, MultiplicativeOrder[2, b] - 1}], Mod[a, b]];
  Print["  {1449, 75025}: ord(2,1449)=", MultiplicativeOrder[2, 1449],
        " ord(2,75025)=", MultiplicativeOrder[2, 75025],
        "  B∈⟨2⟩_A=", bInA, "  A∈⟨2⟩_B=", aInB];
]
