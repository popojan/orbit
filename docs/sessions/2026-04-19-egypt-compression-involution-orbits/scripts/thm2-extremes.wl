(* Test Thm 2 on rationals with HIGH canonical T.
   Conjecture: every rational in (0,1), regardless of canonical T,
   has an orbit member with T ≤ 2. *)

<< Orbit`

tcount[q_] := Length[RawFractionsSymbolic[q]]

Print["============================================================"];
Print["  Extreme case 1: Fibonacci rationals (WORST canonical T)"];
Print["============================================================"];
Print["Fibonacci F_n/F_{n+1} has CF = [0; 1, 1, ..., 1] of length n,"];
Print["so T_canonical = ceil(n/2) grows unboundedly with n."];
Print[""];
Print["  n      q = F_n/F_{n+1}       T_canonical   OrbitSig      T_via_thm"];
Do[
  Module[{fn = Fibonacci[n], fn1 = Fibonacci[n+1], q, sig, wit, thmT, rep},
    q = fn/fn1;
    sig = OrbitSignature[q];
    rep = MinimalEgyptianRep[q, Method -> "Raw"];
    thmT = Length[rep[[1]]];
    Print[StringForm["  ``      ``/``      ``           ``       ``",
      n, fn, fn1, tcount[q], sig, thmT]]
  ],
  {n, {10, 15, 20, 25, 30}}
]

Print["\n============================================================"];
Print["  Extreme case 2: random large-denominator rationals"];
Print["============================================================"];
SeedRandom[99];
Print["  q                          T_canon    T_via_thm   sig"];
Do[
  Module[{p, q, g, rat, canonT, thmT, sig},
    p = RandomInteger[{1, 10^6}];
    q = RandomInteger[{p + 1, 2*10^6}];
    g = GCD[p, q];
    rat = (p/g)/(q/g);
    canonT = tcount[rat];
    sig = OrbitSignature[rat];
    thmT = Length[MinimalEgyptianRep[rat, Method -> "Raw"][[1]]];
    Print[StringForm["  ``      ``         ``        ``",
      rat, canonT, thmT, sig]]
  ],
  {6}
]

Print["\n============================================================"];
Print["  Extreme case 3: orbit with big signature {1009, 1013} (two primes)"];
Print["============================================================"];
Module[{q = 1009/2022, canonT, thmT},
  canonT = tcount[q];
  Print["  q = 1009/2022, canonical T = ", canonT];
  Print["  OrbitSignature: ", OrbitSignature[q]];
  thmT = Length[MinimalEgyptianRep[q, Method -> "Raw"][[1]]];
  Print["  T via thm+BFS: ", thmT];
  Print["  Witness: ", OrbitT1Witness[q]]
]

Print["\n============================================================"];
Print["  SYSTEMATIC: 200 random rationals, distribution of T_min"];
Print["============================================================"];
SeedRandom[42];
Module[{results = <||>, distCanon = <||>, distThm = <||>, p, q, g, rat, canonT, thmT, ct},
  Do[
    p = RandomInteger[{1, 10^5}];
    q = RandomInteger[{p + 1, 10^5 + p}];
    g = GCD[p, q];
    rat = (p/g)/(q/g);
    If[0 < rat < 1,
      canonT = tcount[rat];
      thmT = Length[MinimalEgyptianRep[rat, Method -> "Raw"][[1]]];
      distCanon[canonT] = Lookup[distCanon, canonT, 0] + 1;
      distThm[thmT] = Lookup[distThm, thmT, 0] + 1;
    ],
    {200}];
  Print["Distribution of T_canonical:"];
  Do[Print["  T=", t, ": ", Lookup[distCanon, t, 0], " rationals"], {t, Sort[Keys[distCanon]]}];
  Print["Distribution of T_min (via thm + BFS):"];
  Do[Print["  T=", t, ": ", Lookup[distThm, t, 0], " rationals"], {t, Sort[Keys[distThm]]}];
  Print[""];
  ct = Max[Keys[distThm]];
  Print["Max T_min observed: ", ct];
  If[ct <= 2,
    Print["→ Thm 2 holds on all 200 tests."],
    Print["→ COUNTEREXAMPLE? Investigate."]
  ]
]
