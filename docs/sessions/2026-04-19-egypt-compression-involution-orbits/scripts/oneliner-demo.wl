(* Concise practical demo. Load paclet, then run the one-liners below. *)
<< Orbit`

(* ═══════════════════════════════════════════════════════════════════
   THE ONE-LINER: given q, answer "is T=1 reachable in its orbit?"
   and if so, produce the witness.
   ═══════════════════════════════════════════════════════════════════ *)

t1Info[q_Rational] := Module[{ab, a, b, ord, bInv, beta},
  ab = OrbitSignature[q]; {a, b} = ab;
  If[a == 1, Return[<|"sig" -> ab, "T1reachable" -> True, "witness" -> 1/(1+b), "beta" -> 0|>]];
  ord = MultiplicativeOrder[2, a]; bInv = PowerMod[b, -1, a];
  beta = SelectFirst[Range[0, ord - 1], Mod[2^#, a] == bInv &, Missing];
  If[MissingQ[beta],
    (* try B-side *)
    Module[{ordB = MultiplicativeOrder[2, b], aInv = PowerMod[a, -1, b], betaB},
      betaB = SelectFirst[Range[0, ordB - 1], Mod[2^#, b] == aInv &, Missing];
      If[MissingQ[betaB],
        <|"sig" -> ab, "T1reachable" -> False, "witness" -> None|>,
        <|"sig" -> ab, "T1reachable" -> True, "witness" -> b/(b + 2^betaB * a), "beta" -> betaB, "side" -> "B"|>]
    ],
    <|"sig" -> ab, "T1reachable" -> True, "witness" -> a/(a + 2^beta * b), "beta" -> beta, "side" -> "A"|>]
]

(* === 1. Paper example: orbit {3,5} canonical 3/8 has T=2, but T=1 reachable === *)
Print["q = 3/8 → ", t1Info[3/8]];

(* === 2. Hard orbit: orbit {7,17}, T=1 UNREACHABLE (theorem decides in O(ord 2 mod 7) = O(3) steps) === *)
Print["q = 7/24 → ", t1Info[7/24]];

(* === 3. Gap case: orbit {19,21}, witness exists but at denom 2752531 === *)
Print["q = 19/40 → ", t1Info[19/40]];

(* === 4. Compare with the existing MinimalEgyptianRep (BFS-bounded) === *)
Print[""];
Print["Existing MinimalEgyptianRep[19/40] (BFS cap=6 levels, maxDen=10000):"];
Print["  → ", MinimalEgyptianRep[19/40, Method -> "Raw"][[1]],
      "  (T = ", Length[MinimalEgyptianRep[19/40, Method -> "Raw"][[1]]], ")"];
Print["Theorem witness (direct algebraic construction):"];
Print["  → ", RawFractionsSymbolic[19/2752531],
      "  (T = ", Length[RawFractionsSymbolic[19/2752531]], ")"];

(* ═══════════════════════════════════════════════════════════════════
   SUMMARY: theorem upgrades MinimalEgyptianRep from "heuristic bounded
   search" to "exact + constructive". For orbits where witness β is
   large, the paclet CURRENTLY MISSES the optimum.
   ═══════════════════════════════════════════════════════════════════ *)
