BeginTestSection["SuperparticularProducts"]

(* Products of superparticular ratios (a+1)/a; session docs/sessions/2026-11-22-one-plus-reciprocal-products *)

(* OEIS A277608: least number of factors (k+1)/k with product n, n = 1..100 *)
a277608 = {0, 1, 2, 2, 3, 3, 4, 3, 4, 4, 5, 4, 5, 5, 5, 4, 5, 5, 6, 5, 6, 6, 7, 5, 6, 6, 6, 6, 7, 6,
  7, 5, 6, 6, 7, 6, 7, 7, 7, 6, 7, 7, 7, 7, 7, 8, 8, 6, 7, 7, 7, 7, 8, 7, 8, 7, 8, 8, 9, 7, 8, 8, 8, 6,
  7, 7, 8, 7, 8, 8, 9, 7, 8, 8, 8, 8, 8, 8, 9, 7, 8, 8, 9, 8, 8, 8, 9, 8, 9, 8, 9, 9, 9, 9, 9, 7, 8, 8,
  8, 8};

(* OEIS A064097, independently: completely additive, a(p) = 1 + a(p-1) *)
a064097[1] = 0;
a064097[n_] := a064097[n] = Total[If[#1 == n, 1 + a064097[n - 1], #2 a064097[#1]] & @@@ FactorInteger[n]];

(* f: completely additive, f(p) = f(p-1) + p - 1 *)
fMin[1] = 0;
fMin[n_] := fMin[n] = Total[If[#1 == n, fMin[n - 1] + n - 1, #2 fMin[#1]] & @@@ FactorInteger[n]];

(* exact bracket check: lo^2 < d < hi^2 (IntervalMemberQ with Sqrt runs out of extra precision) *)
bracketsSqrt[iv_Interval, d_] := Min[iv] > 0 && Min[iv]^2 < d < Max[iv]^2;

(* all nondecreasing lists with sum <= s and product r *)
bruteLists[r_, s_] := Module[{out = {}, go},
  go[rr_, amin_, rem_, pre_] := (If[rr == 1, AppendTo[out, pre]];
    Do[If[rr (a/(a + 1)) >= 1, go[rr a/(a + 1), a, rem - a, Append[pre, a]]], {a, amin, rem}]);
  go[r, 1, s, {}]; out];

SeedRandom[20261123];
randomRationals = Table[RandomInteger[{1, 10^5}]/RandomInteger[{1, 10^5}], 300];
pellPairs = {{3, 2}, {2, 1}, {9, 4}, {8, 3}, {649, 180}};  (* D = 2, 3, 5, 7, 13 *)

(* ============================================ *)
(* SuperparticularProduct                       *)
(* ============================================ *)

VerificationTest[SuperparticularProduct[Range[10]], 11, TestID -> "Product-telescoping"]

VerificationTest[SuperparticularProduct[ConstantArray[1, 7]], 2^7, TestID -> "Product-all-ones"]

VerificationTest[SuperparticularProduct[{-3, 1}], 4/3, TestID -> "Product-negative-a"]

VerificationTest[SuperparticularProduct[{}], 1, TestID -> "Product-empty"]

VerificationTest[Head@SuperparticularProduct[{0, 2}], SuperparticularProduct, TestID -> "Product-rejects-zero"]

VerificationTest[Head@SuperparticularProduct[{-1}], SuperparticularProduct, TestID -> "Product-rejects-minus-one"]

VerificationTest[Head@SuperparticularProduct[{3/2, 2}], SuperparticularProduct, TestID -> "Product-rejects-factor-list"]

(* ============================================ *)
(* Coordinates in the basis p/(p-1)             *)
(* ============================================ *)

VerificationTest[SuperparticularCoordinates[4/3], <|2 -> 1, 3 -> -1|>, TestID -> "Coords-4/3"]

VerificationTest[SuperparticularCoordinates[20/9], <|2 -> 2, 3 -> -2, 5 -> 1|>, TestID -> "Coords-20/9"]

VerificationTest[SuperparticularCoordinates[1], <||>, TestID -> "Coords-identity"]

VerificationTest[
  AllTrue[randomRationals, FromSuperparticularCoordinates[SuperparticularCoordinates[#]] == # &],
  True, TestID -> "Coords-roundtrip"]

VerificationTest[
  AllTrue[Partition[randomRationals, 2],
    SuperparticularCoordinates[Times @@ #] ===
      KeySort@DeleteCases[Merge[SuperparticularCoordinates /@ #, Total], 0] &],
  True, TestID -> "Coords-homomorphism"]

VerificationTest[
  AllTrue[randomRationals, SuperparticularCoordinates[1/#] === -SuperparticularCoordinates[#] &],
  True, TestID -> "Coords-inverse"]

VerificationTest[
  AllTrue[Prime@Range[30], SuperparticularCoordinates[#/(# - 1)] === <|# -> 1|> &],
  True, TestID -> "Coords-seed-is-unit-vector"]

(* ============================================ *)
(* Address T = coordinates read in the prime basis *)
(* ============================================ *)

VerificationTest[AllTrue[Prime@Range[30], SuperparticularAddress[#/(# - 1)] == # &], True,
  TestID -> "Address-seed-to-prime"]

VerificationTest[SuperparticularAddress[33], 2640, TestID -> "Address-Pratt-primes-33"]

VerificationTest[
  AllTrue[Partition[randomRationals, 2],
    SuperparticularAddress[Times @@ #] == Times @@ (SuperparticularAddress /@ #) &],
  True, TestID -> "Address-homomorphism"]

VerificationTest[
  AllTrue[randomRationals, FromSuperparticularAddress[SuperparticularAddress[#]] == # &&
    SuperparticularAddress[FromSuperparticularAddress[#]] == # &],
  True, TestID -> "Address-roundtrip-both-ways"]

(* ============================================ *)
(* gcd and lcm in the basis p/(p-1): the lattice meet and join of coordinates *)
(* ============================================ *)

ratPairs = Partition[randomRationals, 2];

VerificationTest[{SuperparticularGCD[17, 31], SuperparticularGCD[7, 30], SuperparticularLCM[5, 7]}, {16, 6, 35/4},
  TestID -> "SGCD-values"]

(* anchored to the built-ins: T conjugates GCD and LCM (GCD/LCM of rationals = min/max of exponents) *)
VerificationTest[
  AllTrue[ratPairs, SuperparticularGCD @@ # == FromSuperparticularAddress[GCD @@ (SuperparticularAddress /@ #)] &&
    SuperparticularLCM @@ # == FromSuperparticularAddress[LCM @@ (SuperparticularAddress /@ #)] &],
  True, TestID -> "SGCD-SLCM-address-conjugate"]

VerificationTest[AllTrue[ratPairs, SuperparticularGCD @@ # SuperparticularLCM @@ # == Times @@ # &],
  True, TestID -> "SGCD-times-SLCM"]

VerificationTest[
  AllTrue[Transpose[{ratPairs, Take[randomRationals, Length@ratPairs]}],
    SuperparticularGCD @@ (#[[2]] #[[1]]) == #[[2]] SuperparticularGCD @@ #[[1]] &],
  True, TestID -> "SGCD-homogeneous"]

VerificationTest[AllTrue[ratPairs, SuperparticularGCD @@ # <= Min[#] && SuperparticularLCM @@ # >= Max[#] &],
  True, TestID -> "SGCD-below-min-SLCM-above-max"]

VerificationTest[
  AllTrue[Partition[Take[randomRationals, 120], 3],
    SuperparticularGCD @@ # == SuperparticularGCD[SuperparticularGCD[#[[1]], #[[2]]], #[[3]]] &&
    SuperparticularLCM @@ # == SuperparticularLCM[#[[1]], SuperparticularLCM[#[[2]], #[[3]]]] &],
  True, TestID -> "SGCD-SLCM-multiarg-associative"]

VerificationTest[{SuperparticularGCD[5/7], SuperparticularLCM[5/7], SuperparticularGCD[1, 9]}, {5/7, 5/7, 1},
  TestID -> "SGCD-single-and-one"]

(* integers: gcd divides sgcd, sgcd is an integer, sgcd == gcd iff one divides the other *)
VerificationTest[
  AllTrue[Tuples[Range[60], 2], With[{g = SuperparticularGCD @@ #}, IntegerQ[g] && Divisible[g, GCD @@ #] &&
    (g == GCD @@ #) === (Divisible[#[[2]], #[[1]]] || Divisible[#[[1]], #[[2]]])] &],
  True, TestID -> "SGCD-integers-divisibility-criterion"]

VerificationTest[{Head@SuperparticularGCD[0, 3], Head@SuperparticularLCM[-2, 3]}, {SuperparticularGCD, SuperparticularLCM},
  TestID -> "SGCD-nonpositive-unevaluated"]

(* median of the distributive lattice: majority of the three coordinates *)
ratTriples = Partition[randomRationals, 3];

VerificationTest[{SuperparticularMedian[2, 3, 5], SuperparticularMedian[7, 17, 31], SuperparticularMedian[3, 5, 15]}, {2, 24, 15/2},
  TestID -> "SMedian-values"]

VerificationTest[
  AllTrue[ratTriples, SuperparticularMedian @@ # SuperparticularGCD @@ # SuperparticularLCM @@ # == Times @@ # &],
  True, TestID -> "SMedian-times-SGCD-times-SLCM"]

VerificationTest[
  AllTrue[ratTriples, With[{a = #[[1]], b = #[[2]], c = #[[3]]},
    SuperparticularMedian[a, b, c] == SuperparticularLCM[SuperparticularGCD[a, b], SuperparticularGCD[b, c], SuperparticularGCD[c, a]] ==
     SuperparticularGCD[SuperparticularLCM[a, b], SuperparticularLCM[b, c], SuperparticularLCM[c, a]]] &],
  True, TestID -> "SMedian-lattice-forms"]

(* anchored to the built-ins through T: the median of the divisibility lattice is abc/(gcd lcm) *)
VerificationTest[
  AllTrue[ratTriples, SuperparticularMedian @@ # ==
     FromSuperparticularAddress[With[{t = SuperparticularAddress /@ #}, (Times @@ t)/(GCD @@ t LCM @@ t)]] &],
  True, TestID -> "SMedian-address-conjugate"]

VerificationTest[
  AllTrue[ratTriples, With[{a = #[[1]], b = #[[2]], c = #[[3]]},
    SuperparticularMedian[a, a, b] == a && SuperparticularMedian[a, b, c] == SuperparticularMedian[c, a, b] == SuperparticularMedian[b, c, a]] &],
  True, TestID -> "SMedian-majority-and-symmetry"]

VerificationTest[Head@SuperparticularMedian[1, 0, 2], SuperparticularMedian, TestID -> "SMedian-nonpositive-unevaluated"]

VerificationTest[
  AllTrue[Partition[Take[randomRationals, 150], 5],
    SuperparticularMedian @@ # == SuperparticularLCM @@ (SuperparticularGCD @@@ Subsets[#, {3}]) &],
  True, TestID -> "SMedian-five-join-of-meets"]

VerificationTest[{SuperparticularMedian[7/3], Head@SuperparticularMedian[2, 3], Head@SuperparticularMedian[2, 3, 5, 7]},
  {7/3, SuperparticularMedian, SuperparticularMedian}, TestID -> "SMedian-odd-count-only"]

(* betweenness for d(a, b) = number of Signed factors of a/b: median(a, b, c) == b iff d(a, c) == d(a, b) + d(b, c);
   b = median(a, c, r) is always between a and c *)
sDist[a_, b_] := Length@SuperparticularRepresentation[a/b, Method -> "Signed"];
VerificationTest[
  AllTrue[ratTriples, With[{a = #[[1]], b = #[[2]], c = #[[3]], m = SuperparticularMedian @@ #},
    (SuperparticularMedian[a, b, c] == b) === (sDist[a, c] == sDist[a, b] + sDist[b, c]) &&
    sDist[a, c] == sDist[a, m] + sDist[m, c]] &],
  True, TestID -> "SMedian-betweenness"]

(* ============================================ *)
(* SuperparticularRepresentation, "Signed"      *)
(* ============================================ *)

VerificationTest[SuperparticularRepresentation[1, Method -> "Signed"], {}, TestID -> "Signed-identity-empty"]

VerificationTest[SuperparticularRepresentation[1/2, Method -> "Signed"], {-2}, TestID -> "Signed-1/2"]

VerificationTest[SuperparticularRepresentation[20/9, Method -> "Signed"], {-3, -3, 1, 1, 4}, TestID -> "Signed-20/9"]

VerificationTest[
  AllTrue[randomRationals, SuperparticularProduct[SuperparticularRepresentation[#, Method -> "Signed"]] == # &],
  True, TestID -> "Signed-roundtrip"]

VerificationTest[
  NoneTrue[randomRationals, With[{s = SuperparticularRepresentation[#, Method -> "Signed"]},
    IntersectingQ[Select[s, Positive] + 1, -Select[s, Negative]]] &],
  True, TestID -> "Signed-never-seed-and-inverse"]

VerificationTest[
  AllTrue[Range[2, 300], SuperparticularRepresentation[#, Method -> "Signed"] ===
    SuperparticularRepresentation[#, Method -> "MinimalSum"] &],
  True, TestID -> "Signed-equals-MinimalSum-on-integers"]

(* ============================================ *)
(* "MinimalSum"                                 *)
(* ============================================ *)

VerificationTest[SuperparticularRepresentation[33, Method -> "MinimalSum"], {1, 1, 1, 1, 2, 4, 10},
  TestID -> "MinSum-33"]

VerificationTest[
  AllTrue[Range[2, 500], Length@SuperparticularRepresentation[#, Method -> "MinimalSum"] == a064097[#] &],
  True, TestID -> "MinSum-length-A064097"]

VerificationTest[
  AllTrue[Range[2, 500], Total@SuperparticularRepresentation[#, Method -> "MinimalSum"] == fMin[#] &&
    AllTrue[SuperparticularRepresentation[#, Method -> "MinimalSum"] + 1, PrimeQ] &],
  True, TestID -> "MinSum-integers-sum-f-all-prime"]

VerificationTest[
  AllTrue[Range[2, 20], With[{b = bruteLists[#, fMin[#]]},
    {SuperparticularRepresentation[#, Method -> "MinimalSum"]} === MinimalBy[b, Total]] &],
  True, TestID -> "MinSum-integers-bruteforce"]

VerificationTest[
  AllTrue[Range[2, 2000], Last@SuperparticularRepresentation[#, Method -> "MinimalSum"] ==
    FactorInteger[#][[-1, 1]] - 1 &],
  True, TestID -> "MinSum-last-element-largest-prime"]

VerificationTest[SuperparticularRepresentation[20/9, Method -> "MinimalSum", "All" -> True],
  {{1, 9}, {3, 3, 4}}, TestID -> "MinSum-tie-20/9"]

VerificationTest[SuperparticularRepresentation[20/9, Method -> "MinimalSum"], {1, 9},
  TestID -> "MinSum-tie-break-length"]

VerificationTest[SuperparticularRepresentation[22/7, Method -> "MinimalSum"], {1, 4, 7, 10},
  TestID -> "MinSum-22/7-search"]

VerificationTest[SuperparticularRepresentation[4/3, Method -> "MinimalSum"], {3},
  TestID -> "MinSum-4/3"]

VerificationTest[
  AllTrue[{3/2, 5/3, 7/4, 12/7, 9/5, 22/13, 5/2, 7/3},
    With[{b = bruteLists[#, 60]},
      SuperparticularRepresentation[#, Method -> "MinimalSum", "All" -> True] ===
        SortBy[MinimalBy[b, Total], {Length, Identity}]] &],
  True, TestID -> "MinSum-rationals-bruteforce"]

(* "MinimalSum" with the integer linear program (session §27-29) *)
ilpSample = {3/2, 5/3, 7/4, 12/7, 9/5, 22/13, 5/2, 7/3, 4/3, 20/9, 112/81, 135/52, 41/18, 23/12, 13/7, 17/9, 25/13, 19/11, 22/7};

VerificationTest[
  AllTrue[ilpSample, SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "ILP"] ===
    SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Search"] &],
  True, TestID -> "MinSum-ILP-equals-Search"]

(* exact search too slow for these; values from the session's exact Python search (07_uniqueness.py) *)
VerificationTest[{SuperparticularRepresentation[83/23, Method -> "MinimalSum", "Solver" -> "ILP"],
    SuperparticularRepresentation[25/22, Method -> "MinimalSum", "Solver" -> "ILP"]},
  {{1, 3, 4, 23, 40, 82}, {11, 24}}, TestID -> "MinSum-ILP-known-values"]

VerificationTest[SuperparticularRepresentation[20/9, Method -> "MinimalSum", "Solver" -> "ILP"], {1, 9},
  TestID -> "MinSum-ILP-tie-broken-by-length"]

VerificationTest[SuperparticularRepresentation[33, Method -> "MinimalSum", "Solver" -> "ILP"], {1, 1, 1, 1, 2, 4, 10},
  TestID -> "MinSum-ILP-integer-closed-form"]

VerificationTest[
  TimeConstrained[SuperparticularRepresentation[1001/997, Method -> "MinimalSum"], 60, $Aborted], {285, 1994},
  TestID -> "MinSum-hard-1001/997"]

VerificationTest[
  With[{l = TimeConstrained[SuperparticularRepresentation[10007/9973, Method -> "MinimalSum"], 180, $Aborted]},
    ListQ[l] && Total[l] == 31395 && SuperparticularProduct[l] == 10007/9973],
  True, TestID -> "MinSum-hard-10007/9973"]

(* the needed factor can be composite and far above the largest negative prime (session §32) *)
VerificationTest[{SuperparticularRepresentation[64/63, Method -> "MinimalSum", "Solver" -> "ILP"],
    SuperparticularRepresentation[128/117, Method -> "MinimalSum", "Solver" -> "ILP"]},
  {{63}, {15, 39}}, TestID -> "MinSum-ILP-pool-grows-when-infeasible"]

(* "Chain": shortest path N t -> M t over integers with steps c -> c + c/a, a | c, cost a (session §35) *)
VerificationTest[
  AllTrue[ilpSample, SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Chain"] ===
    SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Search"] &],
  True, TestID -> "MinSum-Chain-equals-Search"]

VerificationTest[
  SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Chain"] & /@ {83/23, 25/22, 25/21, 28/25, 29/25, 20/9},
  {{1, 3, 4, 23, 40, 82}, {11, 24}, {9, 14}, {15, 20}, {15, 20, 28}, {1, 9}},
  TestID -> "MinSum-Chain-known-values-and-expansion"]

VerificationTest[SuperparticularRepresentation[25/21, Method -> "MinimalSum", "Solver" -> "Chain", "Expansion" -> 1], {7, 24},
  TestID -> "MinSum-Chain-expansion-1-is-not-enough"]

VerificationTest[
  TimeConstrained[{SuperparticularRepresentation[1001/997, Method -> "MinimalSum", "Solver" -> "Chain"],
    Total@SuperparticularRepresentation[10007/9973, Method -> "MinimalSum", "Solver" -> "Chain"]}, 60, $Aborted],
  {{285, 1994}, 31395}, TestID -> "MinSum-Chain-hard-cases-fast"]

(* "Hybrid": Chain with t = 1 as a cap for the ILP (session §38) *)
VerificationTest[
  AllTrue[ilpSample, SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Hybrid"] ===
    SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Search"] &],
  True, TestID -> "MinSum-Hybrid-equals-Search"]

VerificationTest[
  SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Hybrid"] & /@ {25/21, 28/25, 29/25, 83/23},
  {{9, 14}, {15, 20}, {15, 20, 28}, {1, 3, 4, 23, 40, 82}}, TestID -> "MinSum-Hybrid-needs-ILP-when-t1-is-not-enough"]

VerificationTest[
  TimeConstrained[Total@SuperparticularRepresentation[10007/9973, Method -> "MinimalSum", "Solver" -> "Hybrid"], 30, $Aborted],
  31395, TestID -> "MinSum-Hybrid-hard-case"]

VerificationTest[
  AllTrue[Join[ilpSample, {25/21, 28/25, 29/25, 1001/997}], SuperparticularRepresentation[#, Method -> "MinimalSum"] ===
    SuperparticularRepresentation[#, Method -> "MinimalSum", "Solver" -> "Hybrid"] &],
  True, TestID -> "MinSum-Automatic-is-Hybrid"]

VerificationTest[SuperparticularRepresentation[20/9, Method -> "MinimalSum", "Solver" -> "Foo"], $Failed,
  {SuperparticularRepresentation::solver}, TestID -> "MinSum-solver-invalid"]

VerificationTest[SuperparticularRepresentation[1/2, Method -> "MinimalSum"], $Failed,
  {SuperparticularRepresentation::lt1}, TestID -> "MinSum-rejects-below-one"]

(* ============================================ *)
(* "Shortest"                                   *)
(* ============================================ *)

VerificationTest[
  Length@SuperparticularRepresentation[#, Method -> "Shortest"] & /@ Range[100], a277608,
  TestID -> "Shortest-A277608"]

VerificationTest[SuperparticularRepresentation[23, Method -> "Shortest"], {1, 1, 1, 1, 4, 10, 22},
  TestID -> "Shortest-23-sum-then-lex"]

VerificationTest[Length@SuperparticularRepresentation[23, Method -> "Shortest", "All" -> True], 8,
  TestID -> "Shortest-23-all"]

VerificationTest[SuperparticularRepresentation[33, Method -> "Shortest"], {1, 1, 1, 1, 1, 32},
  TestID -> "Shortest-differs-from-MinSum-at-33"]

VerificationTest[Length@SuperparticularRepresentation[569, Method -> "Shortest"], 11,
  TestID -> "Shortest-569-exact-bound"]

(* ============================================ *)
(* "TwoAdic"                                    *)
(* ============================================ *)

twoAdicRationals = Select[randomRationals, # > 1 &];

VerificationTest[SuperparticularRepresentation[13/10, Method -> "TwoAdic"], {5, 12},
  TestID -> "TwoAdic-13/10"]

VerificationTest[SuperparticularRepresentation[7, Method -> "TwoAdic"], {1, 1, 2, 6},
  TestID -> "TwoAdic-7"]

VerificationTest[SuperparticularRepresentation[1, Method -> "TwoAdic"], {}, TestID -> "TwoAdic-one"]

VerificationTest[
  AllTrue[twoAdicRationals, SuperparticularProduct[SuperparticularRepresentation[#, Method -> "TwoAdic"]] == # &],
  True, TestID -> "TwoAdic-roundtrip"]

(* depth <= 2 floor(log2(m - n)) + 1, digits < m *)
VerificationTest[
  AllTrue[twoAdicRationals, With[{l = SuperparticularRepresentation[#, Method -> "TwoAdic"],
      m = Numerator[#], n = Denominator[#]}, Length[l] <= 2 (BitLength[m - n] - 1) + 1 && Max[l] < m] &],
  True, TestID -> "TwoAdic-length-and-digit-bounds"]

(* hereditary: the first descent step of 563/283 is 563 -> 562, digit 562 *)
VerificationTest[
  Sort@Append[SuperparticularRepresentation[562/283, Method -> "TwoAdic"], 562],
  SuperparticularRepresentation[563/283, Method -> "TwoAdic"], TestID -> "TwoAdic-hereditary"]

VerificationTest[
  With[{r = (2^200 + 1)/(2^199 + 3)}, With[{l = SuperparticularRepresentation[r, Method -> "TwoAdic"]},
    SuperparticularProduct[l] == r && Length[l] <= 2 (BitLength[Numerator[r] - Denominator[r]] - 1) + 1]],
  True, TestID -> "TwoAdic-200-bit"]

(* r < 1: the list of 1/r with a -> -(a + 1), since 1/(1 + 1/a) = 1 + 1/(-(a + 1)) *)
VerificationTest[SuperparticularRepresentation[10/13, Method -> "TwoAdic"], {-13, -6}, TestID -> "TwoAdic-10/13"]

VerificationTest[SuperparticularRepresentation[1/2, Method -> "TwoAdic"], {-2}, TestID -> "TwoAdic-1/2"]

VerificationTest[
  AllTrue[randomRationals, With[{l = SuperparticularRepresentation[#, Method -> "TwoAdic"]},
    SuperparticularProduct[l] == # && If[# < 1, AllTrue[l, Negative], AllTrue[l, Positive]]] &],
  True, TestID -> "TwoAdic-all-positive-rationals"]

(* default Method is "TwoAdic" *)
VerificationTest[{SuperparticularRepresentation[13/10], SuperparticularRepresentation[10/13]}, {{5, 12}, {-13, -6}},
  TestID -> "Default-is-TwoAdic"]

(* ============================================ *)
(* "HeightDescent" (expected values from the session's Python scripts 87, 97, after the CRT fix) *)
(* ============================================ *)

VerificationTest[SuperparticularRepresentation[7, Method -> "HeightDescent"], {1, 1, 2, 6},
  TestID -> "HeightDescent-7"]

VerificationTest[SuperparticularRepresentation[563/283, Method -> "HeightDescent"],
  {3, 3, 10, 94, 152, 52921}, TestID -> "HeightDescent-563/283"]

VerificationTest[SuperparticularRepresentation[563/283, Method -> "HeightDescent", "Constrained" -> False],
  {3, 3, 10, 94, 152, 52921}, TestID -> "HeightDescent-unconstrained-563/283"]

VerificationTest[
  {SuperparticularRepresentation[719/401, Method -> "HeightDescent"],
   SuperparticularRepresentation[719/401, Method -> "HeightDescent", "Constrained" -> False]},
  {{3, 3, 140, 718, 37694}, {2, 6, 42, 1333, 267467}},
  TestID -> "HeightDescent-719/401-both"]

VerificationTest[SuperparticularRepresentation[1, Method -> "HeightDescent"], {}, TestID -> "HeightDescent-one"]

VerificationTest[
  AllTrue[twoAdicRationals, SuperparticularProduct[SuperparticularRepresentation[#, Method -> "HeightDescent"]] == # &&
    SuperparticularProduct[SuperparticularRepresentation[#, Method -> "HeightDescent", "Constrained" -> False]] == # &],
  True, TestID -> "HeightDescent-roundtrip"]

(* constrained: depth <= 2 floor(log2(m - n)) + 1 (proved), digits <= H^3 *)
VerificationTest[
  AllTrue[twoAdicRationals, With[{l = SuperparticularRepresentation[#, Method -> "HeightDescent"],
      m = Numerator[#], n = Denominator[#]}, Length[l] <= 2 (BitLength[m - n] - 1) + 1 && Max[l] <= Max[m, n]^3] &],
  True, TestID -> "HeightDescent-bounds"]

VerificationTest[SuperparticularRepresentation[1/2, Method -> "HeightDescent"], $Failed,
  {SuperparticularRepresentation::lt1}, TestID -> "HeightDescent-rejects-below-one"]

(* ============================================ *)
(* "ParityDescent" (expected values from the session's Python script 99) *)
(* ============================================ *)

VerificationTest[SuperparticularRepresentation[7, Method -> "ParityDescent"], {1, 1, 2, 6},
  TestID -> "ParityDescent-7"]

VerificationTest[SuperparticularRepresentation[563/283, Method -> "ParityDescent"],
  {2, 4, 30, 47, 186, 52921}, TestID -> "ParityDescent-563/283"]

VerificationTest[SuperparticularRepresentation[719/401, Method -> "ParityDescent"],
  {2, 9, 19, 50, 666, 2108, 267467}, TestID -> "ParityDescent-719/401"]

VerificationTest[SuperparticularRepresentation[1, Method -> "ParityDescent"], {}, TestID -> "ParityDescent-one"]

VerificationTest[
  AllTrue[twoAdicRationals, SuperparticularProduct[SuperparticularRepresentation[#, Method -> "ParityDescent"]] == # &],
  True, TestID -> "ParityDescent-roundtrip"]

(* depth <= 2 log2 H (2^Length <= H^2), digits <= H^3 *)
VerificationTest[
  AllTrue[twoAdicRationals, With[{l = SuperparticularRepresentation[#, Method -> "ParityDescent"],
      h = Max[Numerator[#], Denominator[#]]}, 2^Length[l] <= h^2 && Max[l] <= h^3] &],
  True, TestID -> "ParityDescent-bounds"]

VerificationTest[
  With[{r = (2^200 + 1)/(2^199 + 3)}, With[{l = SuperparticularRepresentation[r, Method -> "ParityDescent"]},
    {SuperparticularProduct[l] == r, Length[l]}]],
  {True, 94}, TestID -> "ParityDescent-200-bit"]

VerificationTest[SuperparticularRepresentation[1/2, Method -> "ParityDescent"], $Failed,
  {SuperparticularRepresentation::lt1}, TestID -> "ParityDescent-rejects-below-one"]

VerificationTest[SuperparticularRepresentation[22/7, Method -> "Shortest"], {1, 2, 21},
  TestID -> "Shortest-22/7"]

(* ============================================ *)
(* Cantor products and square roots             *)
(* ============================================ *)

VerificationTest[CantorProductExpansion[Sqrt[3], 4], {2, 7, 97, 18817},
  TestID -> "Cantor-sqrt3-Chebyshev"]

VerificationTest[CantorProductExpansion[2, 4], {2, 4, 16, 256}, TestID -> "Cantor-rational-tail"]

VerificationTest[
  With[{c = CantorProductExpansion[Pi, 5]}, And @@ Thread[Rest[c] >= Most[c]^2]], True,
  TestID -> "Cantor-growth-condition"]

VerificationTest[
  AllTrue[pellPairs, With[{d = (#[[1]]^2 - 1)/#[[2]]^2},
    And @@ Table[bracketsSqrt[SuperparticularSqrt[#, k], d], {k, 1, 5}]] &],
  True, TestID -> "Sqrt-Pell-bracket"]

VerificationTest[
  AllTrue[pellPairs, With[{x = #[[1]], y = #[[2]]},
    And @@ Table[Min@SuperparticularSqrt[#, k] == (ChebyshevT[2^k, x] - 1)/(y ChebyshevU[2^k - 1, x]), {k, 1, 5}]] &],
  True, TestID -> "Sqrt-Pell-Chebyshev-form"]

VerificationTest[
  AllTrue[pellPairs, And @@ Table[Min@SuperparticularSqrt[#, k] == Min@EgyptSqrt[#, 2^k - 1], {k, 1, 4}] &],
  True, TestID -> "Sqrt-agrees-with-EgyptSqrt"]

VerificationTest[
  AllTrue[{2, 5/3, 7, 10/3}, And @@ Table[bracketsSqrt[SuperparticularSqrt[#, k], #], {k, 1, 5}] &],
  True, TestID -> "Sqrt-rational-bracket"]

(* "Start": lower approximation s of Sqrt[r]; Sqrt[r] = s Sqrt[(x+1)/(x-1)], x = (r + s^2)/(r - s^2) *)
oldBracket[r_, k_] := Module[{q = (r + 1)/(r - 1), p = 1}, Do[p = p (1 + 1/q); q = 2 q^2 - 1, k]; Interval[{p, p (q + 1)/(q - 1)}]];

VerificationTest[SuperparticularSqrt[13, 10, "Start" -> 1], oldBracket[13, 10],
  TestID -> "Sqrt-start-1-is-plain-product"]

VerificationTest[
  With[{iv = SuperparticularSqrt[13, 15]}, Min[iv] Max[iv] == 13 && N[-Log10[Max[iv] - Min[iv]]] > 34000],
  True, TestID -> "Sqrt-default-start-IntegerSqrt"]

VerificationTest[SuperparticularSqrt[13, 6, "Start" -> 18/5], SuperparticularSqrt[{649, 180}, 6],
  TestID -> "Sqrt-start-Pell-equals-pair-form"]

VerificationTest[SuperparticularSqrt[13, 6, "Start" -> 4], SuperparticularSqrt[13, 6, "Start" -> 13/4],
  TestID -> "Sqrt-start-above-is-reflected"]

VerificationTest[SuperparticularSqrt[9/4, 3], Interval[{3/2, 3/2}], TestID -> "Sqrt-perfect-square-exact"]

VerificationTest[
  AllTrue[{10/7, 5/3, 2/3, 61, 1000003, 7/1000}, With[{iv = SuperparticularSqrt[#, 6]},
    Min[iv] Max[iv] == # && bracketsSqrt[iv, #]] &],
  True, TestID -> "Sqrt-default-is-Dedekind-cut"]

VerificationTest[
  AllTrue[{10^200 + 7, (10^150 + 3)/(10^149 + 1), 7/(10^120 + 9)}, With[{iv = SuperparticularSqrt[#, 3]},
    Min[iv] Max[iv] == # && bracketsSqrt[iv, #]] &],
  True, TestID -> "Sqrt-default-start-large-numbers"]

VerificationTest[SuperparticularSqrt[13, 3, "Start" -> -1], $Failed, {SuperparticularSqrt::start},
  TestID -> "Sqrt-start-invalid"]

EndTestSection[]
