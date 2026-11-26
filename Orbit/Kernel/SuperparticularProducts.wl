(* ::Package:: *)

(* SuperparticularProducts.wl *)
(* Products of superparticular ratios (a+1)/a: shortest, least-sum and signed representations,
   the basis {p/(p-1)} of Q>0, Cantor products and square roots *)
(* Authors: Jan Popelka, Claude Opus 5.5 *)
(* Date: November 23, 2026 *)
(* Reference: docs/sessions/2026-11-22-one-plus-reciprocal-products/README.md and one-plus-reciprocal-notes.tex *)

BeginPackage["Orbit`"];

SuperparticularProduct::usage =
"SuperparticularProduct[{a1, ..., ak}] returns Product[1 + 1/ai], for nonzero integers ai != -1.
A negative a = -p gives the factor (p-1)/p. SuperparticularProduct[{}] is 1.
Non-integer entries stay unevaluated on purpose: a list of factors (a+1)/a is not a list of a's (use Times @@).
The 'Egyptian' value of the session, rep[a], is SuperparticularProduct[a] - 1.";

SuperparticularCoordinates::usage =
"SuperparticularCoordinates[r] returns the coordinates of the positive rational r in the basis
{p/(p-1) : p prime} of the multiplicative group Q>0, as an Association p -> e_p (nonzero e_p only):
r == Product[(p/(p-1))^e_p]. Computed from the top prime down: e_p = v_p(r) + Sum over larger p' of
e_p' v_p(p'-1), i.e. it factors numerator, denominator and every p-1 of the Pratt tree; no search.
The map is a group homomorphism: coordinates of a product are the sums of coordinates.";

FromSuperparticularCoordinates::usage =
"FromSuperparticularCoordinates[<|p -> e_p, ...|>] returns Product[(p/(p-1))^e_p].";

SuperparticularAddress::usage =
"SuperparticularAddress[r] returns T(r) = Product[p^e_p], the coordinates of r read in the prime basis.
T is an automorphism of Q>0 sending the seed p/(p-1) to p; for an integer N, T(N) is the product of the
primes of the Pratt tree of N with multiplicity (T(33) = 2640 = 2^4 3 5 11).";

FromSuperparticularAddress::usage =
"FromSuperparticularAddress[t] is the inverse of SuperparticularAddress.";

SuperparticularGCD::usage =
"SuperparticularGCD[r1, r2, ...] returns the meet of positive rationals in the basis {p/(p-1)}: Product[(p/(p-1))^Min[e_p(ri)]],
equal to FromSuperparticularAddress[GCD[SuperparticularAddress[r1], ...]] (the gcd conjugated by the automorphism T).
It is the greatest lower bound for a <= b iff SuperparticularRepresentation[a, Method -> \"Signed\"] is a sub-multiset of that of b
(for integers: of the Pratt tree). Homogeneous: SuperparticularGCD[c a, c b] == c SuperparticularGCD[a, b], and <= Min[a, b].
For integers it is an integer, a multiple of GCD[a, b], and equal to it iff one divides the other: SuperparticularGCD[17, 31] = 16.";

SuperparticularLCM::usage =
"SuperparticularLCM[r1, r2, ...] returns the join Product[(p/(p-1))^Max[e_p(ri)]] = FromSuperparticularAddress[LCM[...]];
SuperparticularGCD[a, b] SuperparticularLCM[a, b] == a b. Not closed on integers: SuperparticularLCM[5, 7] = 35/4.";

SuperparticularMedian::usage =
"SuperparticularMedian[a, b, c] returns the median of the lattice in the basis {p/(p-1)}: Product[(p/(p-1))^Median[e_p]],
the majority vote of the three Signed coordinates; SuperparticularMedian[r1, ..., r(2k+1)] is the majority of any odd number,
the join of the meets of all (k+1)-subsets (an even number of arguments stays unevaluated). It equals (a^b) v (b^c) v (c^a) = (a v b) ^ (b v c) ^ (c v a) with ^ = SuperparticularGCD,
v = SuperparticularLCM, and a b c/(SuperparticularGCD[a, b, c] SuperparticularLCM[a, b, c]). b lies between a and c (on a shortest path
of Signed factors) iff SuperparticularMedian[a, b, c] == b. Not closed on integers: SuperparticularMedian[3, 5, 15] = 15/2.";

SuperparticularRepresentation::usage =
"SuperparticularRepresentation[r] returns a sorted list a with SuperparticularProduct[a] == r.

Method -> \"Signed\": any rational r > 0. The unique list over {p-1} (seed p/(p-1)) and {-p}
(its inverse) that never contains both p-1 and -p; from SuperparticularCoordinates, no search.
Method -> \"MinimalSum\": r >= 1, all a >= 1, Total[a] least. For integers this is the Pratt tree of r
(factor, replace each prime p by p-1, continue with p-1): unique, every a+1 prime, length A064097.
If all coordinates are >= 0 the same closed form applies; otherwise an exact branch and bound is used
(Total[a] >= f(r) = Sum[(p-1) e_p]), and ties can occur (20/9: {1,9} and {3,3,4}).
  \"Solver\" -> Automatic (default) = \"Hybrid\" (below). \"Solver\" -> \"Search\": branch and bound only (exact,
  all ties). \"Solver\" -> \"ILP\": an integer linear program (LinearOptimization over the integers: least defect,
  then least length; one optimum, ties broken by length). \"CandidateBound\" -> 2^17: largest factor a the integer program considers; the pool
  grows by ranges [2^k, 2^(k+1)) and stops when the least defect of the next range exceeds the defect found
  (empirical rule). Example: 1001/997 -> {285, 1994} in about a second.
  \"Solver\" -> \"Chain\": shortest path over integers N t -> M t with steps c -> c + c/a (a | c, cost a), for
  t = 1..\"Expansion\" (default 12); much faster than the integer program (10007/9973 in milliseconds), exact
  only if some optimal list needs no larger expansion (t <= 3 in every case tested; no bound is proved).
  \"Solver\" -> \"Hybrid\": the chain with t = 1 as a list and a cap, then the integer program under that cap
  (small pool); the better result is returned, equal sums meaning the two methods agree.
Method -> \"Shortest\": r >= 1, all a >= 1, Length[a] least (OEIS A277608 for integers), ties broken by
the least sum.
Method -> \"TwoAdic\" (default): any rational r > 0, a canonical list without search or factoring (2-adic numerator
descent): for
r = m/n, subtract d = 2^Min[v2(m), Floor[Log2[m - n]]] from the numerator (digit (m - d)/d), reduce, repeat.
Each rational has one such list; the list of the next state is the rest of the list; Length <= 2 Floor[Log2[m - n]] + 1
and every digit < m (proved; session 2026-11-22, representation-landscape.md section 6k). For r < 1 the list of 1/r
is mapped by a -> -(a + 1), since 1/(1 + 1/a) = 1 + 1/(-(a + 1)): all digits negative.
Method -> \"HeightDescent\": r >= 1, canonical list by height descent: each step goes to the predecessor
r a/(a+1) >= 1 of least height Max[numerator, denominator] (ties: least a); the candidates come from the
divisors of numerator and denominator, so each step factors them. \"Constrained\" -> True (default): only
predecessors that lower Psi = 2 J + 1 - Min[v2(m), J], J = Floor[Log2[m - n]], are allowed (the \"TwoAdic\" step is
always one), which proves Length <= 2 Floor[Log2[m - n]] + 1; digits <= Max[m, n]^3. \"Constrained\" -> False: plain
least-height descent, no proved length bound (observed <= bits + 2 for denominators <= 1000); usually a few
percent longer. Section 9 of representation-landscape.md.
Method -> \"ParityDescent\": r >= 1, height descent over a few candidates that need no factoring (only GCD,
PowerMod): the parity pair (m - 1)/n and m/(n + 1), the \"TwoAdic\" step, the Stern-Brocot left parent, the lowest-bit
moves of numerator and denominator, and the Cantor greedy step; least height wins (ties: least a). Canonical;
Length <= 2 Log2[Max[m, n]] (proved by parity, section 11-12 of representation-landscape.md); digits <= Max[m, n]^3.
Ties are broken by length, then lexicographically (Wolfram's Sort order); \"All\" -> True returns every
optimal list in that order.";

SuperparticularRepresentation::lt1 = "Method `1` needs r >= 1 (all factors > 1); use Method -> \"Signed\" for r < 1.";
SuperparticularRepresentation::meth = "Unknown Method `1`; use \"Signed\", \"MinimalSum\", \"Shortest\", \"TwoAdic\", \"HeightDescent\" or \"ParityDescent\".";
SuperparticularRepresentation::solver = "Unknown Solver `1`; use Automatic, \"Search\", \"ILP\", \"Chain\" or \"Hybrid\".";
SuperparticularRepresentation::ilp = "The integer linear program found no representation of `1` with candidates below \"CandidateBound\".";

CantorProductExpansion::usage =
"CantorProductExpansion[x, k] returns the first k terms of Cantor's product x = Product[1 + 1/a_j] for a
real x > 1, greedy with a_(j+1) >= a_j^2 (Cantor 1869): a_j is the least integer with 1 + 1/a_j < x_j.
x is rational iff eventually a_(j+1) == a_j^2. Example: CantorProductExpansion[Sqrt[3], 4] = {2, 7, 97, 18817},
the Chebyshev values T_(2^j)(2).";

SuperparticularSqrt::usage =
"SuperparticularSqrt[{x, y}, k] returns an Interval containing Sqrt[(x^2-1)/y^2] from k factors of
Sqrt[(x+1)/(x-1)] = Product[1 + 1/q_j], q_0 = x, q_(j+1) = 2 q_j^2 - 1 = ChebyshevT[2^j, x], with the
prefactor (x-1)/y. For a Pell solution x^2 - D y^2 = 1 this brackets Sqrt[D]; the lower end equals
(ChebyshevT[2^k, x] - 1)/(y ChebyshevU[2^k - 1, x]), the lower end of EgyptSqrt[{x, y}, 2^k - 1], and k Newton
steps from x/y give the matching x_N/y_N, N = 2^k. Correct digits grow like 2^k Log10[x + y Sqrt[D]].
SuperparticularSqrt[r, k] brackets Sqrt[r] for a positive rational r: Sqrt[r] = s Sqrt[(x+1)/(x-1)] with a
lower approximation s of Sqrt[r] and x = (r + s^2)/(r - s^2); no Pell solution is needed. The result is a
Dedekind cut: lower * upper == r exactly.
Option \"Start\" -> Automatic (default) takes s = Floor[Sqrt[m n]]/n (integer square root) for r = m/n, which gives the optimal size of
the rationals (as Pell-based methods); \"Start\" -> s uses any positive rational s (one above Sqrt[r] is
replaced by r/s); \"Start\" -> 1 is the plain product with x = (r+1)/(r-1), the slowest start.
A square r gives the exact Interval[{Sqrt[r], Sqrt[r]}].";

SuperparticularSqrt::start = "Start `1` must be Automatic or a positive rational.";

Begin["`Private`"];

posRationalQ[r_] := (IntegerQ[r] || Head[r] === Rational) && r > 0;

(* ---------- products ---------- *)

SuperparticularProduct[a_List /; VectorQ[a, IntegerQ] && FreeQ[a, 0 | -1]] := Times @@ (1 + 1/a)

(* ---------- coordinates in the basis p/(p-1) ---------- *)

primeExponents[n_Integer] := If[n == 1, {}, FactorInteger[n]]

SuperparticularCoordinates[r_?posRationalQ] := Module[{cnt = <||>, e = <||>, p, m},
  Scan[(cnt[#[[1]]] = #[[2]]) &, primeExponents[Numerator[r]]];
  Scan[(cnt[#[[1]]] = Lookup[cnt, #[[1]], 0] - #[[2]]) &, primeExponents[Denominator[r]]];
  While[Length[cnt] > 0,
    p = Max@Keys[cnt]; m = cnt[p]; KeyDropFrom[cnt, p];
    If[m != 0,
      e[p] = m;
      Scan[(cnt[#[[1]]] = Lookup[cnt, #[[1]], 0] + m #[[2]]) &, primeExponents[p - 1]]]];
  KeySort[e]]

FromSuperparticularCoordinates[e_Association /; AllTrue[Keys[e], PrimeQ] && VectorQ[Values[e], IntegerQ]] :=
  Times @@ KeyValueMap[(#1/(#1 - 1))^#2 &, e]

SuperparticularAddress[r_?posRationalQ] := Times @@ KeyValueMap[#1^#2 &, SuperparticularCoordinates[r]]

FromSuperparticularAddress[t_?posRationalQ] := FromSuperparticularCoordinates[
  Association@Join[Rule @@@ primeExponents[Numerator[t]], (#1 -> -#2) & @@@ primeExponents[Denominator[t]]]]

(* meet and join of coordinates; direct on coordinates, no detour through T and refactoring *)
coordinateLattice[f_, rs_List] := With[{cs = SuperparticularCoordinates /@ rs}, With[{ps = Union @@ (Keys /@ cs)},
  FromSuperparticularCoordinates[AssociationThread[ps, f @@@ Transpose[Lookup[#, ps, 0] & /@ cs]]]]]

SuperparticularGCD[rs__?posRationalQ] := coordinateLattice[Min, {rs}]
SuperparticularLCM[rs__?posRationalQ] := coordinateLattice[Max, {rs}]
(* odd count only: for an even count the two middle coordinates may differ and the median is not canonical *)
SuperparticularMedian[rs__?posRationalQ] /; OddQ[Length[{rs}]] := coordinateLattice[Median[{##}] &, {rs}]

(* ---------- representations ---------- *)

seedList[e_Association] := Sort@Flatten@KeyValueMap[
  If[#2 > 0, ConstantArray[#1 - 1, #2], ConstantArray[-#1, -#2]] &, e]

(* f(r) = Sum (p-1) e_p: lower bound for Total[a], attained iff every a+1 is prime *)
fBound[r_] := Total@KeyValueMap[(#1 - 1) #2 &, SuperparticularCoordinates[r]]

(* largest a with (1 + 1/a)^k >= r; the float is only a starting guess *)
aMax[r_, k_] := Module[{a = Max[1, Floor[1/(N[r, 30]^(1/k) - 1)]]},
  While[(1 + 1/(a + 1))^k >= r, a++];
  While[a >= 1 && (1 + 1/a)^k < r, a--];
  a]

(* all (or the first) nondecreasing lists of exactly k factors >= amin with product r *)
fixedLength[r_, 1, amin_, all_] := If[r > 1, With[{a = 1/(r - 1)}, If[IntegerQ[a] && a >= amin, {{a}}, {}]], {}]
fixedLength[r_, k_, amin_, all_] := If[r <= 1, {}, Module[{out = {}, sub},
  Do[
    sub = fixedLength[r a/(a + 1), k - 1, a, all];
    If[sub =!= {}, out = Join[out, Prepend[#, a] & /@ sub]; If[! all, Break[]]],
    {a, Max[amin, Ceiling[1/(r - 1)]], aMax[r, k]}];
  out]]

allShortest[r_] := Module[{k = Max[1, Ceiling[Log2[r]]], s},
  While[(s = fixedLength[r, k, 1, True]) === {}, k++];
  s]

shortestLists[r_] := SortBy[allShortest[r], {Total, Identity}]

(* exact branch and bound over all lengths; collects every list of least sum.
   With a finite budget it throws "budget" after that many nodes. *)
firstShortest[r_] := Module[{k = Max[1, Ceiling[Log2[r]]], s},
  While[(s = fixedLength[r, k, 1, False]) === {}, k++];
  First[s]]

minSumSearch[r_, budget_ : Infinity] := Module[{best, sols, dfs, nodes = 0},
  (* any upper bound will do: the first shortest list, or the telescoping list m/n = Prod_{i=n}^{m-1} (i+1)/i *)
  best = Min[Total@firstShortest[r], (Numerator[r] + Denominator[r] - 1) (Numerator[r] - Denominator[r])/2];
  sols = {};
  dfs[rr_, amin_, s_, pre_] := Module[{a},
    If[rr == 1,
      If[s < best, best = s; sols = {}];
      If[s == best, AppendTo[sols, pre]];
      Return[]];
    a = Max[amin, Ceiling[1/(rr - 1)]];
    While[(If[++nodes > budget, Throw[$Aborted, "budget"]];
        s + Max[fBound[rr], a Max[1, Ceiling[N[Log[rr], 20]/N[Log[1 + 1/a], 20] - 10^-9]]] <= best),
      dfs[rr a/(a + 1), a, s + a, Append[pre, a]]; a++]];
  dfs[r, 1, 0, {}];
  Sort@DeleteDuplicates[sols]]

(* ---------- least sum as an integer linear program (session README sections 27-29) ----------
   Total[a] = f(r) + Sum d(a) x_a with the defect d(a) = a - f(a+1) + f(a) >= 0 (0 iff a+1 prime), subject to
   Sum c(a)_p x_a <= e_p(r) for every prime p, c(a) = coordinates of (a+1)/a; seeds (a+1 prime) fill the
   nonnegative residual at zero cost. Stage 1 minimises the defect, stage 2 the length at that defect.
   Candidates a are added by dyadic ranges [2^k, 2^(k+1)); the pool stops growing once the least defect in
   the next range exceeds the defect found (an empirical stopping rule: the least defect per range grows
   quickly, but no proof bounds it from below). *)

(* f(n) for n <= 2^(kmax+1)+1 from the completely additive recursion f(p) = f(p-1) + p - 1; memoised *)
fTableUpTo = 1; fTable = {0};   (* f(1) = 0 *)
ensureFTable[nmax_] := If[nmax > fTableUpTo, Module[{t = PadRight[fTable, nmax]},
    Do[t[[n]] = With[{fi = FactorInteger[n]}, If[fi[[1, 1]] == n && fi[[1, 2]] == 1, t[[n - 1]] + n - 1, Total[#2 t[[#1]] & @@@ fi]]],
      {n, fTableUpTo + 1, nmax}];
    fTable = t; fTableUpTo = nmax]]

defectOf[a_] := a - fTable[[a + 1]] + fTable[[a]]     (* a >= 1, table must reach a + 1; fTable[[1]] = f(1) = 0 *)

(* least defect over a in [2^k, 2^(k+1)) with a+1 composite; a lower bound for the candidates of that range *)
rangeMinDefect[k_Integer] := rangeMinDefect[k] = (ensureFTable[2^(k + 1) + 1];
  Min[Infinity, defectOf /@ Select[Range[2^k, 2^(k + 1) - 1], ! PrimeQ[# + 1] &]])

candEntry[a_] := candEntry[a] = With[{c = SuperparticularCoordinates[(a + 1)/a]},
  If[AnyTrue[Values[c], Negative], {a, c, defectOf[a], 1 - Total[c]}, Nothing]]

(* candidates a < 2^(k+1), a+1 composite, defect <= lim, some coordinate negative *)
candidatesUpTo[k_, lim_] := (ensureFTable[2^(k + 1) + 1];
  candEntry /@ Select[Range[1, 2^(k + 1) - 1], ! PrimeQ[# + 1] && defectOf[#] <= lim &])

ilpStage[e_, pool_] := Module[{primes, row, n = Length[pool], mat, ub, dvec, lvec, ineq, x1, x2, dOpt},
  primes = Union[Flatten[Keys /@ pool[[All, 2]]], Keys[e]];
  row = AssociationThread[primes -> Range@Length@primes];
  mat = SparseArray[Flatten[MapIndexed[Function[{c, j}, KeyValueMap[{row[#1], j[[1]]} -> #2 &, c]], pool[[All, 2]]], 1],
    {Length[primes], n}];
  ub = Lookup[e, primes, 0]; dvec = pool[[All, 3]]; lvec = pool[[All, 4]];
  ineq = {Join[-mat, IdentityMatrix[n, SparseArray]], Join[ub, ConstantArray[0, n]]};   (* ub - mat.x >= 0, x >= 0 *)
  x1 = Quiet@LinearOptimization[dvec, ineq, Integers];
  If[! VectorQ[x1, IntegerQ], Return[$Failed]];
  dOpt = dvec . x1;
  x2 = Quiet@LinearOptimization[lvec, ineq, {{dvec}, {-dOpt}}, Integers];
  {dOpt, If[VectorQ[x2, IntegerQ], x2, x1]}]

ilpList[e_, pool_, x_] := Module[{used = Flatten@Position[x, _?Positive], resid},
  resid = DeleteCases[Merge[{e, -Merge[(pool[[#, 2]] x[[#]]) & /@ used, Total]}, Total], 0];
  Sort@Join[Flatten[ConstantArray[pool[[#, 1]], x[[#]]] & /@ used], seedList[resid]]]

minSumILP[r_, kmax_, sumCap_ : Infinity] := Module[{e = SuperparticularCoordinates[r], base, cap, negs, k0, kStop, pool, sol, best},
  base = Total@KeyValueMap[(#1 - 1) #2 &, e];
  negs = Keys@Select[e, Negative];
  (* the telescoping list m/n = Prod_{i=n}^{m-1} (i+1)/i bounds the defect *)
  cap = Min[sumCap, With[{m = Numerator[r], n = Denominator[r]}, (n + m - 1) (m - n)/2]] - base;   (* a cap on the defect *)
  (* a factor that raises the coordinate at q has q in its Pratt tree, so a >= q *)
  k0 = Max[3, Ceiling@Log2[Max[negs] + 1]];
  (* the needed factor can be composite and far above every negative prime (64/63 = 1 + 1/63), so the pool
     grows range by range until the program is feasible *)
  sol = $Failed;
  While[sol === $Failed && k0 <= kmax,
    pool = candidatesUpTo[k0, cap];
    If[AllTrue[negs, Function[q, AnyTrue[pool[[All, 2]], Lookup[#, q, 0] < 0 &]]], sol = ilpStage[e, pool]];
    If[sol === $Failed, k0++]];
  If[sol === $Failed, Return[$Failed]];
  (* grow the pool until the least defect of the next range exceeds the defect found *)
  kStop = k0;
  While[kStop < kmax && rangeMinDefect[kStop + 1] <= sol[[1]], kStop++];
  If[kStop > k0, pool = candidatesUpTo[kStop, Min[cap, sol[[1]]]]; sol = ilpStage[e, pool]];
  best = ilpList[e, pool, sol[[2]]];
  If[SuperparticularProduct[best] == r, best, $Failed]]

(* ---------- least sum as a shortest path over integers (session README section 35) ----------
   A list a_1..a_k for M/N is a chain N t = c_0 -> c_1 -> ... -> c_k = M t with c_(i+1) = c_i + c_i/a_i, a_i | c_i, and
   every such chain is a list. Dijkstra from N t to M t, cost a = c/g for the step c -> c + g (g | c), ties broken by
   length; the best over t = 1..tmax is returned (sum, length, lexicographic). Exact for t up to the expansion of an
   optimal list; no bound on that is known (t <= 3 in all cases tested). The search is A* (below). *)

(* A* with the admissible heuristic h(c) = max(f+(Mt/c), Ceiling[1/(Mt/c - 1)]): every list for x has sum >= f+(x) =
   Sum (q-1) Max[e_q(x), 0] (session section 37), and every factor of it is at most x. eInt memoises integer coordinates
   within one call. *)
chainPath[n_, m_, t_, cap_, eInt_] := Module[{s = n t, goal = m t, pq = CreateDataStructure["PriorityQueue"], dist = <||>,
    prev = <||>, item, cost, len, c, nn, a, nd, nl, path, x, h, eg},
  eg = eInt[goal];
  h[y_] := h[y] = If[y == goal, 0, Max[Ceiling[1/(goal/y - 1)],
    Total[(#1 - 1) Max[Lookup[eg, #1, 0] - Lookup[eInt[y], #1, 0], 0] & /@ Keys[eg]]]];
  dist[s] = {0, 0}; pq["Push", {-h[s], 0, 0, s}];
  While[! pq["EmptyQ"],
    item = pq["Pop"]; {cost, len, c} = {-item[[3]], -item[[2]], item[[4]]};
    If[{cost, len} =!= dist[c], Continue[]];
    If[c == goal,
      path = {}; x = c;
      While[x != s, AppendTo[path, prev[x][[1]]]; x = prev[x][[2]]];
      Return[{cost, Sort[path]}, Module]];
    If[cost + h[c] > cap, Continue[]];
    Do[nn = c + g;
      If[nn > goal, Break[]];
      a = c/g; nd = cost + a; nl = len + 1;
      If[nd + If[nn == goal, 0, Ceiling[1/(goal/nn - 1)]] <= cap && nd + h[nn] <= cap &&
          (! KeyExistsQ[dist, nn] || OrderedQ[{{nd, nl}, dist[nn]}] && {nd, nl} =!= dist[nn]),
        dist[nn] = {nd, nl}; prev[nn] = {a, c}; pq["Push", {-(nd + h[nn]), -nl, -nd, nn}]],
      {g, Divisors[c]}]];
  $Failed]

chainMinSum[r_, tmax_] := Module[{n = Denominator[r], m = Numerator[r], best = $Failed, cap, res, eInt},
  eInt[c_] := eInt[c] = SuperparticularCoordinates[c];
  (* the telescoping chain n -> n+1 -> ... -> m is a valid list: an initial cap *)
  cap = (n + m - 1) (m - n)/2;
  Do[res = chainPath[n, m, t, cap, eInt];
    If[res =!= $Failed &&
        (best === $Failed || res[[1]] < Total[best] ||
         (res[[1]] == Total[best] && (Length[res[[2]]] < Length[best] || (Length[res[[2]]] == Length[best] && OrderedQ[{res[[2]], best}])))),
      best = res[[2]]; cap = res[[1]]],
    {t, 1, tmax}];
  If[best =!= $Failed && SuperparticularProduct[best] == r, best, $Failed]]

(* the chain with t = 1 gives a list and a tight cap; the ILP under that cap keeps a small pool; the better of the two by
   (sum, length, lexicographic) is returned. Equal sums: two independent methods agree. *)
betterList[l1_, l2_] := Which[l1 === $Failed, l2, l2 === $Failed, l1,
  Total[l1] != Total[l2], If[Total[l1] < Total[l2], l1, l2],
  Length[l1] != Length[l2], If[Length[l1] < Length[l2], l1, l2],
  True, First@Sort[{l1, l2}]]

hybridMinSum[r_, kmax_] := Module[{n = Denominator[r], m = Numerator[r], eInt, c1, l1, l2},
  eInt[c_] := eInt[c] = SuperparticularCoordinates[c];
  c1 = chainPath[n, m, 1, (n + m - 1) (m - n)/2, eInt];
  l1 = If[c1 === $Failed, $Failed, c1[[2]]];
  l2 = minSumILP[r, kmax, If[l1 === $Failed, Infinity, Total[l1]]];
  With[{b = betterList[l1, l2]}, If[b =!= $Failed && SuperparticularProduct[b] == r, b, $Failed]]]

minSumLists[r_, solver_, all_, kmax_, tmax_] := Module[{e = SuperparticularCoordinates[r], res},
  Which[
    AllTrue[Values[e], NonNegative], {seedList[e]},
    all || solver === "Search", minSumSearch[r],
    solver === "Chain", With[{l = chainMinSum[r, tmax]}, If[l === $Failed, $Failed, {l}]],
    solver === "Hybrid", With[{l = hybridMinSum[r, kmax]}, If[l === $Failed, $Failed, {l}]],
    solver === "ILP", With[{l = minSumILP[r, kmax]}, If[l === $Failed, $Failed, {l}]],
    True, With[{l = hybridMinSum[r, kmax]}, If[l === $Failed, $Failed, {l}]]]]

(* 2-adic numerator descent: d | m keeps each step superparticular, d <= m - n keeps the state >= 1 *)
twoAdicList[r_] := Module[{m = Numerator[r], n = Denominator[r], d, g},
  Sort@First[Reap[While[m != n,
    d = 2^Min[IntegerExponent[m, 2], BitLength[m - n] - 1]; Sow[(m - d)/d];
    m -= d; g = GCD[m, n]; m /= g; n /= g]][[2]], {}]]

(* potential of the 2-adic descent; drops by >= 1 at every TwoAdic step *)
twoAdicPsi[r_] := If[r == 1, 0, With[{m = Numerator[r], n = Denominator[r]},
  With[{j = BitLength[m - n] - 1}, 2 j + 1 - Min[IntegerExponent[m, 2], j]]]]

(* least-height predecessor; candidate a = -1 mod g1 | m, 0 mod g2 | n, least such a >= amin is complete *)
heightStep[r_, constrained_] := Module[{m = Numerator[r], n = Denominator[r], amin, as, cands, d, p0},
  amin = Ceiling[n/(m - n)];
  as = Flatten@Outer[Function[{g1, g2}, With[{mm = g1 g2, a0 = ChineseRemainder[{-1, 0}, {g1, g2}]},
      With[{a = a0 + mm Max[0, Ceiling[(amin - a0)/mm]]}, If[a == 0, mm, a]]]], Divisors[m], Divisors[n]];
  If[constrained, d = 2^Min[IntegerExponent[m, 2], BitLength[m - n] - 1]; AppendTo[as, (m - d)/d]];
  cands = Select[{#, r #/(# + 1)} & /@ DeleteDuplicates[as], #[[2]] >= 1 &];
  If[constrained, p0 = twoAdicPsi[r]; cands = Select[cands, twoAdicPsi[#[[2]]] < p0 &]];
  First@SortBy[cands, {Max[Numerator[#[[2]]], Denominator[#[[2]]]] &, First}]]

heightDescentList[r_, constrained_] := Module[{x = r, st},
  Sort@First[Reap[While[x != 1, st = heightStep[x, constrained]; Sow[st[[1]]]; x = st[[2]]]][[2]], {}]]

(* least height over candidates that need no factoring; the parity pair alone proves Length <= 2 Log2[H] *)
parityStep[r_] := Module[{m = Numerator[r], n = Denominator[r], e, amin, lbm, lbn, d, cand},
  e = m - n; amin = Ceiling[n/e]; lbm = 2^IntegerExponent[m, 2]; lbn = 2^IntegerExponent[n, 2];
  d = 2^Min[IntegerExponent[m, 2], BitLength[e] - 1];
  cand = {m - 1, n, amin, (m - d)/d};
  If[lbm <= e, AppendTo[cand, (m - lbm)/lbm]];
  If[m >= n + lbn, AppendTo[cand, n/lbn]];
  If[n > 1, AppendTo[cand, m PowerMod[m, -1, n] - 1]];
  cand = Select[DeleteDuplicates[cand], # >= amin &];
  First@SortBy[{#, r #/(# + 1)} & /@ cand, {Max[Numerator[#[[2]]], Denominator[#[[2]]]] &, First}]]

parityDescentList[r_] := Module[{x = r, st},
  Sort@First[Reap[While[x != 1, st = parityStep[x]; Sow[st[[1]]]; x = st[[2]]]][[2]], {}]]

Options[SuperparticularRepresentation] = {Method -> "TwoAdic", "All" -> False, "Solver" -> Automatic, "CandidateBound" -> 2^17, "Expansion" -> 12, "Constrained" -> True};

SuperparticularRepresentation[r_?posRationalQ, OptionsPattern[]] := Module[{m = OptionValue[Method],
    sv = OptionValue["Solver"], kmax = Floor@Log2[Max[2, OptionValue["CandidateBound"]]] - 1, lists},
  Which[
    m === "Signed", lists = {seedList@SuperparticularCoordinates[r]},
    m === "TwoAdic", lists = {If[r < 1, Sort[-(twoAdicList[1/r] + 1)], twoAdicList[r]]},
    ! MemberQ[{"MinimalSum", "Shortest", "TwoAdic", "HeightDescent", "ParityDescent"}, m], Message[SuperparticularRepresentation::meth, m]; Return[$Failed],
    ! MemberQ[{Automatic, "Search", "ILP", "Chain", "Hybrid"}, sv], Message[SuperparticularRepresentation::solver, sv]; Return[$Failed],
    r < 1, Message[SuperparticularRepresentation::lt1, m]; Return[$Failed],
    r == 1, lists = {{}},
    m === "MinimalSum", lists = minSumLists[r, sv, TrueQ@OptionValue["All"], kmax, OptionValue["Expansion"]],
    m === "Shortest", lists = shortestLists[r],
    m === "HeightDescent", lists = {heightDescentList[r, TrueQ@OptionValue["Constrained"]]},
    m === "ParityDescent", lists = {parityDescentList[r]}];
  If[lists === $Failed, Message[SuperparticularRepresentation::ilp, r]; Return[$Failed]];
  If[TrueQ@OptionValue["All"], lists, First[lists]]]

(* ---------- Cantor products and square roots ---------- *)

CantorProductExpansion[x_?(NumericQ[#] && # > 1 &), k_Integer?Positive] := Module[{xx = x, a},
  Table[a = Floor[1/(xx - 1)] + 1; xx = xx a/(a + 1); a, k]]

(* exact integer square root: numeric guess with enough digits, then exact correction *)
intSqrt[n_Integer?NonNegative] := Module[{s = Floor[Sqrt[N[n, IntegerLength[n] + 20]]]},
  While[s^2 > n, s--]; While[(s + 1)^2 <= n, s++]; s]

chebyshevProductBracket[x_, k_] := Module[{q = x, p = 1},
  Do[p = p (1 + 1/q); q = 2 q^2 - 1, k];
  {p, p (q + 1)/(q - 1)}]

SuperparticularSqrt[{x_?(posRationalQ[#] && # > 1 &), y_?posRationalQ}, k_Integer?Positive] :=
  Interval[(x - 1)/y chebyshevProductBracket[x, k]]

Options[SuperparticularSqrt] = {"Start" -> Automatic};

SuperparticularSqrt[r_?posRationalQ, k_Integer?Positive, OptionsPattern[]] := Module[{s = OptionValue["Start"], x},
  Which[
    s =!= Automatic && ! posRationalQ[s], Message[SuperparticularSqrt::start, s]; $Failed,
    r == 1, Interval[{1, 1}],
    r < 1, 1/SuperparticularSqrt[1/r, k, "Start" -> If[s === Automatic, Automatic, 1/s]],
    True,
      If[s === Automatic, s = intSqrt[Numerator[r] Denominator[r]]/Denominator[r]];
      If[s^2 > r, s = r/s];
      If[s^2 == r, Interval[{s, s}],
        x = (r + s^2)/(r - s^2);
        Interval[s chebyshevProductBracket[x, k]]]]]

End[];
EndPackage[];
