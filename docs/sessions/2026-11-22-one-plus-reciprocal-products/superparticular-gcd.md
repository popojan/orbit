# Divisibility in the superparticular representation (Jan's `gcd`)

**Provenance:** Jan, 2026-11-25:

```wolfram
R[x_] := SuperparticularRepresentation[x, Method -> "MinimalSum", "Solver" -> "ILP", "Expansion" -> 4]
iR[x_] := SuperparticularProduct[x]
gcd[x_] := iR[Intersection @@ (R /@ x)]
Module[{d = Select[Subsets[Prime@Range@14, {2}], gcd@# > 1 && IntegerQ[gcd@#] &]},
  Normal@WeightedAdjacencyMatrix@Graph[#1 \[UndirectedEdge] #2 & @@@ d, EdgeWeight -> (gcd /@ d), …]] // HermiteDecomposition
```

"dává dělitelnost v naší reprezentaci nějaký význam? jaký je vztah dekompozice ke vstupní sekvenci čísel (Prime@Range vs
Range@Prime vs FareySequence)…?"

**State of this file:** §1–2 from `scripts/67_superparticular_gcd.wl` (`data/67_output.txt`); the formula g(n) = n/rad(n)
was *seen* there for n ≤ 40 and is pre-registered in §3 for 41 ≤ n ≤ 2000 before `scripts/68_pratt_order_sum.wl` ran.

## 1. What divisibility means

For integers the least-sum list is the Pratt tree (README §5): R(n) has the element q − 1 exactly e_q(n) times, e = the
coordinates in the seed basis {q/(q−1)}. e is additive, e(mn) = e(m) + e(n), and the address T(r) = ∏ q^{e_q(r)} (README §13)
is an automorphism of ℚ>0 (T(2), T(3), T(5), T(7), T(13) = 2, 6, 20, 84, 312).

- **The real gcd uses multiset intersection.** d ≼ n :⟺ e(d) ≤ e(n) ⟺ R(d) ⊆ R(n) as multisets ⟺ T(d) | T(n). The meet
  is gcd_≼(m, n) = T⁻¹(gcd(T m, T n)) = the product of the multiset intersection (checked m < n ≤ 150).
- **✅ For integers it is always an integer** (checked n ≤ 150). Proof: c is the coordinate vector of an integer iff
  c_q ≥ Σ_p c_p v_q(p − 1) for all q (each q − 1 brings its own tree), and this inequality survives componentwise minima.
  It does not survive maxima: lcm_≼(3, 5) = 15/2.
- **✅ For primes, ≼ is the Pratt certificate.** q ≼ p ⟺ q occurs in the Pratt tree of p (primes < 200). In general
  d ≼ n ⟺ the certificate of d is a sub-multiset of that of n; ordinary d | n implies d ≼ n, but not conversely
  (2 ≼ 3, gcd_≼(3, 4) = 2, gcd_≼(7, 13) = 6).
- **Jan's `Intersection` is a set operation** (Jan, 2026-11-25: the multiset intersection was intended). `Intersection[{1,1,2,6}, {1,1,1,2,12}]` = {1, 2}, so gcd(7, 13) = 3, not 6.
  The set version is gcd_set = T⁻¹(gcd(rad T m, rad T n)) = ∏ q/(q−1) over the primes common to both trees.
  **✅ Its only integer values are 1, 2, 3:** for a set Q of primes, ∏_{q∈Q} q/(q−1) ∈ ℤ needs ∏(q−1) | ∏ q (squarefree);
  two odd primes give 4 | ∏(q−1); one odd prime q needs q − 1 | 2q, so q = 3; hence Q ∈ {∅, {2}, {2, 3}}.
  So the `IntegerQ` filter in Jan's graph keeps exactly the prime pairs whose common Pratt primes are {2} (weight 2, 53
  pairs) or {2, 3} (weight 3, 25 pairs), and drops the 13 pairs that share a further prime (5, 7 or 11: e.g. {7, 29},
  {7, 43}, {29, 43} share 7). With the multiset gcd all 91 pairs are edges (every odd Pratt tree contains 2 at least
  once), with weights 2 … 36.

## 2. The decomposition

- **Hermite form depends on the vertex order** (changes under a random permutation, both versions); only the lattice
  invariants (rank, |det|, Smith form) are properties of the graph. Jan's set-version adjacency matrix: rank 9 of 14,
  Smith diagonal 1, 1, 1, 1, 1, 3, 6, 6, 60, 0, …; multiset version: rank 14, Smith diagonal 1 (×8), 2, 2, 2, 2, 24,
  473050969560. (A first run printed the wrong part of `SmithDecomposition`; corrected and re-run.)
- **Zero diagonal breaks the structure.** An adjacency matrix is not a meet matrix. With the diagonal filled (G_ii = i) and
  a set S closed downwards under ≼, the classical meet-matrix theorem (Smith 1876 for ordinary gcd, det[gcd(i, j)] =
  ∏ φ(i); Lindström and Wilf for posets) gives G = Zᵀ diag(g) Z, Z = zeta matrix of ≼ on S, g = Möbius inversion of
  n ↦ n, det G = ∏ g.
- **Input sequences.** Range@N is a down-set for ≼ (d ≼ n implies d ≤ n), so the theorem applies: checked N = 40, 100.
  Prime@Range@k is not meet-closed (gcd_≼(7, 13) = 6 is not prime), so no such factorisation. FareySequence: for rationals
  that are not prime-only the least-sum list is not the coordinate vector and is not a homomorphism (union law fails,
  ties); the intersection of least-sum lists is then not a gcd in any monoid. The meaningful version for rationals is
  min of signed coordinates (the group gcd ∏ (q/(q−1))^{min(e_q, f_q)}), which can be < 1.
- **Observed for N = 40:** g(1..40) = 1, 1, 1, 2, 1, 1, 1, 4, 3, 1, 1, 2, 1, 1, 1, 8, 1, 3, 1, 2, …, which is n/rad(n).

## 3. Pre-registered (before `scripts/68_pratt_order_sum.wl`)

- **H1 🤔** g(n) = n/rad(n), equivalently Σ_{d ≼ n} d/rad(d) = n, for every 41 ≤ n ≤ 2000 (the analogue of
  Σ_{d|n} φ(d) = n), hence det[gcd_≼(i, j)]_{i,j ≤ N} = ∏_{n ≤ N} n/rad(n). Falsified by any n.
- Proof idea before the run: for a prime p, D(p) = D(p−1) ∪ {p} (an integer d ≼ p with p in its tree has d ≥ p), so the
  sum is (p − 1) + 1; the composite case is open.

## 4. Results

`data/68_output.txt`.

- **H1 ✅ (numerically), and proved.** No failure for 41 ≤ n ≤ 2000 (the down-sets are small: |D(n)| = 15, 28, 32 for
  n = 100, 1000, 2000).

rad(n) = product of the distinct primes dividing n (radical, squarefree kernel; rad(12) = 6, rad(8) = 2, rad(1) = 1;
Wolfram: `Times @@ FactorInteger[n][[All, 1]]`). Example: D(12) = {1, 2, 3, 4, 6, 8, 12} (8 ≼ 12 although 8 ∤ 12, since
12/8 = 3/2 is a seed), Σ d/rad(d) = 1 + 1 + 1 + 2 + 1 + 4 + 2 = 12.

**Theorem ✅.** For every n ≥ 1, Σ_{d ≼ n} d/rad(d) = n. Hence the Möbius inversion of n ↦ n on (ℕ, ≼) is
g(n) = n/rad(n), and for every down-set S of ≼ (e.g. S = {1, …, N}), det[gcd_≼(i, j)]_{i,j∈S} = ∏_{n∈S} n/rad(n);
for S = {1..N} this is N!/∏_{n≤N} rad(n). (Compare Smith: Σ_{d|n} φ(d) = n, det[gcd(i, j)] = ∏ φ(n); the factor
1 − 1/p of φ is replaced by 1/p.)

*Proof.* Induction on n; D(1) = {1}. Let P be the largest prime factor of n, n = P^k m with P ∤ m. Every prime in the
Pratt tree of n is ≤ P, and P occurs only as a direct factor (it cannot sit in the tree of a smaller prime), so
e_P(n) = k. For d ≼ n the same holds for d: a prime q > P in the tree of d would need e_q(n) ≥ 1. So d = P^j d′ with
P ∤ d′, 0 ≤ j ≤ k, and e(d′) ≤ e(n) − j e(P) = (k − j)δ_P + e((P−1)^{k−j} m), with e_P(d′) = 0; i.e.
d′ ≼ n_j := (P−1)^{k−j} m. Conversely every such P^j d′ is ≼ n. Hence

  D(n) = ⊔_{j=0}^{k} P^j · D(n_j),

with n_j < n. Since d/rad(d) = P^{j−1} · d′/rad(d′) for j ≥ 1, the induction hypothesis gives
Σ_{d≼n} d/rad(d) = n₀ + Σ_{j=1}^{k} P^{j−1} n_j = m[(P−1)^k + Σ_{j=1}^{k} P^{j−1}(P−1)^{k−j}] = m P^k = n,
by a^k − b^k = (a − b) Σ a^{j−1} b^{k−j} with a − b = 1. The meet-matrix statement is the classical factorisation
G = Zᵀ diag(g) Z on a down-set (§2). ∎

The prime case of the proof idea in §3 is k = 1, m = 1: D(p) = D(p − 1) ∪ {p}. Novelty not checked (no search for the
order T(d) | T(n) or its meet matrices).

## 5. A use case, and a combinatorial proof (Jan, 2026-11-25: "našel by se jeden usecase, ve kterém by reprezentace minsum byla výhodnější než klasická přes prvočinitele? … zkusil bys tenhle otevřený bod dotáhnout?")

**State:** written before `scripts/69_totient_and_ideals.wl` was run (only R(φ(n)) for n = 7, 12, 15 was looked at).

### 5a. Euler's totient is linear in seed coordinates (proof first)

φ(n) = n ∏_{p|n} (p − 1)/p = n / ∏_{p|n} (p/(p−1)), so **e(φ(n)) = e(n) − Σ_{p|n} δ_p**: φ removes one copy of the seed
of each prime divisor, i.e. R(φ(n)) = R(n) minus one copy of p − 1 for each prime p | n (7: {1,1,2,6} → {1,1,2};
15: {1,1,1,2,4} → {1,1,1}). In prime coordinates φ is not linear (it needs the factorisation of every p − 1).

**Consequence (Shapiro's iterated-totient theorem, recalled from memory, Amer. Math. Monthly 1943, not checked):** the
number H(n) of iterations of φ from n to 1 is e₂(n) + [n odd, n > 1], where e₂(n) = the number of 1's in R(n).
*Proof in these coordinates:* for even m > 1 one step lowers e₂ by exactly 1 (2 | m, and φ(m) stays even until m = 2);
an odd n > 1 first goes to an even number without touching e₂; and m = 1 ⟺ e(m) = 0.

Duality (an analogy, not a transport by T): in prime coordinates n/rad(n) is "subtract the indicator of the prime
divisors" and φ is complicated; in seed coordinates φ is "subtract the indicator" and rad is complicated. Gauss pairs
the prime order | with φ, the theorem of §4 pairs the seed order ≼ with n/rad(n).

*Self-adversarial:* computing R(n) means factoring the whole Pratt tree, which is exactly the data an iterated totient
needs anyway (factorisations of n, of every p − 1, …). So no computational gain: the seed representation is the natural
coordinate system for totient dynamics (chains φ^k(n), power towers mod n), not a faster tool.

- **T1 🤔** R(φ(n)) = R(n) ∖ {p − 1 : p | n} (one copy each) for 2 ≤ n ≤ 3000.
- **T2 🤔** H(n) = (number of 1's in R(n)) + [n odd] for 2 ≤ n ≤ 10⁴.

### 5b. Combinatorial proof of Σ_{d≼n} d/rad(d) = n

**The n-element set (proof first).** The *Pratt forest* F(n) has one rooted tree per prime factor of n (with
multiplicity); the tree of p has root p and the forest F(p − 1) below it. **F(n) has exactly n order ideals**
(down-closed sets of nodes, including ∅): an ideal of the tree of p is either the whole tree or an ideal of F(p − 1),
so I(p) = 1 + I(p − 1) = p, and I is multiplicative over the roots. Ideal ↔ antichain of its maximal nodes.

**Classifier κ (from the proof of §4).** Order the copies of each tree. For an ideal I of F: if F = ∅, κ = 1. Else let P be
the largest root label, c₁ … c_k its copies, j = the last index with c_j wholly in I (0 if none). Discard c₁ … c_j, replace
c_{j+1} … c_k by their child forests F(P − 1) (with I restricted), keep the other roots, and set κ = P^j · κ(rest).
The proof of §4 shows: κ maps onto D(n) and each fibre has d/rad(d) elements (the discarded prefix c₁ … c_{j−1} is free:
P^{j−1} choices).

**Why not the obvious classifier.** The value d(I) = ∏_{v∈I} label(v)/(label(v) − 1) of an ideal is always in D(n), but its
fibres are embedding counts, not d/rad(d) (n = 12: values 1, 2, 3, 4, 6, 8, 12 with 1, 3, 1, 3, 2, 1, 1 ideals).
**No classifier invariant under automorphisms of the forest exists for n = 8** (proof): F(8) is three leaves 2, ideals =
subsets, orbits of sizes 1, 3, 3, 1, but the fibres must have sizes 1, 1, 2, 4 (D(8) = {1, 2, 4, 8}); 2 can only be 1 + 1,
and then 4 cannot be made from 3, 3. So, unlike Gauss's proof (classes = orbits of the unit group), this one has to
break the symmetry by an order.

- **C1 🤔** I(n) = n for n ≤ 500 (implementation check of the proof).
- **C2 🤔** κ is onto D(n) with fibre sizes d/rad(d) for n ≤ 300 (implementation check).
- **C3 🤔** An automorphism-invariant classifier (fibres = unions of orbits) fails for every multiple of 8 up to 64; for
  other n no prediction, the run reports for which n ≤ 64 one exists.
- The value statistic for n = 12 as stated above (counted by hand, to be confirmed).

### 5c. Results

`data/69_output.txt`. The first run of C2 crashed on an implementation bug (`Position` found "Full" inside nested
ideals; fixed to level 1), a second run hung on uncached address computations and a naive grouping search (fixed by
memoisation, then 1 s in total). No statement was changed.

- **T1 ✅** n ≤ 3000. **T2 ✅** n ≤ 10⁴.
- **C1 ✅** I(n) = n for n ≤ 500. **C2 ✅** κ onto D(n), fibres d/rad(d), n ≤ 300. Together with the proof of §4
  this is the bijective proof: n objects (the ideals of the Pratt forest), sorted by κ into classes of sizes d/rad(d).
- **Value statistic ✅** n = 12: 1, 3, 1, 3, 2, 1, 1 ideals with values 1, 2, 3, 4, 6, 8, 12, as counted by hand; values
  always lie in D(n) (n ≤ 300).
- **C3 ✅** every multiple of 8 up to 64 has no automorphism-invariant classifier. Also without one (post hoc, no
  prediction was made): 9, 17, 25, 27, 41, 45, 49, 51, 54. With one: the other 47 values of n ≤ 64. *Not explained:*
  the list is not "multiples of 8 or prime powers" (17, 41, 51 and 54 are in it, 16 + 1 = 17 has four equal leaves under
  its root, 41 − 1 = 40 = 8 · 5); the pattern is open.

### 5d. Which order (Jan, 2026-11-25: "o nezávislost na jakém pořadí se jedná? pořadí v Q je jasně dané, v čem je výhoda invariantu nezávislého na pořadí?")

The order is the numbering of equal copies in the Pratt forest (the three leaves 2 of F(8)), not an order on ℚ; 8 = 2·2·2
has no first factor 2, and κ needs one. An invariant partition would be canonical, as Gauss's classes (unit orbits, no
choice), and would hint at a group whose orbits have sizes d/rad(d); no computational use. In the arithmetic model
(ℤ/n with p-adic digits, nonzero digits mod p ↦ ℤ/(p − 1) by a discrete log) the copies are digit positions and κ is
"position of the last zero digit". For n = 2^k this is exactly Gauss: D(2^k) = {1, 2, …, 2^k}, d/rad(d) = φ(d), classes on
ℤ/8 = unit orbits {0}, {4}, {2, 6}, {1, 3, 5, 7}. Not in general (n = 3: unit orbits 1, 2 vs classes 1, 1, 1), and the
choice moves to the primitive roots.

## 6. Is there a group whose orbits are the classes? (Jan, 2026-11-25: "can we show no such group exists or find one?")

**State:** §6a–b written before `scripts/70_orbit_groups.wl` was run.

### 6a. Making the question meaningful, and two proofs

- **Trivial existence ✅.** Every partition of a finite set is the orbit partition of ∏_classes Sym(class). So "a group"
  always exists; the question only has content for a *natural* action, as in Gauss's (ℤ/n)^× acting on ℤ/n by
  multiplication. Two natural models: (F) the ideals of the Pratt forest with the forest automorphisms Aut(F(n)) and
  their subgroups; (A) ℤ/n with affine maps x ↦ ax + b (a a unit), in particular unit groups.
  A group H realises the theorem if its orbits have sizes {d/rad(d) : d ∈ D(n)} (as a multiset; the labels d can then
  be attached by size).
- **✅ (A) fails for every prime n = p ≥ 5.** 4 ≼ p for p ≥ 5 (p − 1 = 4, or p − 1 = 2m with m > 1 odd, whose tree contains
  another 2, so e₂(p) ≥ 2), so the class of 4 has size 2 and H is not trivial. A non-identity affine map of ℤ/p has at most
  one fixed point, so a non-trivial H has at most one orbit of size 1. But 1, 2 and p are in D(p) with d/rad(d) = 1: three
  classes of size 1. Contradiction.
- **✅ (F) fails for n = 8 with every subgroup of Aut(F(8)):** H-orbits lie inside Aut-orbits, whose sizes are 1, 3, 3, 1,
  but the class of 8 has size 4.
- **✅ (A) works for n = 2^k** (H = all units; D(2^k) = {2^j}, d/rad(d) = φ(d)) and for n = 1, 2, 3 (all classes of size 1,
  H trivial). **(F) works for n = 5**: the forest is 5 with two leaves 2 below it; swapping the leaves gives orbits
  1, 2, 1, 1 = sizes of the classes of 1, 2, 4, 5 in some order.

So neither model gives a uniform, Gauss-like explanation. What remains is to map out where each model works.

### 6b. Pre-registered computations

- **M1 🤔** (A), unit subgroups only (multiplication by H ≤ (ℤ/n)^×, all subgroups): the classes are realised for
  n ≤ 100 exactly when n ∈ {1, 2, 3, 4, 8, 16, 32, 64}. (Reason for the guess: all classes have size 1 only for
  n ≤ 3, since e₂(n) ≥ 2 puts 4 into D(n); unit orbits on the layer gcd(x, n) = e all have one size.)
- **F1 🤔** (F): Aut(F(n)) itself realises the classes for some n ≤ 64 (at least 5); for every multiple of 8 not even a
  subgroup can (a class is larger than every Aut-orbit, or the class sizes cannot be grouped into the Aut-orbits). The
  run reports three sets: Aut works; provably no subgroup; undecided (would need a subgroup search).

### 6c. Results

`data/70_output.txt`.

- **M1 ✅** exactly {1, 2, 3, 4, 8, 16, 32, 64} for n ≤ 100: unit groups realise the classes only for powers of 2 (where
  the theorem is Gauss's identity) and trivially for n ≤ 3.
- **F1 ✅, stronger than predicted.** Aut(F(n)) works for n ≤ 5, and for every 6 ≤ n ≤ 64 no subgroup of Aut(F(n)) can work:
  some class is too large to fit inside the Aut-orbits. Nothing undecided. The reason is visible at n = 6: the two
  leaves 2 sit at different places (one under 3, one at the root), so Aut(F(6)) is trivial, all orbits have size 1, and
  the class of 4 has size 2. Not proved for n > 64.
- **Both models together** realise the classes only for n ∈ {1, 2, 3, 4, 5, 8, 16, 32, 64} (n ≤ 64).

**Answer.** As literally stated ("a group whose orbits are the classes") the question is trivial: such a group always
exists. In the two natural models there is none, except in degenerate cases: affine maps of ℤ/n fail for every prime
n ≥ 5 (proved) and unit groups fail for all n ≤ 100 except powers of 2; forest automorphisms fail for n = 8 (proved) and
for every 6 ≤ n ≤ 64 (computed). So Σ_{d≼n} d/rad(d) = n is not an orbit count in either model; its proof is recursive
(the decomposition D(n) = ⊔ P^j D(n_j)), and the bijective version needs a choice (numbering of copies, or primitive
roots). A third natural model is not ruled out.

## 7. Wolfram code for d ≼ n (Jan: "jak zapsat d≼n filtr ve wolframu? pro klasickou identitu je to prostě smyčka přes Divisors[n]")

`scripts/71_pratt_divisors.wl`, `data/71_output.txt`; standalone, no paclet.

```wolfram
prattAddress[1] = 1;
prattAddress[n_] := prattAddress[n] = Times @@ ((#[[1]] prattAddress[#[[1]] - 1])^#[[2]] & /@ FactorInteger[n]);
prattDividesQ[d_, n_] := Divisible[prattAddress[n], prattAddress[d]];        (* d ≼ n *)
prattDivisors[1] = {1};                                                     (* analogue of Divisors *)
prattDivisors[n_] := prattDivisors[n] = With[{P = FactorInteger[n][[-1, 1]], k = FactorInteger[n][[-1, 2]]},
   Sort[Join @@ Table[P^j prattDivisors[(P - 1)^(k - j) n/P^k], {j, 0, k}]]];
rad[d_] := Times @@ First /@ FactorInteger[d];
Total[#/rad[#] & /@ prattDivisors[n]] == n                                  (* cf. Total[EulerPhi /@ Divisors[n]] == n *)
```

The generator is the decomposition D(P^k m) = ⊔_j P^j D((P−1)^{k−j} m) of the proof in §4. Checks: generator = filter
`Select[Range[n], prattDividesQ[#, n] &]` for n ≤ 2000, identity for n ≤ 10⁴; n = 10¹² + 39 has 15273 elements ≼ n,
computed in 0.14 s.

Multisets (Jan: "chybí mi multisetcomplement, abych odebral každé p−1 kde p|n ale ne všechny"); `scripts/72_multiset_phi.wl`:

```wolfram
msComplement[a_List, b_List] := Fold[DeleteCases[#1, #2, {1}, 1] &, a, b];      (* removes one copy per element of b *)
msIntersection[a_List, b_List] := Sort[Join @@ KeyValueMap[ConstantArray, Merge[{Counts[a], Counts[b]}, If[Length[#] == 2, Min[#], 0] &]]];
primeDivisors[n_] := If[n == 1, {}, First /@ FactorInteger[n]];
phiFromR[n_] := SuperparticularProduct[msComplement[R[n], primeDivisors[n] - 1]];   (* = EulerPhi[n], checked n <= 3000 *)
```

## 8. R(n) by totient descent? (Jan: "R[phi[n]] je vždy snazší než R[n], protože Phi[n] < n … nešel by udělat rekurzivní sestup… bude to pomalejší než náš … solver v pacletu?")

R(n) = R(φ(n)) ⊎ {p − 1 : p | n} (§5a) gives a recursion of depth H(n) ≈ e₂(n). For integers the paclet uses no search
at all (integers are prime-only, `MinimalSum` returns the Pratt tree in closed form), so the comparison is Pratt
recursion against φ-descent. Both need the factorisations of the same numbers p − 1 over the Pratt tree; smaller is
not easier, the cost is factoring.

**Pre-registered (before `scripts/73_phi_descent.wl`):**
- **D1 🤔** φ-descent gives the same list as the paclet (proved, implementation check, n ≤ 5000).
- **D2 🤔** Naive descent (`EulerPhi`, then `FactorInteger` of φ(n) from scratch at each level) is never faster than the
  paclet by more than a constant factor and is much slower (≥ 10×) on some n with large prime factors whose p − 1 are hard,
  because it re-factors products of the p − 1. Descent that carries the factorisation (φ(n) assembled from the
  factorisations of the p − 1) costs the same as the Pratt recursion.

**Results** (`data/73_output.txt`; post hoc `scripts/74_phi_descent_adversarial.wl`, `data/74_output.txt`):
- **D1 ✅** both descents give R(n) for n ≤ 5000.
- **D2 partly ❌.** Naive descent is 2.1–2.7× slower than the paclet on all four test sets (all n ≤ 10⁴, random
  25-digit n, primes near 10³⁰, products of two 18-digit primes); carrying the factorisation brings it to 1.0–1.5×. No
  case of ≥ 10× in the pre-registered sets. Post hoc, on purpose: n = q r with q, r tops of Cunningham chains of length L
  (13-digit start), where the Pratt recursion factors one semiprime and then only tests primality, while naive descent
  meets a semiprime at every level: ratio 1.7, 3.8, 5.1, 8.1 for L = 1 … 4 (all in milliseconds). The overhead grows with
  the number of levels that carry large primes, as expected; never a gain.
- **Fractions.** φ-descent says nothing new for rationals: prime-only rationals already have their least-sum list in
  closed form (the coordinates), and for the others the least sum is an optimisation over negative coordinates (price
  of division), which no homomorphism such as φ sees (4/3: coordinates 2¹(3/2)⁻¹, least sum {3}).
