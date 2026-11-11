(* What role does the involution path play? *)
<< Orbit`

(* For each case: original q, witness, path length, beta *)
analyze[q_] := Module[{wit, sig, a, b, path, pathLen, beta, side},
  sig = OrbitSignature[q];
  {a, b} = sig;
  wit = OrbitT1Witness[q];
  If[MissingQ[wit], Return[<|"q" -> q, "status" -> "hard"|>]];
  path = OrbitPath[q, wit];
  pathLen = Length[path];
  (* Recover beta from witness:  (denom - numer) = 2^beta * (B or A) *)
  Module[{diff = Denominator[wit] - Numerator[wit], tmp},
    (* Determine which side: numerator is either a or b *)
    side = If[Numerator[wit] == a || Numerator[wit]*2^IntegerExponent[Numerator[wit], 2] == a, "A", "B"];
    tmp = diff;
    beta = IntegerExponent[tmp, 2];
  ];
  <|"q" -> q, "sig" -> sig, "witness" -> wit, "beta" -> beta,
    "side" -> side, "path" -> path, "pathLen" -> pathLen,
    "witDen" -> Denominator[wit]|>
]

Print["============================================================"];
Print["  Path as operational encoding of discrete log β"];
Print["============================================================"];
Print["  q       sig       witness       β    pathLen    2β≈pathLen?"];
Print["----------------------------------------------------------------"];
Do[
  Module[{r = analyze[q]},
    If[r["status"] === "hard",
      Print[StringForm["  ``    HARD orbit, no T=1 witness", q]],
      Print[StringForm["  ``    ``    ``   β=``   pathLen=``   check=``",
        q, r["sig"], r["witness"], r["beta"], r["pathLen"],
        2*r["beta"] + If[r["side"] == "B", 1, 0]]]
    ]
  ],
  {q, {3/8, 5/12, 19/40, 27/70, 1/7, 7/24}}
]

Print["\n============================================================"];
Print["  Is path redundant given the witness?"];
Print["============================================================"];
Print["From witness tuple {u,v,i,j}, β can be recovered as IntegerExponent[v·j+u-v, 2]"];
Print["  (or, more simply, β = IntegerExponent[denom - numer, 2])"];
Print[""];
Module[{tests = {3/8, 5/12, 19/40, 27/70}, wit, beta},
  Do[
    wit = OrbitT1Witness[q];
    If[!MissingQ[wit],
      beta = IntegerExponent[Denominator[wit] - Numerator[wit], 2];
      Print[StringForm["  q=``  witness=``  recovered β=``", q, wit, beta]]
    ],
    {q, tests}
  ]
]

Print["\n============================================================"];
Print["  Information accounting: is (witness + path) smaller than q?"];
Print["============================================================"];
Print["  q       bits(q)    bits(witness)   pathLen   verdict"];
Do[
  Module[{wit = OrbitT1Witness[q], bitsQ, bitsW, pl, path},
    If[MissingQ[wit], Continue[]];
    bitsQ = Log2[Numerator[q]] + Log2[Denominator[q]];
    bitsW = Log2[Numerator[wit]] + Log2[Denominator[wit]];
    path = OrbitPath[q, wit];
    pl = Length[path];
    Print[StringForm["  ``   ``   ``   ``   ``",
      q, NumberForm[N[bitsQ], 4], NumberForm[N[bitsW], 4], pl,
      If[bitsW + pl < bitsQ, "compressed", "expanded"]]]
  ],
  {q, {3/8, 1/7, 19/40, 27/70}}
]

Print["\n============================================================"];
Print["  Path as distance metric on orbit"];
Print["============================================================"];
Print["  pathLen is the ℓ_1 distance in (α, β) lattice: 2·(|Δα| + |Δβ|) + swap"];
Print[""];
Print["Orbit {3, 5} — paths between random members:"];
Module[{members = {3/8, 5/8, 3/13, 5/11, 3/43, 5/21, 12/17}, pairs, pathData},
  pairs = Subsets[members, {2}];
  pathData = {Row[{#[[1]], " → ", #[[2]]}], Length[OrbitPath @@ #]} & /@ pairs;
  Do[Print["  ", row[[1]], "    pathLen = ", row[[2]]], {row, Take[pathData, 10]}];
]

Print["\n============================================================"];
Print["  Practical impact: when is β small? (orbit-dependent!)"];
Print["============================================================"];
Module[{results = {}, stats, a},
  Do[
    If[OddQ[a] && a >= 3 && a <= 31,
      Module[{ord = MultiplicativeOrder[2, a], betas = {}, b, wit, beta},
        Do[
          If[OddQ[b] && CoprimeQ[a, b] && b != a && b <= 50,
            wit = OrbitT1Witness[a/(a+b)];
            If[!MissingQ[wit],
              beta = IntegerExponent[Denominator[wit] - Numerator[wit], 2];
              AppendTo[betas, beta]
            ]
          ],
          {b, 1, 50}];
        If[betas =!= {},
          AppendTo[results, {a, ord, Mean[N[betas]], Max[betas], Length[betas]}];
        ]
      ]
    ],
    {a, 3, 31, 2}];
  Print["  A    ord(2,A)   mean β    max β    #orbits"];
  Do[Print["  ", r[[1]], "    ", r[[2]], "       ",
           NumberForm[r[[3]], 3], "     ", r[[4]], "       ", r[[5]]],
    {r, results}]
]
