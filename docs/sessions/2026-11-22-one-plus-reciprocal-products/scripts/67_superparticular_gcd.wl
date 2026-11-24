(* Jan's gcd[x] := iR[Intersection @@ (R /@ x)] (set intersection) vs the multiset intersection (gcd in the seed monoid) *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
R[x_] := SuperparticularRepresentation[x, Method -> "MinimalSum"];
iR[x_] := SuperparticularProduct[x];
gcdSet[x_] := iR[Intersection @@ (R /@ x)];                       (* Jan's *)
T = SuperparticularAddress; Ti = FromSuperparticularAddress;
gcdMulti[{m_, n_}] := Ti[GCD[T[m], T[n]]];                        (* multiset intersection *)
msInt[a_, b_] := Join @@ KeyValueMap[ConstantArray[#1, #2] &, Merge[{Counts[a], Counts[b]}, If[Length[#] == 2, Min[#], 0] &]];
Print["T(2), T(3), T(5), T(7), T(13): ", T /@ {2, 3, 5, 7, 13}, "; R(7) = ", R[7], ", R(13) = ", R[13]];
Print["Intersection is a set operation: ", Intersection[R[7], R[13]], " vs multiset ", Sort@msInt[R[7], R[13]]];
Print["(1) multiset intersection == T^-1 gcd(T m, T n), 2 <= m < n <= 150: ",
  Union@Flatten@Table[iR[msInt[R[m], R[n]]] == gcdMulti[{m, n}], {m, 2, 150}, {n, m + 1, 150}]];
Print["(2) gcdMulti of integers always an integer (m, n <= 150): ", Union@Flatten@Table[IntegerQ@gcdMulti[{m, n}], {m, 2, 150}, {n, m + 1, 150}]];
Print["    integer values of Jan's gcdSet (m, n <= 150): ", Union@Select[Flatten@Table[gcdSet[{m, n}], {m, 2, 150}, {n, m + 1, 150}], IntegerQ]];
Print["    gcdSet == T^-1 gcd(rad T m, rad T n): ", Union@Flatten@Table[gcdSet[{m, n}] == Ti[GCD[Times @@ FactorInteger[T[m]][[All, 1]], Times @@ FactorInteger[T[n]][[All, 1]]]], {m, 2, 150}, {n, m + 1, 150}]];
Print["    sets Q of primes <= 50 with prod q/(q-1) integer: ", Select[Subsets[Prime@Range[15], {0, 4}], IntegerQ[Times @@ (#/(# - 1))] &]];
pr = Prime@Range@14;
dSet = Select[Subsets[pr, {2}], gcdSet@# > 1 && IntegerQ[gcdSet@#] &];
dMul = Select[Subsets[pr, {2}], gcdMulti@# > 1 &];
Print["(3) Jan's edges (set): ", Length[dSet], " of 91, weights ", Tally[gcdSet /@ dSet], "; multiset: ", Length[dMul], " of 91, weights ", Tally[gcdMulti /@ dMul]];
Print["    dropped pairs (set gcd not integral): ", {#, gcdSet[#]} & /@ Complement[Subsets[pr, {2}], dSet]];
pratt[p_] := pratt[p] = If[p == 2, {2}, Prepend[Join @@ (Flatten@ConstantArray[pratt[#[[1]]], #[[2]]] & /@ FactorInteger[p - 1]), p]];
leq[a_, b_] := Divisible[T[b], T[a]];
Print["(4) q <=_ours p <=> q in Pratt tree of p (primes < 200): ", Union@Flatten@Table[leq[q, p] == MemberQ[pratt[p], q], {p, Prime@Range[2, 46]}, {q, Prime@Range[PrimePi[p] - 1]}]];
Print["(5) lcm (max of multisets) need not be an integer: 3, 5 -> ", Ti[LCM[T[3], T[5]]]];
adj[d_, f_] := Normal@WeightedAdjacencyMatrix@Graph[pr, #1 \[UndirectedEdge] #2 & @@@ d, EdgeWeight -> (f /@ d)];
SeedRandom[1]; perm = RandomSample[Range[14]];
Do[With[{W = adj @@ dw}, Print["(6) ", dw[[2]], ": HNF changes under vertex permutation: ",
    Last@HermiteDecomposition[W] =!= Last@HermiteDecomposition[W[[perm, perm]]], "; rank ", MatrixRank[W], ", Smith diagonal ",
    Diagonal[SmithDecomposition[W][[2]]], " (same after permutation: ", Diagonal[SmithDecomposition[W][[2]]] == Diagonal[SmithDecomposition[W[[perm, perm]]][[2]]], ")"]],
  {dw, {{dSet, gcdSet}, {dMul, gcdMulti}}}];
(* (7) meet matrix on the down-set {1..N} for <=_ours: G = [gcd_ours(i,j)] = Z^T diag(g) Z, det = prod g *)
Do[Module[{S = Range[N0], Z, G, g},
   Z = Table[Boole[leq[a, b]], {a, S}, {b, S}];
   G = Table[If[i == j, i, gcdMulti[{i, j}]], {i, S}, {j, S}];
   g = LinearSolve[Transpose[Z], S];
   Print["(7) N = ", N0, ": down-set ", AllTrue[S, Function[n, AllTrue[Range[n], ! leq[#, n] || # <= N0 &]]],
     "; G == Z^T diag(g) Z: ", G == Transpose[Z] . DiagonalMatrix[g] . Z, "; det G == prod g: ", Det[G] == Times @@ g];
   If[N0 == 40, Print["    g(1..40) = ", g]]], {N0, {40, 100}}];
