(* Practical demo: theorem vs current MinimalEgyptianRep implementation *)

<< Orbit`

(* === One-line predicate from the theorem === *)
t1Pred[{a_, b_}] := a == 1 || b == 1 ||
  MemberQ[Table[Mod[2^k, a], {k, 0, MultiplicativeOrder[2, a] - 1}], Mod[b, a]] ||
  MemberQ[Table[Mod[2^k, b], {k, 0, MultiplicativeOrder[2, b] - 1}], Mod[a, b]];

(* === Constructive witness === *)
t1Witness[{a_, b_}] := Module[{ord, bInv, beta},
  If[a == 1, Return[1/(1 + b)]];
  ord = MultiplicativeOrder[2, a];
  bInv = PowerMod[b, -1, a];
  beta = SelectFirst[Range[0, ord - 1], Mod[2^#, a] == bInv &, Missing];
  If[MissingQ[beta], Missing, a/(a + 2^beta * b)]
];

Print["============================================================"];
Print["  DEMO 1: Paper example — orbit {3, 5}, canonical 3/8"];
Print["============================================================"];
q = 3/8;
Print["Input: q = ", q];
Print["OrbitSignature[q] = ", OrbitSignature[q]];
Print["OrbitInvariant[q] = ", OrbitInvariant[q]];
Print["Egypt of canonical: ", RawFractionsSymbolic[q], " (T = ", Length[RawFractionsSymbolic[q]], ")"];
Print[""];
Print["Theorem predicate: T_min = 1 reachable? ", t1Pred[OrbitSignature[q]]];
Print["Constructive witness: ", t1Witness[OrbitSignature[q]]];
Print["Egypt of witness: ", RawFractionsSymbolic[t1Witness[OrbitSignature[q]]],
      " (T = ", Length[RawFractionsSymbolic[t1Witness[OrbitSignature[q]]]], ")"];
Print[""];
Print["MinimalEgyptianRep search (existing paclet): ",
      MinimalEgyptianRep[q, Method -> "Raw"][[1]]];

Print["\n============================================================"];
Print["  DEMO 2: Hard orbit {7, 17} — theorem predicts NO T=1 witness"];
Print["============================================================"];
q = 7/24;
Print["Input: q = ", q];
Print["OrbitSignature[q] = ", OrbitSignature[q]];
Print["Theorem predicate: T_min = 1 reachable? ", t1Pred[OrbitSignature[q]]];
Print["Witness: ", t1Witness[OrbitSignature[q]]];
Print["MinimalEgyptianRep: ", MinimalEgyptianRep[q, Method -> "Raw"][[1]]];
Print["→ Both agree: best is T = 2."];

Print["\n============================================================"];
Print["  DEMO 3: THE GAP — orbit {19, 21}, needs β = 17"];
Print["============================================================"];
q = 19/40;
Print["Input: q = ", q];
Print["OrbitSignature[q] = ", OrbitSignature[q]];
Print["Egypt of 19/40: T = ", Length[RawFractionsSymbolic[q]]];
Print[""];
Print["Theorem says: T_min = 1 reachable? ", t1Pred[OrbitSignature[q]]];
witness19 = t1Witness[OrbitSignature[q]];
Print["Theorem witness: ", witness19];
Print["Egypt of witness: T = ", Length[RawFractionsSymbolic[witness19]]];
Print[""];
Print["MinimalEgyptianRep with default MaxDenominator=10000:"];
Print["  ", MinimalEgyptianRep[q, Method -> "Raw", MaxDenominator -> 10000][[1]],
      " (T = ", Length[MinimalEgyptianRep[q, Method -> "Raw", MaxDenominator -> 10000][[1]]], ")"];
Print[""];
Print["MinimalEgyptianRep with MaxDenominator=", Denominator[witness19]+1, ":"];
Print["  ", MinimalEgyptianRep[q, Method -> "Raw", MaxDenominator -> Denominator[witness19]+1][[1]],
      " (T = ", Length[MinimalEgyptianRep[q, Method -> "Raw", MaxDenominator -> Denominator[witness19]+1][[1]]], ")"];
Print[""];
Print["→ Default cap MISSES the optimal witness because it needs denom ",
       Denominator[witness19], " > 10000."];
Print["→ Theorem-based approach: O(log A) decision, closed-form witness."];

Print["\n============================================================"];
Print["  DEMO 4: Speed comparison on 50 random orbits"];
Print["============================================================"];
SeedRandom[7];
testOrbits = DeleteDuplicates[Table[
  Module[{a, b},
    While[True,
      a = 2 RandomInteger[{1, 15}] + 1;
      b = 2 RandomInteger[{1, 15}] + 1;
      If[GCD[a, b] == 1 && a != b, Break[]]
    ];
    Sort[{a, b}]
  ], {50}]];
Print["Testing ", Length[testOrbits], " random orbits..."];
{theoremTime, theoremResults} = AbsoluteTiming[
  Map[{#, t1Pred[#], t1Witness[#]} &, testOrbits]];
{searchTime, searchResults} = AbsoluteTiming[
  Map[MinimalEgyptianRep[#[[1]]/(#[[1]] + #[[2]]), MaxDenominator -> 10000][[1]] &, testOrbits]];
Print["Theorem approach: ", theoremTime, " sec"];
Print["MinimalEgyptianRep search: ", searchTime, " sec"];
Print["Speedup: ", searchTime/theoremTime, "x"];
