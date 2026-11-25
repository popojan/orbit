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
