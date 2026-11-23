# 2026-11-22 — Products of (1 + 1/a): shortest and least-sum representations, the basis {p/(p−1)}, Cantor square roots

**Provenance:** Jan, 2026-11-22. Came up while looking for the Eudoxus-reals paper (Arthan 2004,
De Morgan's colonnade and fence; now in `papers/`). Jan's code:

```wolfram
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1
```

and a `FindInstance` search for the shortest `a` with `rep[a] == Prime[k]`.
**State of this file:** §1–3 were written before any script of this session was run; §4 holds the
results. Nothing committed yet (Jan's request).

---

## 1. Setting and what was known before the run

rep[a] = ∏ (1 + 1/a_i) − 1, so the order of a is irrelevant and rep[a] = q means
q + 1 = ∏ (a_i + 1)/a_i. Write ℓ(r) for the least number of factors with product r.

- **Existence.** m/n = ∏_{i=n}^{m−1} (i+1)/i for every rational m/n > 1 (telescoping, distinct a_i).
  `rep[Range[k]] = k` and `rep[Table[1,k]] = 2^k − 1` are the two extreme cases.
- **OEIS.** ℓ(N) for integer N is [A277608](https://oeis.org/A277608) (Myers 2016, from UKMT MOG 2016
  problem 5). With integer intermediate products it is A117497; the two first differ at N = 43.
  Checked against the b-file for N ≤ 600.
- **Lower bound.** ℓ(N) ≥ ⌈log₂ N⌉, since every factor is ≤ 2.
- **✅ Popcount theorem.** ℓ(N) = ⌈log₂ N⌉ ⟺ popcount(N) ≤ 2. Proof: for 2^m < N < 2^{m+1} with m + 1
  factors, let t = #{a_i ≥ 2}; then N ≤ 2^{m+1}(3/4)^t forces t ≤ 2. t = 1 gives a | 2^m, N = 2^m + 2^{m−j};
  t = 2 needs (1+1/a)(1+1/b) > 2 with 2 ≤ a ≤ b, so a = b = 2, N = 2^m + 2^{m−3}. Conversely
  2^i + 2^j = 2^i (1 + 1/2^{i−j}). Also checked on the b-file to N = 10000. Not stated in the OEIS entry;
  too short to count as new.
- **Upper bound.** ℓ(N) ≤ ⌊log₂ N⌋ + popcount(N) − 1, from (2c+1)/c = 2 · (1 + 1/(2c)).
- **Excess** e(N) = ℓ(N) − ⌈log₂ N⌉ first reaches 0, 1, 2, 3, 4, 5 at N = 2, 7, 23, 59, 479, 7603
  (b-file). Unboundedness 🤔 (counting heuristic only).
- **Reals.** With aₖ₊₁ ≥ aₖ² every real > 1 has a unique infinite product (Cantor 1869); rational ⟺
  eventually aₖ₊₁ = aₖ², from ∏_j (1 + x^{2^j}) = 1/(1 − x). Knopfmacher–Knopfmacher (1987) build ℝ from
  it; Weiss, `papers/weiss-2015-reals-survey-constructions.pdf`, §2.13.

## 2. Gate: shortest representations of primes, without Cantor's condition

Two readings of "representation of a prime p":
(A) Jan's convention rep[a] = p, i.e. product p + 1; (B) product p itself.

1. **Channel match.** ℓ and the minimal representations see the multiplicative and binary structure of
   the *product*. In (A) the product is p + 1, and primality of p is a statement about N − 1: an
   additive shift, a different channel. Expected: nothing beyond what N = p + 1 itself carries
   (parity, 2-adic valuation, popcount, smoothness).
   In (B) primality is visible, but only through Euclid's lemma: p divides ∏(a_i + 1), so some
   a_j ≡ −1 (mod p) in *every* representation. That is forced, not found.
2. **Tautology check.** Any "prime signature" in (A) must be compared against odd composites c with
   N = c + 1 in the same stratum (size, v₂(N), popcount(N)), otherwise it is a parity artefact
   (p + 1 is even for p > 2, and c + 1 is even too only for odd c; so compare with odd c).
3. **Literature.** A277608 has no comment on primes; nothing to check against.

## 3. Pre-registered hypotheses

- **P1 (reading A, channel test) 🤔.** Within strata (bit length of N, v₂(N), popcount(N)), the
  distribution of ℓ(N) for N = p + 1 is the same as for N = c + 1, c odd composite.
  *Confirm:* no stratum-level difference beyond noise (pooled χ² / permutation test, p > 0.05).
  *Falsify:* a stable difference that survives stratification.
  Data: A277608 b-file, N ≤ 10000.
- **P2 (reading B, structure) 🤔.** In every minimal representation of a prime p ≥ 3, the factor with
  p | a_j + 1 is the largest a_j.
  *Falsify:* a minimal representation where some other a_i exceeds it. Range: p < 2000.
- **P3 (reading B) 🤔.** ℓ(p) = ℓ(p − 1) + 1 for primes is *not* expected to hold always (A277608's
  remark on N = 43 = 2⁵·4/3·129/128 already suggests ℓ(43) = ℓ(42)); prediction: it fails for a
  positive proportion of primes. Not a fair pre-registration for 43 itself, which was seen first.

## 4. Results

**Outcome in one line:** P1 ❌ falsified as stated, but the whole difference comes from the residue of
N = p + 1 modulo 3 and 5 (post hoc), so the channel verdict of §2 stands; P2 ❌ falsified; P3 ✅.

### Tool

`scripts/MinimalRep.wl`: `MinimalRep[q]` (Jan's convention, product q + 1) and `MinimalProductRep[r]`,
both for any rational > 0 resp. > 1, option `"All" -> True` for every minimal representation
(nondecreasing a). Iterative deepening from ⌈log₂ r⌉; at depth k the next a runs from
max(previous a, ⌈1/(r−1)⌉) up to the largest a with (1+1/a)^k ≥ r (exact check, float only as a
guess); the last factor is solved directly, a = 1/(r−1). `scripts/00_check_minimalrep.wl`: equal to the
A277608 b-file for N ≤ 1000 (1.3 s in total); `MinimalRep[7602]` (excess 5, 18 factors) takes 0.1 s.
A first version with a float bound gave ℓ(569) = 12 instead of 11 (569 = 2⁹ · 10/9 · 5121/5120).

### P1 ❌ (pre-registered strata), explained post hoc

`scripts/01_primes.wl`, N = c + 1 with c odd in [3, 9999], permutation test within strata, 2000
permutations. T = Σ (sum of ℓ over primes − expected), negative = primes shorter.

| strata | T | null SD | p |
|---|---|---|---|
| bit length, v₂(N), popcount(N) (pre-registered) | −65.8 | 15.3 | < 0.0005 |
| + N mod 3 (post hoc) | −18.3 | 13.1 | 0.17 |
| + N mod 3, N mod 5 (post hoc) | −12.2 | 11.2 | 0.30 |

Mechanism: for p > 3, p + 1 ≢ 1 (mod 3), so p + 1 is divisible by 3 for half of the primes, more often
than c + 1 for odd composite c. A factor 3 is cheap (4/3, 3/2 ...): mean ℓ(N) − bit length is 2.14 for
3 | N against 2.36 and 2.35 for N ≡ 1, 2 (mod 3). The same with 5. So primality of p reaches ℓ(p + 1)
only through "p has no small prime factor", i.e. through N mod small primes; nothing is left over
at this sample size. A weaker leftover from 7, 11, ... would be the same mechanism.

### P2 ❌

Reading B, all minimal representations of every prime 3 ≤ p < 2000 (302 primes): for 81 of them, some
minimal representation has the factor with p | a_j + 1 *not* as the largest a. First:
23 = 2⁴ · 4/3 · 23/22 · 33/32. In the 1043 minimal representations of the first 100 primes, exactly one
a_j has p | a_j + 1 (🔬; two would need p² cancelled by the denominators, not observed).

### P3 ✅

Primes 3 ≤ p < 10000 (b-file): ℓ(p) − ℓ(p − 1) = +1 for 816, 0 for 383, −1 for 29. First zeros
43, 47, 107, 139, ... So ℓ(p) = ℓ(p − 1) + 1 fails for about a third of the primes in range, and
ℓ(p) < ℓ(p − 1) also happens.

### Verdict

Without Cantor's condition the shortest representations see the product, not its neighbour. In
reading A the only trace of the primality of p is the residue of p + 1 modulo small primes; in
reading B it is Euclid's lemma (one factor (mp)/(mp − 1)). Channel closed for primality; the
object itself (A277608, the popcount theorem, the excess) stays as a curiosity.

## 5. Canonical choice: minimal sum (post hoc, not pre-registered)

Jan: "co kdybychom jako kanonickou vzali prostě seznam s nejmenším součtem?" The pattern below was seen
in the data for N ≤ 40 *before* the proof; not pre-registered.

Any rule that picks one element from a finite set gives a canonical form. `MinimalProductRep` picks
the lexicographically first list among the shortest ones, which pushes the weight into the last
element (23: 1,1,1,1,3,13,896). Jan's `MinRep` (shortest, then smallest sum, then lexicographic) gives
1,1,1,1,4,10,22. Without the length condition, the list with the smallest sum can be longer than
ℓ(N): first at N = 33, where the shortest lists have length 6 and sum ≥ 37, and 1,1,1,1,2,4,10 has
length 7 and sum 20.

**✅ Theorem (minimal sum).** Let f be completely additive with f(1) = 0 and f(p) = f(p − 1) + p − 1
for primes p (f = 0,1,3,2,6,4,10,3,6,7,17,…; not found in OEIS, three searches including ones
without the first terms). Then for every integer N ≥ 2:
1. Σ aᵢ ≥ f(N) for every list with ∏ (1 + 1/aᵢ) = N;
2. equality holds iff every aᵢ + 1 is prime;
3. exactly one such list exists: the multiset obtained from N by factoring, then p ↦ p − 1 and factoring
   again (a Pratt tree without witnesses). In particular R(p) = R(p − 1) ∪ {p − 1}, R(mn) = R(m) ∪ R(n),
   and its length is A064097(N).

*Proof.* (i) f(m) ≤ 2m − 3 for m ≥ 2: f(2) = 1; for odd p, f(p) = p + f((p − 1)/2) ≤ 2p − 3;
f(uv) ≤ 2u + 2v − 6 ≤ 2uv − 3. (ii) For composite n + 1 = uv (u, v ≥ 2):
f(n + 1) ≤ 2u + 2v − 6 = n − ((u − 2)(v − 2) + 1) < n ≤ f(n) + n; for prime n + 1, f(n + 1) = f(n) + n
by definition. (iii) So f(N) = Σ [f(aᵢ + 1) − f(aᵢ)] ≤ Σ aᵢ, with equality iff every aᵢ + 1 is prime.
(iv) If every factor is p/(p − 1), then counting the prime q on both sides gives
mult(q) = v_q(N) + Σ_{p > q} mult(p) · v_q(p − 1). Only primes p > q can have q | p − 1, so the
multiplicities are fixed from the largest prime downwards, and the construction satisfies them. ∎

Checked against brute force over all lengths for N ≤ 40 (`scripts/02_min_sum_bruteforce.py`, same lists; `scripts/03_pratt_min_sum.py`) and the lemma
and product for N ≤ 3000.

*Reading.* The canonical form with minimal sum is the iterated factorisation of N through p ↦ p − 1.
It shows primality (N prime ⟺ the largest element is N − 1), but only because it *is* the
factorisation, so computing it is at least as hard as factoring. This matches the channel verdict
of §4: the representation answers multiplicative questions about the product, nothing more.

Jan's remark that `rep[Table[1, k]]` is prime exactly for k = 2, 3, 5, 7, 13, … lists the Mersenne primes,
because rep[1,…,1] = 2^k − 1; nothing new there.

**Considered and rejected:** "which multiplier m in a_j = mp − 1 occurs" — reading B, still Euclid's
lemma plus the rest of the product; no reason to expect more than the factorisation of the rest.

## 6. When does `MinRep[q]` end in q? (pre-registered before the run)

Jan's `MinRep[q] = First@SortBy[MinimalRep[q, "All" -> True], {Total@#, #} &]` (product N = q + 1;
shortest, then smallest sum, then lexicographic). Jan: "líbí se mi, že často na poslední pozici je přímo
číslo, o jehož reprezentaci jde … uměl bys dovodit, kdy ano, kdy ne?"

- **M1 ✅ (proof, no test).** Last = q ⟹ ℓ(q + 1) = ℓ(q) + 1. The factor (q+1)/q leaves a representation
  of q with ℓ(q+1) − 1 factors, so ℓ(q) ≤ ℓ(q+1) − 1; and ℓ(q+1) ≤ ℓ(q) + 1 always.
- **M2 🤔.** For q + 1 prime the condition of M1 is also sufficient.
- **M3 🤔.** For q + 1 composite, last = q exactly for q + 1 = 2^k + 1 with k ≠ 3 (2^k + 1 has popcount 2;
  its only shortest representation is 2^k · (1 + 1/2^k), except 9 = 2 · (3/2)² also).
- Range: q ≤ 2000.

### Results of §6 (`scripts/04_last_equals_q.py`, `data/04_output.txt`)

q ≤ 2000: `MinRep[q]` ends in q for 281 values.

- **M1 ✅** no violation (as proven).
- **M2 ❌.** Of the 303 q with q + 1 prime, 220 end in q. 78 fail M1's condition (ℓ(q+1) = ℓ(q), first
  q = 42, 46, 106, …). The condition holds but the last element is not q for 5:
  - q = 598, 1366: q is in the list, but a larger element sits above it (598: …, 6, 598, 896), because
    the cheapest shortest representation of q itself has an element > q;
  - q = 282, 838, 1278: a shortest representation through a = m(q+1) − 1 with m = 3, 2, 3 is cheaper
    (282: …, 12, 52, 848 with 848 = 3 · 283 − 1).
- **M3 ❌.** 61 composite q + 1 end in q: 33, 49, 65, 121, 129, 145, 161, 177, 217, 321, 361, … (766 is the
  only even one in range). Not only 2^k + 1. (The test of M3 in the first run had a bit bug,
  `n & (n−2)` for `(n−1) & (n−2)`; the classification above is from the corrected script.)

Reading: for `MinRep`, "last = q" ⟺ ℓ(q+1) = ℓ(q) + 1 *and* the cheapest shortest representation goes
through the factor (q+1)/q with all other elements ≤ q. The second part compares sums of competing
shortest representations recursively; I see no closed form, which fits `FindSequenceFunction` finding
nothing.

**✅ For `MinSumRep` the rule is clean:** the last (largest) element is P(q+1) − 1, P = largest prime
factor. The elements are p − 1 for the primes p of the tree of §5, and every prime below p in the tree
divides p − 1 < p, so the largest prime of the tree is P(q+1). Hence `MinSumRep[q]` ends in q ⟺ q + 1
is prime. Checked for q ≤ 5000 (`scripts/05_check_minsumrep.wl`).

## 7. Rationals (Jan: "co MinSumRep i MinRep dělají pro racionály")

`scripts/06_rationals.wl`, `data/06_output.txt`.

- **`MinRep`** works unchanged for rational q > 0 (the search never used integrality); only Jan's
  pattern `q_Integer` has to become `q_?Positive`. "Last = q" has no meaning there.
- **`MinSumRep`.** Extend f additively, f(m/n) = f(m) − f(n). The proof of §5 (iii) still gives
  Σaᵢ ≥ f(r), equality iff every aᵢ + 1 is prime. But such a "prime-only" representation need not
  exist: counting each prime top-down forces the multiplicities (as in §5 (iv)), and one of them can be
  negative. 4/3 is the smallest example: the 3 in the denominator would need a prime p > 3 with
  3 | p − 1 in the numerator, and there is none. Among the 277 reduced m/n ∈ (1, 2) with n ≤ 30, 28 are
  prime-only. In the other cases `MinSumProductRep` does a branch-and-bound search over all lengths,
  with bound max(f(rest), a · factors still needed); f(r) can be negative (f(4/3) = −1), so the bound is
  weak, and the search is only practical for small denominators.
- The two can differ: q = 15/7 (product 22/7) gives `MinRep` 1, 2, 21 (sum 24) and `MinSumRep`
  1, 4, 7, 10 (sum 22; 8 = 7 + 1 is not prime). The search agrees with an independent Python brute
  force for q ∈ {1/3, 2/3, 2/5, 3/5, 4/5, 2/7, 5/7, 15/7}.
- Open: uniqueness of the minimal sum outside the prime-only case (ties broken lexicographically).

## 8. Uniqueness of the minimal sum for rationals; the family q = k/(k+1) (pre-registered before the run)

Jan: "To otevřené je důležité, pro případnou volbu kanonické reprezentace" and, on
`Table[{k/(k + 1), MinRep[k/(k + 1)], MinSumRep[k/(k + 1)]}, {k, 1, 20}]`: "čekal bych v tom nějakou
strukturu nebo vztah k Min[Sum]Rep[k], ale nějak ji tam nevidím".

- **K1 ✅ (proof, no test).** Write R(n) for the integer tree multiset of §5. A prime-only representation
  of m/n (lowest terms) exists ⟺ R(n) ⊆ R(m) as multisets, and then it is R(m) ∖ R(n). The top-down
  recursion mult(q) = v_q(r) + Σ_{p>q} mult(p) v_q(p − 1) is linear in (v_q(r))_q, so the forced
  multiplicities of m/n are those of m minus those of n.
- **K2 🤔.** For Jan's family the product is (2k+1)/(k+1), so `MinSumRep[k/(k+1)]` should be compared with
  `MinSumRep[2k]` ∖ `MinSumRep[k]` (Jan's convention), not with `MinSumRep[k]`. By K1 they agree when
  `MinSumRep[k]` ⊆ `MinSumRep[2k]`. Prediction: this is rare (k + 1 and 2k + 1 are coprime, so the trees
  can share only primes reached through p − 1), and outside it there is no simple relation.
- **U1 🤔.** The minimal sum is attained by exactly one list for every rational r > 1.
  *Falsify:* a rational with two lists of the same minimal sum. Range: reduced m/n ∈ (1, 4), n ≤ 24,
  plus Jan's family k ≤ 40.

### Results of §8

**U1 ❌.** `scripts/07_uniqueness.py` (556 rationals; one, 83/23, took > 20 s) found 14 ties, all one
swap: 20/9 = 2 · 10/9 = (4/3)² · 5/4, lists {1, 9} and {3, 3, 4}, both of sum 10 (the forced multiplicity
of 3 in 20/9 = 2²·5/3² is −2 + 0, so no prime-only list exists). Exhaustive check
`scripts/09_tie_atoms.py` (every multiset of sum ≤ 45, grouped by product; within that bound the list
is complete): 8113 tie products, generated by three primitive ties (no common element):

| product | sum | lists |
|---|---|---|
| 20/9 | 10 | {1, 9}, {3, 3, 4} |
| 112/81 | 30 | {3, 27}, {6, 9, 15} |
| 135/52 | 31 | {1, 4, 26}, {2, 2, 13, 14} |

plus powers of the first (400/81: three lists, 8000/729: four, …). So the minimal sum alone is **not**
a canonical form for rationals; it needs a tie-break. 🔬 In all 8113 tie products the *shortest*
minimal-sum list is unique, so (sum, length) decides and lexicographic order is never needed (sum ≤ 45).
For two factors this is a proof: a + b = c + d and (a+1)(b+1)/(ab) = (c+1)(d+1)/(cd) force ab = cd.
Note: Wolfram's `Sort` orders lists by length before comparing elements, so Jan's
`SortBy[…, {Total@#, #} &]` and the `OrderedQ` tie-break in `minSumSearch` are already
(sum, length, lexicographic).

**K2 ✅.** `scripts/08_family_k_over_k1.wl`: `MinSumRep[2k]` ⊇ `MinSumRep[k]` for k ≤ 2000 only at
k = 1, 3, 7, 15, 47, 95, 127, 159, 191, 383, 767, 959, 1023, 1151, 1535, 1919, all with k + 1 a
{2, 3, 5}-smooth number (the tree of k + 1 then has only the elements 1, 2, 4, which the tree of 2k + 1
usually contains); there `MinSumRep[k/(k+1)]` = difference, as K1 says. Elsewhere no relation was
expected and none was seen. Multiplicativity lives on the product side, q + 1, not on q.

**Post hoc 🔬.** For a prime numerator p, every minimal-sum list of p/n contains p − 1 (173 rationals,
`scripts/10_largest_numerator_prime.py`, no exception; no proof). This is the structure in Jan's table:
for 2k + 1 prime, `MinSumRep[k/(k+1)]` = {2k} ∪ minimal-sum list of 2k/(k + 1), e.g.
k = 11: {3, 4, 10, 22} = {22} ∪ {3, 4, 10}, the list for 11/6 (row k = 5). For composite numerators
the analogue fails trivially ((n+1)/n is the single factor n).

## 9. Farey check and where the minimal-sum form lives

Jan: over `Rest@FareySequence[14]`, `MinRep` has at most 3 elements; `MinSumRep` only up to Farey 11.
Confirmed (`scripts/11_farey_lengths.wl`): `MinSumRep` first has 4 elements at 11/12 (product 23/12,
{3, 4, 10, 22}), 5 elements from Farey 13 (6/13, 9/13, 10/13, 12/13). Prime-only fractions are 9/32
(Farey 10) down to 11/64 (Farey 14).

Where the properties live: for integers the minimal-sum list *is* the Pratt tree of N with
multiplicities (nodes p, children = prime factors of p − 1), written as {p − 1}. Length = number of
nodes, largest element = P(N) − 1, nesting depth = height of the Pratt tree = longest prime chain
p₁ | p₂ − 1, p₂ | p₃ − 1, … ending at a prime of N (Ford–Konyagin–Luca, *Prime chains and Pratt trees*,
GAFA 20 (2010), arXiv:0904.0473). §5 is then a variational characterisation: among all factorisations
of N into factors (a+1)/a, the Pratt tree is the unique minimiser of Σ(p − 1). Novelty not checked.
On rationals the nice properties hold only on the prime-only monoid generated by p/(p − 1) (K1).

## 10. The operation x ⊕ y = x + y + xy (post hoc, Jan's questions of 2026-11-23)

`scripts/12_union_powers_of_two.wl`, `scripts/13_oplus_basis.wl`, outputs `data/12_output.txt`, `data/13_output.txt`.

- rep[A ⊎ B] = rep[A] ⊕ rep[B] for any lists, x ⊕ y = (1 + x)(1 + y) − 1; rep[a] = 1/a₁ ⊕ 1/a₂ ⊕ … (an
  "Egyptian fraction" for ⊕). Jan's example: rep[MinSumRep[2^p] ⊎ MinSumRep[2^q]] / 2^min(p,q) =
  2^max(p,q) + 2^|p−q| + 1 (p, q ≤ 25), from 2^p ⊕ 2^q = 2^p + 2^q + 2^{p+q}; nothing specific to primes.
- **✅ Union law.** If x + 1 and y + 1 are prime-only, MinSumRep[x] ⊎ MinSumRep[y] = MinSumRep[x ⊕ y]: the
  union is prime-only with sum f(x+1) + f(y+1) = f((x+1)(y+1)), the lower bound, attained uniquely.
  **❌ in general:** x = 1/3, y = 1/2 give x ⊕ y = 1, union {2, 3} (sum 5), MinSumRep[1] = {1}. Farey 7:
  134 of 324 pairs fail, 0 of the 25 prime-only pairs. In general only S(x ⊕ y) ≤ S(x) + S(y).
- **✅ Basis.** {p/(p − 1) : p prime} is a basis of the multiplicative group ℚ_{>0}: p = (p/(p−1)) · (p − 1)
  with p − 1 a product of smaller primes, so the change from the prime basis is unitriangular. Every
  rational r > 0 is uniquely ∏ (p/(p−1))^{e_p}, e_p ∈ ℤ; e = the forced multiplicities of §5 (iv);
  prime-only ⟺ all e_p ≥ 0; f(r) = Σ e_p (p − 1) is linear in e. Examples: 4/3 = 2 · (3/2)^{−1},
  20/9 = 2² (3/2)^{−2} (5/4). In ⊕ language: seeds 1/(p − 1) and their ⊕-inverses −1/p generate every
  rational > −1, uniquely. Round trip checked on 2000 random rationals.
- **Generation.** Unit fractions {1/a} generate all positive rationals under ⊕ (telescoping), but there
  is no minimal generating set: 1/a = 1/(2a+1) ⊕ 1/(2a). Finitely many seeds never suffice (finitely many
  primes). The seeds 1/(p − 1) are the atoms of the prime-only monoid, which is free on them.
- **Superparticular ratios.** The factors (a + 1)/a are the superparticular (epimoric) ratios of tuning
  theory. 4/3 is a product of three of them in 26 ways (`repSearch[4/3, 3, 1, True]`), among them
  9/8 · 10/9 · 16/15, 10/9 · 11/10 · 12/11 and 5/4 · 36/35 · 28/27 (Ptolemy's and Archytas' tetrachords,
  attribution from memory). The basis above is 2, 3/2, 5/4, 7/6, 11/10, …: octave, fifth, major third, …;
  4/3 = 2 · (3/2)^{−1} is "a fourth = an octave minus a fifth".

## 11. Restricted seeds (Jan: "co kdybychom přidali nějaké omezení na jmenovatel jednotkového zlomku (např. že je prvočíselný), nebyla by nejmenší množina jednoznačná?")

`scripts/14_prime_denominator_seeds.wl`, `data/14_output.txt`.

- **✅ No atoms.** Every rational r > 1 is s · t with 1 < s, t < r rational. So if a set G of seeds
  generates *all* of ℚ_{>1} (all q > 0 under ⊕), every g ∈ G is a product of generated elements smaller
  than g, hence of seeds other than g: G ∖ {g} still generates. No generating set of all of ℚ_{>1} is
  minimal, whatever the restriction on the denominators. Uniqueness and full coverage exclude each other.
- **✅ Prime denominators.** {(p + 1)/p : p prime} is also a basis of ℚ_{>0}: for p ≥ 5 the largest prime
  of (p+1)/p is p (in the denominator), and 3/2, 4/3 span the {2, 3} part (exponent matrix of det −1;
  computed det −1 for the first 50 primes). So under ⊕ the seeds 1/p generate a free monoid, its unique
  minimal generating set is the seeds themselves, but it misses a lot: an integer N is reached iff
  N = 2^a 3^b (the coordinate at the largest prime P ≥ 5 of N is −v_P(N) < 0). Checked for N ≤ 100: 2, 3,
  4, 6, 8, 9, 12, 16, 18, 24, 27, … Even 5 (Jan's q = 4) and 5/4 are out.
- The seeds 1/(p − 1) of §10 do better: free as well, and every integer is reached (99/99 for N ≤ 100).

## 12. Signed seeds, and a faster least-sum search via defects (pre-registered before the solver was written)

Jan: "nechápu, proč říkáš, že inverze semínek nejsou reprezentace.. je-li i tak rozklad jednoznačný, můžu
inverze semínek považovat za doplnění původní množiny semínek … nebo se tam rozbije ta algebraická
struktura?" — Nothing breaks. The ⊕-inverse of the seed 1/(p − 1) is −1/p, i.e. the factor
(p − 1)/p = 1 + 1/(−p): allowing inverses means allowing negative a (a ≠ −1). Every positive rational is
then uniquely a multiset over {p − 1} ∪ {−p} with not both p − 1 and −p, computed by factorisation
alone: a canonical signed representation of all of ℚ_{>0}. What is lost: factors < 1, rep values in
(−1, 0), and "least sum" (Σa can be negative). The least-sum search exists only because a > 0.

**Reformulation ✅ (step (iii) of §5 as an identity).** For any positive list,
Σ aᵢ = f(r) + Σ d(aᵢ), with the defect d(a) = a − f(a + 1) + f(a) ≥ 0, = 0 iff a + 1 is prime.
In the basis of §10 a factor (a+1)/a has coordinates c(a) = e(a + 1) − e(a); seeds (a + 1 prime) have
c = unit vector and d = 0. So the least sum is f(r) + min Σ_{a∈D} d(a) over multisets D of factors with
a + 1 composite such that e(r) − Σ_{a∈D} c(a) ≥ 0 componentwise; seeds fill the rest for free. A factor
with c(a) ≥ 0 and d(a) > 0 is never used (seeds give the same vector cheaper).

**Design data** (`scripts/15_defect_growth.py`, `data/15_output.txt`): the least defect over a ∈ [2^k, 2^{k+1}),
a + 1 composite, grows fast (4 at a = 3, 215 at a = 5757, 56364 at a ≈ 1.7·10⁶), but the only proven lower
bound is d(a) ≥ 1 + f(a) (for a + 1 = 2m, from f(m) ≤ 2m − 3); long Cunningham-type chains make f(m)
close to 2m. So the solver restricts candidates to a ≤ A = 2^17, which is an assumption, tested below.

- **S1 🤔 (agreement).** On every test rational where the existing exact search finishes, the defect
  solver returns the same least sum. Test set: the 556 rationals of §8 (`07_uniqueness.py`) and the
  non-prime-only fractions of Farey 14. *Falsify:* any difference.
- **S2 🤔 (speed).** Median speed-up ≥ 10× on that set; 83/23 (> 20 s in §8) in < 1 s.
- **S3 🤔 (small defect sets).** |D| ≤ 3 for every optimum in the test set.

### Results of §12 (`scripts/16_defect_solver.py`, `scripts/17_defect_vs_exact.py`, `data/17_output.txt`)

- **S1 ✅.** 455 non-prime-only rationals (the §8 set plus Farey 14): no disagreement with the exact
  search, neither in the least sum nor in the full list of optimal lists (ties included).
- **S2 ✅ on the test set, ❌ beyond it.** Median speed-up 40×; 83/23 and 355/113 in < 1 ms. But the
  solver is not uniformly faster: its slowest case in the set is 25/22 (1.2 s, where the old search was
  quick), and 1001/997 did not finish in 13 min (killed). Cause: the search fixes the largest negative
  coordinate first, without memoising states, and the cap grows ×4; a large prime with coordinate −1
  (997) has only expensive candidates and many orderings of them are explored.
- **S3 ✅.** At most 3 factors with a + 1 composite in any optimum of the set.
- Not yet ported to Wolfram; memoisation over residual vectors is the obvious next step.

## 13. Signed representation (Jan, 2026-11-23)

`scripts/SignedRep.wl` (`SignedCoords`, `SignedRep`, `SignedAddress`, `FromSignedAddress`),
`scripts/18_signed_rep.wl`, `data/18_output.txt`. Jan's `rep` works unchanged with negative a.

- ✅ `rep[SignedRep[q]] == q` for 3000 random q > −1; never both p − 1 and −p; for integers
  `SignedRep` = `MinSumRep` (q ≤ 2000).
- **Coverage.** Exactly ℚ ∩ (−1, ∞): q > −1 ⟺ q + 1 > 0, and every factor (a+1)/a with a ∉ {0, −1} is
  positive. q ≤ −1 is out (a = −1 would be the factor 0).
- **"Ternary digit per prime" (Jan's idea).** Not enough: e_p is any integer (4 = 2², e₂ = 2; 11/9 has
  e₃ = −2). In Farey 20, 73 % of the q have all |e_p| ≤ 1. The natural "number" is the address
  T(q) = ∏ p^{e_p}, the coordinates read in the prime basis; T is a group automorphism of ℚ_{>0}
  (unitriangular), round trips checked both ways (3000 each). For integers T(N) = product of the primes
  of the Pratt tree with multiplicity: T(33) = 2640 = 2⁴·3·5·11.
- **Partial products** are positive, but not monotone, not even in absolute value or in log:
  factors > 1 and < 1 mix.
- **Least sum** has no role here: the signed list is unique, so nothing is chosen. It matters only
  if one insists on a > 0.
- **Classical vs signed (Jan: "o kolik je tahle reprezentace jiná, než klasický čitatel a jmenovatel …
  jaké je tam ALE?").** Both are one signed integer per prime (lowest terms: v_p(r) ∈ ℤ, never in both
  numerator and denominator), related by the unitriangular automorphism T; same information. The
  difference is sparsity and cost:

| set | mean #nonzero, classical | signed | mean Σ\|exp\|, classical | signed | signed sparser | equal |
|---|---|---|---|---|---|---|
| Farey 30 | 2.84 | 3.42 | 3.86 | 3.91 | 23 % | 28 % |
| 3000 random, num, den ≤ 10⁶ | 5.07 | 9.74 | 6.19 | 12.38 | 1 % | 2 % |
| integers N ≤ 10⁴ | 3.43 | 5.21 | 4.20 | 16.02 | 7 % | 16 % |

  The signed coordinates are denser on average (they carry the whole Pratt tree), and computing them
  needs the factorisation of every p − 1 down the tree, not only of numerator and denominator.
  They are sparser exactly on products of few seeds, e.g. p/(p − 1) has one coordinate.

**Both directions** (Jan: "rozloží i podíl dvou prvočísel? nebo naopak najdeme případy, kdy to z
composites udělá primes?"; `scripts/19_sparse_both_ways.wl`, `data/19_output.txt`). T maps the seed
p/(p − 1) to the prime p, so the "primes" of the signed basis are the seeds, and sparsity is reshuffled,
not gained. p/q for the first 40 primes: mostly 4–6 signed coordinates (mode 5), 2 only for 40 of 1560,
when one prime lies in the other's Pratt tree (23/47 → {2: −1, 47: −1}, since 47 − 1 = 2·23), 1 only for
3/2 and 2/3. Conversely 435/434 = 3·5·29 / (2·7·31), six primes classically, is two seeds:
(29/28)·(30/31); one seed p/(p − 1) has 2–4 primes classically (31/30: 31, 2, 3, 5).

## 14. More structure on the group; doubling and the egypt square roots (Jan, 2026-11-23)

Jan: "napsal jsi multiplikativní grupa, tím je řečeno vše, nebo tam lze ještě hledat nějaké zajímavé
algebraické podobjekty? … sloučením (zdvojením) jedné a téže reprezentace vznikne reprezentace x(x+2)
.. což mi připomnělo propojení egyptských zlomků a pell" (egypt/doc/sqrt.pdf).

- As an abstract group ℚ_{>0} is free abelian of countable rank; nothing more there. The structure is
  in the extra data: (a) the change of basis is unipotent: with v = prime exponents and N the locally
  nilpotent map p ↦ (exponents of p − 1), v = (I − N) e, so e = Σ_k N^k v, and N^k v are the primes at
  depth k of the Pratt tree (height = first k with N^k v = 0); (b) homomorphisms to ℤ: f = Σ (p−1) e_p
  (the least-sum bound) and L = Σ e_p (length; A064097 on integers), with their kernels; (c) two cones:
  the order cone r > 1 (all positive lists) and the simplicial cone e ≥ 0 (prime-only), searches and
  ties live in between; (d) ⊕-powers: x ⊕ x = x(x + 2) = (1 + x)² − 1 doubles e.
- ⊕-squares are exactly the q with q + 1 a square (T is ℤ-linear). Pell x² − Dy² = 1 ⟺ Dy² = (x−1) ⊕ (x−1):
  a restatement, no Pell information gained.
- **✅ The ⊕-square root is an infinite Cantor product** (`scripts/20_sqrt_cantor_chebyshev.wl`):
  √((n+2)/n) = ∏_{k≥0} (1 + 1/q_k), q₀ = n + 1, q_{k+1} = 2q_k² − 1 = T_{2^k}(n + 1). Proof: s_k = (q_k+1)/(q_k−1)
  satisfies s_k = (1 + 1/q_k)² s_{k+1} and s_k → 1. Since q_{k+1} ≥ q_k² it is Cantor's canonical product.
  Jan's doubling sits in the recursion: q_{k+1} − 1 = 2 · ((q_k − 1) ⊕ (q_k − 1)). With Pell,
  √D = ((x − 1)/y) ∏ (1 + 1/T_{2^k}(x)), and T_{2^k}(x) is the x-coordinate of (x + y√D)^{2^k}.
  Checked: n = 1, 2, 3 and D = 2, 3, 5, 7, 13.
- The egypt series of sqrt.pdf passes exactly through these products: (1/n) Σ_{i ≤ 2^K − 1} a(n, i) =
  ∏_{k<K} (1 + 1/q_k) (n ≤ 6, K ≤ 5). Not new in substance: the paclet's `EgyptSqrt` collapse identity
  E_k = (T_{k+1}(x) − 1)/(y U_k(x)) with the classical U_{2^K−1} = 2^K ∏_{j<K} T_{2^j} gives it. New is
  only the reading as a ⊕-square root / Cantor expansion.

## 15. Convergence of the ⊕-square root (Jan: "jak rychle by odmocnina konvergovala? … v normální bázi musíme řešit pell … tady ne?")

`scripts/21_sqrt_convergence.wl`, `data/21_output.txt`. Hypotheses stated in chat before the run: error
~ 1/T_{2^K}(x), digits double per factor; Pell needed only to make the q_k integers. Both ✅.

- The identity √((x+1)/(x−1)) = P_K · √((q_K+1)/(q_K−1)) holds for every real x > 1, so
  P_K < √((x+1)/(x−1)) < P_K (q_K+1)/(q_K−1): a free bracket (checked D = 2, 13).
- Correct digits after K factors ≈ 2^K log₁₀(x + √(x² − 1)): D = 2 (x = 3) 1.1, 2.6, 5.7, 11.8, 24, 48.5;
  D = 13 (x = 649) 5.4, 11.6, 24, 49, 98.8, 198.4; D = 61 (x = 1766319049) 17.9, 37, 75.2, 151.6.
- Without Pell (x = (D+1)/(D−1), any D, rational q_k, factors no longer superparticular): the same
  doubling, but from a far worse start, x + √(x² − 1) ≈ 1 + 2/√D: D = 13 reaches 15 digits at K = 6 (198 with
  Pell), D = 61 reaches 6 (≈ 600). Pell is a head start of about log₂ of the ratio of the two
  logarithms (≈ 7 doublings for D = 61), not a different rate.
- **It is Newton.** ((x−1)/y) P_K = (x_N − 1)/y_N and K Newton steps t ↦ (t + D/t)/2 from x/y give x_N/y_N,
  N = 2^K, (x_N, y_N) the N-th Pell power (D = 2, 3, 5, 7, 13, 61, K ≤ 5). The Cantor product and Newton
  are the lower and upper sides of the same Pell power; x_{2m}/y_{2m} = (x_m/y_m + D y_m/x_m)/2 is the
  algebra. No speed-up over the paclet's `BabylonianSqrt`; the ⊕ basis plays no role in the computation.
- "⊕ is cheap in our basis": only once the coordinates are known, and getting them costs the
  factorisation of the whole Pratt tree; x ⊕ y = x + y + xy is cheaper in plain arithmetic.

## 16. Paclet module `SuperparticularProducts` (implemented 2026-11-23, uncommitted)

Decision (Jan, 2026-11-23): functions take the product r = q + 1 ("bude lepší brát r = q + 1"). Jan's
rep[a] is `SuperparticularProduct[a] - 1`; the list for q is the list for r = q + 1 (all ones ↔ r = 2^k,
the empty list ↔ r = 1, the identity).

- File `Orbit/Kernel/SuperparticularProducts.wl`, context ``Orbit` `` with a `Private` part (as
  `RationalLift.wl`), `Get` in `Orbit.wl`; tests `Tests/SuperparticularProducts.wlt` written first.
  Prefix avoids clashes with `CanonicalRep`, `MinimalEgyptianRep`.
- API: `SuperparticularProduct[a]` (any nonzero a ≠ −1); `SuperparticularRepresentation[r, Method -> "Signed" |
  "MinimalSum" | "Shortest", "All" -> False]` ("Signed" default; "MinimalSum" = Pratt tree / prime-only
  closed form, else exact branch and bound; "Shortest" = (sum, length, lex) among the shortest);
  `SuperparticularCoordinates[r]`, `FromSuperparticularCoordinates[assoc]`; `SuperparticularAddress[r]`,
  `FromSuperparticularAddress[t]`; `CantorProductExpansion[x, K]` (greedy, a_{k+1} ≥ a_k²);
  `SuperparticularSqrt[{x, y}, K]` / `SuperparticularSqrt[r, K]` returning the `Interval` of Prop. 8.1.
- Tests: lengths vs A277608 (N ≤ 100); `MinimalSum` length vs an independent A064097 recursion and brute
  force (N ≤ 30); the 20/9 tie; random round trips; T(xy) = T(x)T(y), T(p/(p−1)) = p; coordinates additive;
  sqrt bracket contains `Sqrt[D]`, equals `ChebyshevT`/`ChebyshevU` form and the lower bound of `EgyptSqrt`
  at k = 2^K − 1.
- The defect solver of §12 only as an optional `Method -> "Defect"`, after memoising residual vectors
  (completeness for a ≤ A unproven; 1001/997 did not finish).
- Steps: API and usage → tests → move session code → `make test` → `Orbit.wl` → README and STATUS.

**Done (2026-11-23).** `Orbit/Kernel/SuperparticularProducts.wl`, loaded from `Orbit.wl`;
`Tests/SuperparticularProducts.wlt`, 47 tests written before the module (2/47 passed without it, the two
that check rejection of invalid input). `make test`: 631/631. One test was wrong, not the code: the sqrt
bracket at k = 5 is 3·10⁻⁹⁹ wide and `IntervalMemberQ[…, Sqrt[13]]` runs out of extra precision; the
tests now compare lo² < D < hi² exactly. The defect solver of §12 is not in the module. The symbols
``Orbit`r`` and ``Orbit`t`` that cause `::shdw` warnings in `-code` sessions come from older modules, not
from this one.

## 17. Square root in the group, returned as a representation (prototype, post hoc)

Jan: "čekal, že v pacletu bude funkce, které dám superparticularrepresentation a požádám o odmocninu …
a požadovanou přesnost a na výstupu bude efektivně spočtená reprezentace … počítáme standardní
odmocninu a až pak převádím výsledek?"

`SuperparticularSqrt[r, k]` evaluates no square root: x = (r+1)/(r−1), then k times P ← P(1 + 1/q),
q ← 2q² − 1, in exact rationals, and returns Interval[{P, P(q+1)/(q−1)}]. It returns the value, not the
list; and for non-integer x the q_k are rational, so the factors are not superparticular.

Prototype `scripts/22_sqrt_representation_prototype.wl` (`data/22_output.txt`), target 50 digits:
- r a square (all coordinates even; visible from the list: every multiplicity even): halve the
  multiplicities. Exact, < 1 ms: 4 → {1}, 9/4 → {2}, 100/49 → {−7, −3, 1, 4}.
- otherwise √r = c · ∏ (1 + 1/T_{2^k}(x)) with (x, y) the Pell solution for D0 = squarefree part of
  numerator·denominator, c = s(x−1)/(n y) rational (√r = (s/n)√D0). Output list = signed list of c ∪
  {T_{2^k}(x)}, K = ⌈log₂(digits / log₁₀(x + y√D0))⌉ factors. All < 1 ms here:
  2 → {3, 17, 577, …} (c = 1), 7 → {1, 6} ∪ {8, 127, 32257, …}, 5/3 → {4, 31, 1921, …} (c = 1),
  10/7 → {−7, −3, −3, 1, 4, 4} ∪ {251, 126001, …}, 61 → {−761, −19, −5, −5, 1, 2, 2, 2, 2, 6, 12, 126} ∪
  {1766319049, …}. Achieved 57–98 digits for 50 requested (the doubling overshoots).
- Costs: Pell (continued fraction of √D0, solution size can be exponential in √D0), the signed list of
  c (factoring x − 1, y and their Pratt trees), then K squarings. The tail is kept as Cantor factors: its
  signed form would need the factorisation of T_{2^k}(x), hopeless for large k.
- The list is not the greedy Cantor expansion of √r and not a signed list; it is "signed finite part
  + Cantor tail", canonical once the fundamental Pell solution is fixed.

## 18. Without Pell; efficiency of `SuperparticularSqrt` as a Dedekind cut (Jan, 2026-11-23)

Jan: "co znamená 'ocas nebude superparticulární' … raději bych se obešel bez pell … jak efektivní je
SuperparticularSqrt[r, k] jako nástroj pro nalezení dedekindova řezu v porovnání s metodami, které už v
pacletu byly … SuperparticularSqrt[13, 10] - Sqrt[13] // N vrátí chybu v řádu 10^(-308)".

- **"Not superparticular" made precise.** Each factor 1 + 1/q_k is rational and has a signed list, but for
  rational x = u/v it is (U_k + v^{2^k})/U_k with U_k the numerator of T_{2^k}(u/v), not one (a+1)/a; its list
  needs the factorisation of U_k (and of 2U_{k−1}², since q_k + 1 = 2q_{k−1}²), numbers that grow doubly
  exponentially, like Fermat numbers. **✅ Integer x needs Pell:** √r = c√((x+1)/(x−1)) with rational c and
  integer x means x² − 1 = D0·w² with D0 the squarefree part, and then w is an integer: x² − D0 w² = 1. So a
  cheap *list* for √r needs a Pell solution (any one); a cheap *value* does not.
- **10⁻³⁰⁸ is machine underflow:** `N[iv - Sqrt[13]]` gives ±`$MinMachineNumber`. The true width of
  `SuperparticularSqrt[13, 10]` is 10⁻²⁵²·¹⁶, as predicted (2¹⁰ log₁₀(7/6 + √13/6) = 253.3).
- **Greedy Cantor of √D** (`scripts/23_greedy_cantor_sqrt.wl`) locks into a_{k+1} = 2a_k² − 1 from the start for
  D = 2, 3, from a₂ for 5, at the Pell x for 13 ({1, 2, 5, 649, …}) and 61 (…, 761, 1766319049, …), not within
  9 terms for 7. It needs √D numerically, so it does not avoid the work. Post hoc observation.
- **Benchmark** (`scripts/24_sqrt_benchmark.wl`, `data/24_output.txt`), √13, ~10⁵ digits, mean of 3 runs; all
  brackets are exact Dedekind cuts (lo·hi = 13):

| method | time | digits | denominator digits | digits/den |
|---|---|---|---|---|
| SuperparticularSqrt[{649, 180}, 15] (Pell) | 7.5 ms | 102015 | 51008 | 2.00 |
| NestedChebyshevSqrt[13, (x−1)/y, {2, 5}] (Pell) | 6.7 ms | 102015 | 51008 | 2.00 |
| BabylonianSqrt[13, 18/5, 14] | 12.1 ms | 102015 | 51008 | 2.00 |
| BabylonianSqrt[13, 649/180, 13] | 11.9 ms | 102015 | 51008 | 2.00 |
| SqrtInterval[13, 32200] (EgyptSqrt) | 16.7 ms | 100249 | 50125 | 2.00 |
| NestedChebyshevSqrt[13, 1, {1, 7}] | 22.9 ms | 69250 | 101407 | 0.68 |
| SuperparticularSqrt[13, 18] (no Pell, x = 7/6) | 57.3 ms | 64849 | 94963 | 0.68 |
| SuperparticularSqrt[13, 19] (no Pell, x = 7/6) | 143.9 ms | 129698 | 189925 | 0.68 |

  The Pell-based methods return the *same* rationals (18/5 → Newton → 649/180). The current
  `SuperparticularSqrt[r, k]` is 5–10× slower and its numbers 3× larger: x = (r+1)/(r−1) is the worst start
  (prefactor 1).
- **Pell-free start** (`scripts/25_sqrt_prefactor_start.wl`): √D = (p/q)√((x+1)/(x−1)) with
  x = (Dq² + p²)/(Dq² − p²) for a lower approximation p/q. At k = 15: p/q = 1 (x = 7/6) 8105 digits, ratio
  0.68; p/q = 3 = ⌊√13⌋ (x = 11/2) 34004 digits, **ratio 2.00**; 7/2 (x = 101/3) 59903, ratio 1.59; 18/5
  (x = 649, the Pell one) 102015, ratio 2.00. So `IntegerSqrt` gives the optimal quality without Pell; Pell
  is a head start of about log₂(3.11/1.04) ≈ 1.6 doublings here.

## 19. Does greedy Cantor of √D always reach a Pell solution? (pre-registered before the run)

Jan: "opravdu na pell řešení narazí cantorův rozvoj vždy? jak daleko v porovnání s délkou periody CF
kvadratického iracionálu?"

- **L0 ✅ (proof).** Lock-in at step j (remainder √D/P_j = √((a+1)/(a−1)) with integer a, P_j the product of
  the first j greedy factors) forces a² − 1 = D w² with w = (a − 1)/P_j an integer (squarefree argument as in
  §18), so a is the x-coordinate x_n of a Pell solution and P_j = (x_n − 1)/y_n. The greedy then picks a
  (1 + 1/a < √((a+1)/(a−1)) ≤ 1 + 1/(a−1)) and continues with 2a² − 1, … for ever. Lock-in is decidable
  exactly: a = (D + P_j²)/(D − P_j²) must be an integer.
- **G1 🤔.** Lock-in happens for every nonsquare D ≤ 200 within the terms computed (stop when a term exceeds
  10⁴⁰⁰⁰). Prediction: **falsified** (D = 7 showed none in 9 terms).
- **G2 🤔.** When it happens, the lock-in step j is short compared with the period length L of the continued
  fraction of √D: about log₂ log x_n + O(1), since greedy terms roughly square. Test: j against L and
  against log₂ log₁₀ x_n.
- **G3 🤔.** The power n (x_lock = T_n(x₁), x₁ fundamental) is usually 1. Test: distribution of n.

### Results of §19 (`scripts/26_greedy_lockin.wl`, `data/26_output.txt`)

- **G1 ❌.** Lock-in for 81 of the 186 nonsquare D ≤ 200 (terms followed up to 10⁴⁰⁰⁰); none for the other
  105 (7, 14, 21, 23, 28, 29, 30, 31, …). Not decided by the parity of the period (odd L: 19 with, 18
  without). Squarefree D: 40 of 121.
- **G2 ✅.** The lock-in step is 0–6 (mode 4), correlation with log₂ log₁₀ x₁ 0.79, with the period length
  only 0.39: the greedy needs about log₂ of the size of the Pell solution, not about L terms. (61: L = 11,
  lock-in at step 6 on x₁ = 1766319049.)
- **G3 ✅ for squarefree D ≤ 200:** always the fundamental solution (40/40). *Correction (§21):* up to 3000
  two squarefree exceptions, D = 429 locks in at x₂ = T₂(x₁), D = 1446 at x₃ = T₃(x₁). The 17 other cases are all
  non-squarefree D (12, 32, 44, …), where the lock-in value is a Pell x of another discriminant in the
  class of D (not a power of `PellSolve[D]`), as the squarefree step of L0 allows.
- Open: what decides lock-in. The greedy partial products P_j must hit (x₁ − 1)/y₁ exactly; for 105 D they
  step over it. No criterion found.

## 20. `SuperparticularSqrt`: default start from the integer square root (Jan: "souhlasím s výchozím startem z Integersqrt, pokud start půjde předefinovat")

- Option `"Start" -> Automatic | s`. Automatic: s = ⌊√(mn)⌋/n for r = m/n (exact integer square root
  `intSqrt`: numeric guess with IntegerLength + 20 digits, then exact ±1 correction; `IntegerSqrt` is not a
  built-in in Wolfram 14.3, and `Floor[Sqrt[n]]` hits `$MaxExtraPrecision` for n ≈ 10²⁰⁰). Any positive
  rational s works (s above √r is replaced by r/s); `"Start" -> 1` is the old plain product; a square r
  gives the exact point interval. Always a Dedekind cut, lo·hi = r.
- Tests first: 8 new (`Sqrt-start-…`, `Sqrt-default-…`, `Sqrt-perfect-square-exact`); 6 failed before the
  change, the large-number test failed with `Floor[Sqrt[…]]` and passes with `intSqrt`. `make test`: 639/639.
- √13 (`data/24_output.txt`): default k = 16 → 68009 digits in 4.4 ms, k = 17 → 136020 digits in 10.6 ms,
  digits/den 2.00 — on a par with the Pell-based methods (7.5–17 ms for ~10⁵ digits), without Pell.

## 21. Is greedy lock-in a usable Pell algorithm? (pre-registered before the run)

Jan: "to zní (pro ta D, kde to najde) jako utopie.. použiju efektivní numerický výpočet sqrt a pak hladový
kantorův rozvoj, hádám, že tam bude háček... určitě to přece nemůže být efektivnější než infrastrukturní
algoritmus … nebo směrem k vyšším D podíl zachycených řešení klesá?"

- **C1 🤔 (the catch).** Greedy needs √D to about as many digits as x₁ has (the digit a_j is fixed only by
  √D/P_j to the precision of P_j's size). Test: working precision at lock-in vs IntegerLength[x₁].
- **C2 🤔 (no gain for √D itself).** The j greedy steps buy exactly the head start Pell gives:
  j ≈ log₂(log₁₀ x₁ / r) with r the per-factor rate of the default start, i.e. about the doublings saved.
  Prediction: |j − log₂(log₁₀ x₁ / r)| ≤ 2 for most locked D.
- **C3 🤔 (as a Pell solver).** Against the paclet's `PellSolve` and a continued-fraction method
  (`ContinuedFraction[Sqrt[D], L]` convergents): greedy is slower than the CF method on every D, and
  not reliably faster than `PellSolve`. Range: squarefree D ≤ 3000, stop the greedy once a term exceeds x₁²
  (so "no lock-in" means: none at x₁ or below x₁²).
- **C4 🤔 (share).** The share of squarefree D with lock-in stays roughly constant: bins [2, 500),
  [500, 1000), [1000, 2000), [2000, 3000] differ by < 10 percentage points. Falsified by a monotone
  drop or rise larger than that.

### Results of §21 (`scripts/27_greedy_as_pell_solver.wl`, `data/27_output.txt`; 1823 squarefree D ≤ 3000)

- **C4 ❌ — the share drops.** Lock-in in [2, 500): 23 %, [500, 1000): 14 %, [1000, 2000): 7 %,
  [2000, 3000]: 7 %. The real variable is the size of the Pell solution: share by digits of x₁ is 71 % (1
  digit), ≈ 29 % (2–4), 20 % (5), 13 % (6), 10 % (7), 0 % (8), 5 % (9), 4 % (10), 1.5 % (11), 0.7 % (≥ 12, 5 of 704).
  Largest x₁ that locked: 17 digits (D = 1317, L = 30); the median x₁ has 9 digits, the largest 87. Lock-in
  is a small-solution phenomenon.
- **C1 ✅, structural.** At lock-in P_j = (x₁ − 1)/y₁, so the greedy has resolved √D to the size of y₁: it
  needs √D to as many digits as the Pell solution has.
- **C2 ❌ — worse than predicted.** Greedy steps minus the doublings Pell saves over the default start:
  1–8, mostly 5–7. Even when it locks in, the greedy spends 5–7 steps more than the head start is worth.
- **C3 ❌ as stated, irrelevant in practice.** On the 9 locked D with x₁ ≥ 10⁹ the greedy was faster
  (median 0.21 ms against 0.50 ms `PellSolve`, 0.47 ms CF), sub-millisecond and noisy; but lock-in is rare
  and cannot be predicted, and without it the greedy has no stopping rule except knowing x₁.
- Verdict: not a Pell algorithm and no gain for √D; the default start of §20 already gives the optimal
  rationals without Pell.

## 22. When does the greedy lock in? A criterion (pre-registered before the run)

Jan: "uměli bychom rozhodnout, kdy zachytí a kdy ne? co případně udělat pro to, aby zachytila nebo jak z
cantorovy reprezentace u těch nezachycených fundamentální řešení odvodit (je vyloučeno, že to jde?)"

- **F0 ✅ (proof).** Every rational T > 1 has a finite admissible product T = ∏_{k≤m} (1 + 1/b_k),
  b_{k+1} ≥ b_k², from the non-strict greedy (least b with 1 + 1/b ≤ remainder): for remainder R = M/N the
  excess M − N strictly decreases (as in §5 of the notes), and a non-strict greedy step from R < 1 + 1/(b−1)
  leaves R' < 1 + 1/(b² − 1), so the next digit is ≥ b².
- **K1 ✅ (proof).** The greedy of √D locks in at x_n ⟺ the last digit b_m of the finite expansion of
  T_n = (x_n − 1)/y_n satisfies b_m² ≤ x_n. (⇐) b₀, …, b_m, x_n, T₂(x_n), … is admissible and its product is
  T_n √((x_n+1)/(x_n−1)) = √D; Cantor's expansion is unique, so it is the greedy one. (⇒) the locked prefix
  is the non-strict greedy of T_n (same digits before the last step, equality at the last), and the tail
  digit x_n ≥ b_m² by admissibility.
  Test as a consistency check: prediction 100 % agreement with the observed lock-ins, squarefree D ≤ 1000,
  n ≤ 3 (observed: run the greedy until P_j ≥ T₃).
- **K2 🤔.** When there is no lock-in, b_m² exceeds x_n by a lot: log₁₀(b_m²/x₁) grows with the size of x₁.
- **K3 🤔 (recovering x₁ without lock-in).** The greedy digits determine √D, so x₁ is recoverable: the
  continued fraction of a partial product P_j agrees with that of √D far enough once P_j is accurate to
  about 2·digits(y₁); prediction: needed j ≈ lock-in-like step count, no shortcut beyond "numerical √D +
  continued fraction".

### Results of §22 (`scripts/28_lockin_criterion.wl`, `scripts/29_pell_from_cantor_digits.wl`)

- **K1 ✅ confirmed:** criterion and observation agree for all 607 squarefree D ≤ 1000 (lock-in at x₁: 109,
  at x₂: 1, none: 497). A first run computed the full finite expansion of T₃ and used 7 GB (digits square;
  the expansion terminates but its digits can be astronomically large) and was killed; the test now stops
  once a digit exceeds √x_n, which already decides "no lock-in" because later digits only grow.
- **K2 ✅.** In all 497 non-locked cases the finite expansion of T₁ overshoots √x₁. Locked cases have
  log₁₀(b_m²/x₁) between −4.3 and 0; median length of the expansion 5 (locked) against 8 (non-locked).
- **K3 ✅ (no shortcut).** For the non-locked D = 7, 94, 109, 151, 661, 919 the continued fraction of a greedy
  partial product P_j yields x₁ (6/6) after j = 3–11 factors, once the denominator of P_j has about 2–3 times
  the digits of x₁. Not excluded, but it is "numerical √D + continued fraction" in another dress.
- Reading: the criterion decides lock-in exactly, but needs (x₁, y₁) itself. Lock-in fails when the finite
  Cantor expansion of (x₁ − 1)/y₁ ends with a digit above √x₁; for large solutions that is almost always so.
  Cantor's expansion of √D is unique, so the greedy cannot be "made" to lock in; dropping canonicity, any
  list for (x₁ − 1)/y₁ followed by the Chebyshev tail is a valid product (the construction of §17).

## 23. Incremental Cantor + convergents as a Pell method (pre-registered before the run)

Jan: "naivní nápad je prodlužovat po jednom členu cantorův rozvoj, vždy spočítat konvergenty (jedno gcd), a
pak z nich ověřit jednotkovou normu … ideální by bylo najít vztah pro D a potřebnou minimální délku
kantorova rozvoje (jestli to nebude jednodušší, než neznámý vztah délky periody CF)".

Note before the run: for √D the classical continued fraction has an exact integer algorithm (m, d, a
recurrence) that needs no precision and detects the end of the period (d_k = 1); the precision question
arises only on the Cantor route.

- **J1 🤔.** j* (first j such that the CF of the greedy partial product P_j has a convergent of norm +1)
  satisfies j* ≈ log₂ R + c, R = ln(x₁ + y₁√D) the regulator: j* − log₂ R lies in a band of width ≤ 3.
- **J2 🤔.** With R ≪ √D log D (class number formula), an explicit bound j* ≤ ⌈log₂(√D ln D)⌉ + c holds
  for all D tested with a small c; the overshoot of the bound over j* is large exactly for small-R D
  (D = n² + 1 type).
- **J3 🤔.** Incremental extension needs no bound: the cost of all steps is at most ~2× the last one. Test:
  time of the incremental method against `PellSolve` and the exact CF method for the largest x₁.
Range: squarefree D ≤ 3000, memory capped at 4 GB.

### Results of §23 (`scripts/30_incremental_cantor_pell.wl`, `data/30_output.txt`)

- The incremental method returns x₁ for all 1823 squarefree D ≤ 3000 (lock-in not needed).
- **J1 mostly ✅, strictly ❌.** j* − log₂ R: 0 (1), 1 (8), 2 (32), 3 (109), 4 (437), 5 (863), 6 (372), 7 (1);
  97.7 % in [3, 6], but the full range has width 7. corr(j*, log₂ R) = 0.90. So j* ≈ log₂ R + 5.
  j* ranges 2–7 for D < 100, 5–12 for 100–1000, 6–13 for 1000–3000.
- **J2 ✅ with c = 5, not "small".** bound − j* for ⌈log₂(√D ln D)⌉ runs from −5 to 3, so
  j* ≤ ⌈log₂(√D ln D)⌉ + 5 for all D ≤ 3000; the largest overshoot (8 steps) is at small-R D (1295, R = 4.3;
  1482, R = 5.0). Using the bound instead of stopping at the first hit could cost up to 2⁸× work.
- **J3 ❌ for speed.** For the five largest R (163–200, x₁ ≈ 70–87 digits): incremental 5.0–7.2 ms,
  `PellSolve` 1.8–8.0 ms, exact CF (`ContinuedFraction[Sqrt[d]]`, integer recurrence) 1.4–1.7 ms. The exact
  CF is 3–5× faster than the incremental Cantor method.
- Reading: the needed Cantor length is governed by the regulator R (j* ≈ log₂ R + 5), and R is as unknown
  as the period (both measure the size of the fundamental unit); the explicit bound in D exists but
  overshoots by up to 8 doublings. Incremental extension avoids the bound at a factor ≤ 2. All methods that
  write x₁ out are bound by its size, R/ln 10 digits ≪ √D log D; only compact representations
  (infrastructure) avoid that.

## 24. Fair comparison: exact CF against "approximation + native convergents" (pre-registered before the run)

Jan: "tohle má ale vysoký počet kroků, nepřeskočí kantor + GCD velkou část kroků? ContinuedFraction je
nativní wolfram … náš cantor je high level kód, je srovnání férové?"

- Before the run: Cantor + GCD does not skip the steps; the Euclid inside `Convergents[P_j]` performs at
  least L divisions (the CF of P_j must reach the end of the period), again for every j. The possible gain
  is asymptotic: exact recurrence with convergents costs O(L·n) digit operations (n = digits of x₁ ≈ R/ln 10),
  a fast GCD on one n-digit approximation O(M(n) log n). Cantor contributes only a rational approximation;
  any approximation of √D will do.
- Methods, all with native heavy parts: (A) exact `ContinuedFraction[Sqrt[d]]` + `Convergents` of the
  period; (B) s/2ⁿ with s = ⌊√(d·4ⁿ)⌋ (exact integer square root), `Convergents`, unit-norm check, n doubled
  from 64 until found; (C) our incremental Cantor; (D) `PellSolve`.
- **F1 🤔.** For small R (x₁ ≲ 100 digits) A is fastest (as in §23).
- **F2 🤔.** As R grows, B overtakes A (crossover somewhere around x₁ with 10³–10⁴ digits), and C tracks B
  within a small factor (both are "approximation + GCD").
- **F3 🤔.** D (subtractive, Σ partial quotients steps on big integers) is slowest at large R.
Test D: primes ≡ 3 mod 4 near 10⁴, 10⁵, …, 10⁹ (large regulators likely), 120 s limit per call, 4 GB cap.

### Results of §24 (`scripts/31_fair_pell_benchmark.wl`, `scripts/32_fair_pell_benchmark_fixed.wl`)

Run as pre-registered (`data/31_output.txt`), primes ≡ 3 mod 4 near 10⁴ … 10⁹:

| D | L | x₁ digits | A exact CF | B approx + all convergents | C Cantor | D PellSolve |
|---|---|---|---|---|---|---|
| 10007 | 60 | 30 | 2.5 ms | 2.0 ms | 2.1 ms | 1.3 ms |
| 100003 | 342 | 174 | 2.0 | 15.8 | 12.6 | 8.3 |
| 1000003 | 458 | 251 | 2.7 | 15.1 | 18.6 | 20.4 |
| 10000019 | 442 | 223 | 2.6 | 15.3 | 23.1 | 29.2 |
| 100000007 | 6524 | 3333 | 36.8 | 500.1 | 516.0 | 243.6 |
| 1000000007 | 12352 | 6382 | 101.4 | 1630.5 | 983.7 | 584.7 |

F1 ✅; F2 ❌ and F3 ❌ as run. But the design of B and C was unfair to them: they computed the norm
p² − Dq² of *every* convergent (O(L n²)). **Post hoc fix B′** (`data/32_output.txt`): the first CF term equal
to 2a₀ closes the period of √D, so one convergent is formed and checked (norm −1 squared: x₁ = 2p² + 1):

| D | x₁ digits | A exact CF | B′ approx + one convergent | D PellSolve |
|---|---|---|---|---|
| 10007 | 30 | 2.3 ms | 0.3 ms | 1.3 ms |
| 100003 | 174 | 2.2 | 0.7 | 8.2 |
| 1000003 | 251 | 2.7 | 0.8 | 21.2 |
| 10000019 | 223 | 2.6 | 0.8 | 29.9 |
| 100000007 | 3333 | 36.1 | 13.2 | 320.1 |
| 1000000007 | 6382 | 109.7 | 28.0 | 667.8 |

So "approximation + native CF + one convergent" beats the exact native CF 3–4× (ratio not growing yet),
and `PellSolve` 20–25×. Cantor is not needed for it: any rational approximation works (here ⌊√(D·4ⁿ)⌋/2ⁿ).
D near 10¹⁰ exhausted the 4 GB cap (kernel stopped, system unaffected).

## 25. Against PARI/GP (pre-registered before the run)

Jan: "máme ho někde v C, ale nevím, nakolik je to bezchybné... možná by bylo lepší se poměřovat s PARI/GP".
(The C files are `~/github/pellreg.c`, `pellreg2.c`; not used here.) PARI/GP 2.17.4.

- **P1 🤔.** PARI `quadunit(4D)` (explicit fundamental unit of ℤ[√D], squared if of norm −1) is within a
  factor 3 of B′ either way at D ≈ 10⁹ (both write x₁ out).
- **P2 🤔.** PARI `quadregulator(4D)` (regulator only) is ≥ 10× faster than every explicit method from
  D ≈ 10⁹ and reaches D ≈ 10¹² within seconds.
- Check: x₁ mod (10⁹ + 7) from PARI equals ours. Same D as §24 (primes ≡ 3 mod 4 near 10^e), PARI stack
  capped at 2 GB, Wolfram at 4 GB.

### Results of §25 (`scripts/33_pari_pell.gp`, `data/33_pari_output.txt`; `scripts/34_ours_for_pari.wl`, `data/34_output.txt`)

| D | x₁ digits | B′ (ours) | PARI quadunit | PARI quadregulator | R |
|---|---|---|---|---|---|
| 10007 | 30 | 0.9 ms | 0 ms | 0 ms | 69.1 |
| 100003 | 174 | 0.7 | 0 | 0 | 400 |
| 1000003 | 251 | 0.7 | 0 | 0 | 577 |
| 10000019 | 223 | 0.8 | 0 | 0 | 514 |
| 100000007 | 3333 | 12.9 | 1 | 0 | 7674 |
| 1000000007 | 6382 | 29.3 | 0 | 1 | 14694 |
| 10000000019 | 63911 | 331.5 | 16 | 17 | 147160 |
| 100000000003 | — | — | — | 11 | 84548 |
| 1000000000039 | — | — | — | 73 | 631893 |

- x₁ mod (10⁹ + 7) agrees in all 7 cases.
- **P1 ❌.** PARI's explicit `quadunit` is ~20–30× faster than B′ (16 ms against 332 ms for 63911 digits),
  not within 3×.
- **P2 partly.** `quadregulator` reaches 10¹² in 73 ms ✅ and is 20× faster than B′ at 10¹⁰, but not 10×
  faster than PARI's own `quadunit` there (17 against 16 ms). Its time grows about linearly in R
  (147160 → 17 ms, 631893 → 73 ms): an O(R) cycle walk with small numbers, not the subexponential method
  (that is `quadclassunit` / `bnfinit` in PARI, not tested).
- Reading: our best explicit method is 20–30× behind PARI; Cantor variants are further behind. The gap is
  constants (C and GMP against Wolfram orchestration) and whatever PARI does inside `quadunit`; not a
  question this session can settle.

## 26. Ties: reduction to atoms checked; memoised defect solver (pre-registered before the solver)

**Definition (made explicit).** A *tie* is a rational with two different least-sum lists. Removing the
common elements of the two lists gives a pair of disjoint multisets with equal product and equal sum.
An *atom* is such a disjoint pair that is not a union of smaller ones.
**✅ checked (sum ≤ 45, `scripts/35_tie_reduction.py`, `data/35_output.txt`):** all 11812 tie pairs reduce to
one of 6 pairs: the atoms 20/9 ({1,9} ~ {3,3,4}), 112/81 ({3,27} ~ {6,9,15}), 135/52 ({1,4,26} ~ {2,2,13,14})
and the unions of k copies of the first (400/81, 8000/729, 160000/6561). The claim in the notes
("all generated by three primitive ones") was made before this check; it holds in this range.

**Memoised defect solver (Jan: "to by byl úspěch").** §12's solver failed on 1001/997 because the DFS
explored many orderings of the same multiset. Plan: uniform-cost (Dijkstra) search over residual
coordinate vectors v = e(r) − Σ c(a), state = v (order-independent), cost = Σ d(a); expand only the
largest prime with v_q < 0; the first popped state with v ≥ 0 is optimal; keep all D of equal cost per
state for the tie list. Candidates a ≤ A = 2^17 as in §12 (assumption).
- **S4 🤔.** Same least sum and same full list of optimal lists as the exact search on the 455 rationals
  of §12.
- **S5 🤔.** 1001/997 solved in < 10 s.
- **S6 🤔.** Median time on the 455 not worse than the §12 solver.

### Results of §26 (`scripts/36_memo_defect_solver.py`, `37_memo_vs_exact.py`, `38_astar_defect_solver.py`, `39_astar_check.py`)

- **Uniform-cost (memoised) solver:** S4 ✅ (455 rationals, same least sum and same full tie lists as the
  exact search); **S6 ❌** median 323 ms against 0.07 ms for the §12 DFS (it explores every cheap state
  first); **S5 ❌** 1001/997 hits the cap of 10⁶ states after 7.7 s (also 10007/9973, 123457/98765).
- **A\* (post hoc, not pre-registered):** heuristic max_q (−v_q)·μ_q, μ_q = min d(a)/(−c(a)_q) (admissible),
  upper bound from the telescoping list. Agrees with the §12 solver on all 455 (0 disagreements); median
  1.4 ms (§12: 0.03 ms), worst case 119 ms (§12: 1166 ms; 25/22 now 1 ms instead of 3.6 s). The hard cases
  stay out of reach: 1001/997, 10007/9973, 123457/98765 hit 10⁶ states after ≈ 25 s.
- Reading: a large prime q in the denominator with coordinate −1 needs expensive factors (a with q in
  its tree), the optimal defect is then in the thousands, and the number of residual states below it
  explodes; the max-heuristic ignores that every fix creates new negative coordinates. Next candidate:
  an integer linear program, minimise Σ d(a) x_a subject to Σ c(a) x_a ≤ e(r), x ≥ 0 integer, over the
  candidates that touch the primes reachable from e(r); its LP relaxation also gives a much stronger
  bound for A*.

## 27. Least sum as an integer linear program (pre-registered before the run)

Jan: "ano, zkus to prosím! paměť myslím můžeš využít až na 8GiB bezpečně".

Least sum = f(r) + min Σ_a d(a) x_a subject to Σ_a c(a)_p x_a ≤ e_p(r) for every prime p, x_a ∈ ℤ_{≥0}, over the
candidates a ≤ A = 2^17 with a + 1 composite and some c(a)_p < 0 (§12); seeds fill the nonnegative
residual at zero cost. Candidates with d(a) above an upper bound U on the optimal defect are dropped
(U from the telescoping list m/n = ∏_{i=n}^{m−1} (i+1)/i). SciPy 1.16 `milp` (HiGHS), gap 0; the result is
checked exactly (product = r). One optimum only; ties not enumerated.
- **S7 🤔.** Same least sum as the exact search on the 455 rationals of §12.
- **S8 🤔.** 1001/997, 10007/9973, 123457/98765 solved within 60 s each.
- **S9 🤔.** Their least sums lie well below the telescoping bound (prediction: by a factor ≥ 2).
Memory cap 8 GB.

### Results of §27 (`scripts/40_ilp_min_sum.py`, `41_ilp_check.py`, `data/40_output.txt`, `data/41_output.txt`)

- **S7 ✅.** 455 rationals: same least sum as the exact search, and the returned list is one of the optimal
  lists; median 26.5 ms, max 7.5 s (cases with a loose bound U keep many candidates).
- **S8 ✅.** All three hard cases solved, product checked exactly:

| r | least sum | list | variables / rows | time | telescoping bound |
|---|---|---|---|---|---|
| 1001/997 | 2279 | {285, 1994} | 4370 / 641 | 0.14 s | 3994 |
| 10007/9973 | 31395 | {696, 731, 4987, 5002, 9973, 10006} | 118818 / 12248 | 31.6 s | 339643 |
| 123457/98765 | 144169 | {7, 17, 83, 105, 106, 642, 19753, 123456} | 118821 / 12251 | 31.5 s | 2743540466 |

  (1001/997 = (286/285)·(1995/1994); 98765 = 5·19753.)
- **S9 partly.** Factor below the telescoping bound: 1.75 for 1001/997 (prediction ≥ 2 ❌), 10.8 and
  1.9·10⁴ for the other two ✅.
- Caveats: candidates a ≤ 2^17 is still an assumption (a prime > 2^17 in the denominator has no candidate
  at all; the pool would have to be generated per prime from its tree); one optimum only, ties not
  enumerated; the 31 s are mostly the full candidate matrix when U is loose — a tighter U (from A* or a
  first ILP with a small pool) would cut it.
- Practical combination: closed form if prime-only; else A* (exact, all ties, worst 119 ms on the 455); if
  A* exceeds its state budget, the ILP.

## 28. Canonical tie-break inside the ILP; Wolfram prototype

Jan: "copak není optimum jednoznačné? pokud ne, nejde do objective přidat podmínka, která vybere kanonickou
verzi". Not unique for rationals (atoms, §26). Length is linear: length = Σ_p e_p(r) + Σ_a x_a ℓ(a) with
ℓ(a) = 1 − (L(a+1) − L(a)), L(n) = Σ_p e_p(n) the length of R(n) (A064097). So (sum, length) is two ILPs:
minimise the defect, fix it, minimise the length. In all 8113 ties with sum ≤ 45 (sum, length) already
decides, so lexicographic order was never needed there; it is not linear, and a remaining tie would be
found by A* with the bound set to the optimum.
- **W1 🤔.** A Wolfram prototype with `LinearOptimization` over the integers returns the same (sum, list)
  as the Python ILP for 1001/997, 10007/9973, 123457/98765 and the same list as
  `SuperparticularRepresentation[…, Method -> "MinimalSum"]` on a sample of the 455.
- **W2 🤔.** Time: 1001/997 < 5 s; the full-pool cases may be much slower than HiGHS (to be measured).

### Results of §28 (`scripts/42_wl_ilp_prototype.wl`, `data/42_output.txt`)

- **W1 ✅.** Same (sum, list) as the Python ILP on all seven, including 1001/997 → {285, 1994},
  10007/9973 → 31395, 123457/98765 → 144169; the sample of 18 rationals (with the tie 20/9 and the atoms
  112/81, 135/52) agrees 18/18 with `SuperparticularRepresentation[…, Method -> "MinimalSum"]`; stage 2
  picked the shorter {1, 9} for 20/9.
- **W2 ✅.** 1001/997 in 0.42 s; the full-pool cases 23.7 s and 21.3 s (faster than SciPy/HiGHS here); the
  candidate table (118821 entries for a ≤ 2^17) costs 20 s once per kernel.
- Two pitfalls on the way: matrix-form `LinearOptimization` does not accept `NonNegativeIntegers` as the
  domain (`::bdspec`), so x ≥ 0 is added as identity rows with domain `Integers`; and a `pkill -f` with
  the script name in the same command line killed its own shell.
- Plan for the module: build the candidate table lazily and memoise it (option for the bound, default
  smaller than 2^17, enlarged automatically when the ILP is infeasible or a negative prime has no
  candidate); `Method -> "MinimalSum"` tries the closed form, then the exact branch and bound with a
  budget, then the ILP; `"All" -> True` stays with the exact search.

## 29. ILP in the paclet; Jan's "factor n − 1 under ⊕"

**Module** (`Orbit/Kernel/SuperparticularProducts.wl`): `SuperparticularRepresentation[r, Method -> "MinimalSum",
"Solver" -> Automatic | "Search" | "ILP", "CandidateBound" -> 2^17]`. Automatic = closed form if prime-only,
else branch and bound with a budget of 20000 loop steps, else the two-stage ILP (least defect, then least
length; ties of equal defect and length broken lexicographically between successive solves only).
`"All" -> True` always uses the exact search. Implementation notes: f(n) from a memoised table via the
additive recursion, so defects d(a) cost nothing and coordinates are computed only for candidates that pass
d(a) ≤ bound; the pool starts at the dyadic range above the largest negative prime (a factor that raises the
coordinate at q has q in its Pratt tree, so a ≥ q) and is enlarged once while the least defect of the next
range (taken over all a with a + 1 composite, a lower bound for the candidates) does not exceed the defect
found; the search's incumbent is min(first shortest list, telescoping list), and its budget counts loop steps
(the first version counted calls and ran through 10¹⁰ values of a in one node). Bugs found on the way: an ILP
improvement with equal defect but shorter list was rejected (20/9 came out {3,3,4}); f-table started at n = 1
with FactorInteger[1] = {{1,1}} taken as a prime.
Tests (written first, 8 new): ILP = Search on 19 rationals, known values for 83/23 and 25/22 (exact search too
slow for the test suite), the 20/9 tie broken by length, integers stay closed form, 1001/997 → {285, 1994},
10007/9973 sum 31395, invalid solver. Module 62/62, `make test` 646/646. Timing: 1001/997 7.2 s (6 s of it the
budgeted search), 10007/9973 16.9 s.

**Jan: "kdybych uměl rozložit (n − 1) na činitele v operaci x ⊕ y … mohl bych pak snadno nalézt minsum
reprezentaci".** In product language: factor n = ∏ r_i into rationals r_i = 1 + x_i and take the union of their
least-sum lists. (i) Integer factors: always the least-sum list (R(mn) = R(m) ∪ R(n); checked N ≤ 3000 over the
prime factorisation). The finest ⊕-factorisation of n − 1 is into the "⊕-primes" p − 1, i.e. ordinary
factorisation, and R(p) = R(p − 1) ∪ {p − 1} continues it: the Pratt tree. So "rozlož" exists and is factoring.
(ii) Rational factors: the union is a representation, but least-sum only guaranteed when every factor is
prime-only (all coordinates ≥ 0, §10). Jan's example 12/11 · 8 = 96/11 gives {11} ∪ {1, 1, 1} = {1, 1, 1, 11},
which is the least-sum list, although 12/11 has coordinates 3 → 1, 5 → −1, 11 → −1; counterexample to the general
case: 4/3 · 3/2 = 2, {3} ∪ {2} (sum 5) against {1}. The coordinates are the canonical factorisation into seeds;
where some are negative, no factorisation into least-sum-compatible parts is known, and that is where the
search or the ILP is needed.

## 30. Union law without cancellation? (pre-registered before the run)

Jan: "platí to alespoň pro zlomky, ve kterých se po vynásobení nic nevykrátí? … GCD by se dalo spočítat předem a
vykrátit v jednom ze zlomků".
- **U1 🤔 (gcd).** If r₁ = a/b, r₂ = c/d (lowest terms) with gcd(a, d) = gcd(c, b) = 1, the union of the least-sum
  lists is a least-sum list of r₁r₂. Prediction: **false**; candidate counterexample worked out by hand:
  4/3 · 7 = 28/3, union {3} ∪ {1,1,2,6} (sum 13) against the prime-only {1,1,1,6} (sum 9) — the 3 cancels in
  the seed basis (7 − 1 = 2·3), not in numerator/denominator.
- **U2 🤔 (no coordinate cancellation).** If no prime has a negative coordinate in one factor and a positive one in
  the other, the union law holds. Prediction: false too — the positive coordinates of the other factor still
  add slack for fixing the negative ones.
- **U3 🤔.** The law holds whenever one factor is prime-only and shares no prime of its tree with the negative
  support of the other? (A sufficient condition to look for if U2 fails.)
Test: all pairs of reduced fractions in (1, 5/2] with denominators ≤ 6 (the first run with ≤ 12 and (1, 3] was too slow and was stopped).

### Results of §30 (`scripts/43_union_law.wl`, `data/43_output.txt`; 153 pairs, denominators ≤ 6, (1, 5/2])

| condition on the pair | pairs | law holds | first failure |
|---|---|---|---|
| none | 153 | 119 | 6/5 · 5/4 |
| U1 gcd-free (nothing cancels in numerator/denominator) | 82 | 78 | 7/5 · 11/6 |
| U2 no coordinate of opposite sign at a common prime | 120 | 116 | 3/2 · 8/5 |
| U3 one factor prime-only, disjoint from the other's negative support | 106 | 103 | 3/2 · 8/5 |
| both prime-only (theorem, §10) | 45 | 45 | — |

U1 ❌, U2 ❌, U3 ❌, as predicted for U1 and U2. The hand example 4/3 · 7 = 28/3 (gcd-free) fails as computed
(13 against 9). Mechanism of the U2/U3 failures: positive coordinates of the other factor are slack in
e − Σ c(a) x_a ≥ 0, so the negative coordinates can be fixed by cheaper factors whose c(a) consumes that slack
(3/2 · 8/5 = 12/5: the 3 supplied by 3/2 pays for a cheaper repair of the 5). So the only safe condition found is
"both prime-only", and then the union is just the coordinates added — no gain over computing the product directly.

Jan: "ušetřila by ta faktorizace něco alespoň pro velká celá čísla, nebo tam je původní algoritmus beztak rychlý?"
For integers the least-sum algorithm *is* this factorisation, recursively (factor N, then every p − 1); its cost is
the factorisation of the Pratt tree, dominated by p − 1 for the largest primes. `MinSumRep[10^20 + 7]` took 0.3 ms.

## 31. A "repair kit" for the denominator (pre-registered before the run)

Jan's tables `SuperparticularRepresentation[k + 31/61, …]`, k = 1..10: every least-sum list contains {31, 61}
and the defect is 157 in all ten (sum = f(r) + 157); the rest is the Pratt tree of 61k + 31 minus some ones.
(62/61)(32/31) = 64/61 = 2⁶/61: the denominator is paid by a fixed kit for six twos of the numerator.
- **K5 🤔.** For a prime p, m = ⌈log₂ p⌉ and N coprime to p whose Pratt multiset R(N) has at least m ones:
  MinSum(N/p) = MinSum(2^m/p) ∪ (R(N) minus m ones); in particular the defect of N/p is the defect of 2^m/p,
  independent of N. Test: p ∈ {3, 5, 13, 37, 47, 59, 61, 97}, N ≤ 150 with N > p, Solver "ILP".

### Results of §31 (`scripts/44_denominator_kit.wl`, `data/44_output.txt`)

**K5 ❌ as stated.** The kit MinSum(2^m/p) is exact only for some numerators: p = 3: 39/98, 5: 10/113, 13: 85/121,
37: 5/50, 47: 18/49, 59: 2/50, 61: 44/50, 97: 3/3. The defect depends on the numerator: it is lower (down to 0)
when the Pratt tree of N supplies part of what the denominator needs (p = 61: defects 91, 139, 142, 146, 157;
91 = d(61) alone, when 31 is already in R(N)).
**✅ What holds (proof):** if R(N) has at least m ones, N/2^m is prime-only (defect 0), and the union of the
kit with its list is a representation, so defect(N/p) ≤ defect(2^m/p) — the kit is the worst case. In Jan's
table k + 31/61, k = 1..10, no numerator helped, so all ten sat at the worst case 157.
Observed kits: 3 → {3}, 5 → {3, 5}, 13 → {7, 13}, 37 → {3, 5, 19, 37}, 47 → {3, 47}, 59 → {15, 59}, 61 → {31, 61},
97 → {7, 7, 97}; each telescopes through p + 1: 61 → 62 = 2·31 → 32; 37 → 38 = 2·19 → 20 = 4·5 → 6 = 2·3 → 4;
97 → 98 = 2·7² → 8, 8; 59 → 60 = 4·15 → 16 (15 used whole). A "p + 1 chain", dual to the Pratt tree's p − 1.
Not yet tested as a rule (speculative: the kit is {p} ∪ MinSum(2^{m−j}/u) with p + 1 = 2^j u).

## 32. Price of division: kits, the price of a prime, the defect landscape (pre-registered before the runs)

Jan: "ano, pojď na ty zajímavější otázky, v pořadí, které sis zvolil". Notation: D(r) = least sum − f(r) ≥ 0
(the defect), m(p) = ⌈log₂ p⌉, kit(p) = MinSum(2^m/p), price P(p) = D(2^m/p).
- **K6 🤔 (p + 1 chain).** For primes p with p + 1 = 2^j u (u odd): kit(p) = {p} ∪ MinSum(2^{m−j}/u) (empty if u = 1),
  i.e. the first repair step is always the factor (p+1)/p. Test: primes 3 ≤ p < 1000, Solver "ILP".
  *Falsify:* a kit without p, or with p but a different rest.
- **K7 🤔 (price).** P(p) ≥ d(p) = p − f(p+1) + f(p) (the factor a = p alone), and P(p)/p stays in a bounded band
  (prediction: between 1 and 4 for p < 1000), with a recursion P(p) = d(p) + D(2^{m−j}/u) if K6 holds.
- **K8 🤔 (landscape).** Over the Farey sequence of order 30 (r = 1 + q): D(r) = 0 exactly for the prime-only
  fractions (proved, check only), and max D over fractions with denominator n is the price structure of the
  largest prime of n: max_m D(m/n) ≥ P(P⁺(n)) for prime n (prediction: equality for prime n).

### Results of §32 (`scripts/45_kit_chain.wl`, `scripts/46_defect_landscape.wl`; `data/45_*`, `data/46_*`)

- **Module bug found by K6 and fixed (test first):** the ILP pool started at the dyadic range above the largest
  negative prime and gave up when infeasible, but the needed factor can be composite and far above it
  (64/63 = 1 + 1/63, 128/117 = (16/15)(40/39)); the pool now grows until feasible. New test
  `MinSum-ILP-pool-grows-when-infeasible`; module 63/63. The first K6 run (12 "misses") was this artefact.
- **K6 ✅ (numerical, 167/167 primes 3 ≤ p < 1000):** kit(p) = {p} ∪ MinSum(2^{m−j}/u), p + 1 = 2^j u — the repair of
  1/p always starts with the factor (p+1)/p and continues on the odd part of p + 1. No proof.
- **K7 ✅:** P(p) ≥ d(p) for all; P(p)/p ∈ [1.33, 2.91], median 2.28 (band 1–4 predicted); P(p) = d(p) only for 4
  primes; largest ratios 719 ({3, 15, 719}), 73 ({3, 5, 19, 37, 73}), 59, 359; smallest 3, 7, 769, 991. With K6:
  P(p) = d(p) + D(2^{m−j}/u).
- **K8 partly:** Farey 30 (278 fractions): D = 0 exactly for the 29 prime-only ones ✅. For prime denominators n
  the largest defect equals the price P(n) for 6 of 10 (2, 3, 5, 11, 17, 29) and exceeds it for 7 (19 > 14),
  13 (38 > 33), 19 (51 > 47), 23 (75 > 61) ❌: numerators in (n, 2n] can lack the m twos the kit needs, and the
  repair costs more. Composite denominators carry smaller maxima (12 → 4, 16 → 5, 30 → 11) except prime powers
  and large prime factors (25 → 54, 22 → 41).

## 33. Proof of K6, and denominator peeling (proof first; G1–G2 pre-registered before the run)

**✅ Theorem (K6).** p odd prime, m = ⌈log₂ p⌉, p + 1 = 2^j u (u odd). The least-sum lists of 2^m/p are exactly
{p} ∪ L with L a least-sum list of r′ = 2^m/(p+1) = 2^{m−j}/u.
*Proof.* (1) v_p(2^m/p) = −1, so p divides ∏ a over any list: some a = tp, t ≥ 1. (2) If t = 1 the rest represents
r′, and in an optimum it is optimal. (3) Chain bound: u₀ = u, u_{i+1} = odd part of u_i + 1, stop at 1. Each step
lowers ⌈log₂⌉ by exactly v₂(u_i + 1) (u_i odd ≥ 3 is not a power of two), so the product telescopes to
2^{⌈log₂ u⌉}/u = 2^{m−j}/u = r′: the chain is a list for r′. From u₀ ≤ (p+1)/2 and u_{i+1} ≤ (u_i + 1)/2,
u_i ≤ (p+1)/2^{i+1} + 1 − 2^{−i}, and with at most log₂ p steps S(r′) < p + log₂ p. (4) t = 2: the rest represents
R = 2^{m+1}/(2p+1); 2p + 1 is odd, so it divides the product of the remaining a, and by AM-GM their sum is at least
min_k k(2p+1)^{1/k} = e ln(2p+1) > log₂ p; total 2p + S(R) > p + S(r′). (5) t ≥ 3: tp ≥ 3p > p + (p + log₂ p)
> p + S(r′). So every list without the factor p is strictly worse. ∎
Corollary: the price recursion P(p) = d(p) + D(2^{m−j}/u) of §32 holds for every odd prime. (r′ itself need not
follow the chain when u is composite: 128/117 → {15, 39}, not {117, 59, 15}.)

**Peeling (Jan: "nešlo by to pak nějak využít ke zrychlení té nezáporné reprezentace? třeba s faktorizací p+1 i p−1?").**
Algorithm: while r has a prime p in its denominator (lowest terms), take the largest such p, emit p, set
r ← r·p/(p+1); when the denominator is 1, the rest is the integer's Pratt tree. Numerators follow p − 1, denominators
p + 1. The proof above does not cover general numerators (they can offer a cheaper repair, §31).
- **G1 🤔.** For every prime p dividing the denominator of r, the least-sum list of r contains p.
  Prediction: false in some cases.
- **G2 🤔.** Peeling gives the least sum (it fails outright when r drops below 1, e.g. 5/4 → 5/6 → …; found while writing the test, counted as a failure). Prediction: false in some cases; measure the share and the excess.
Test set: Farey order 30 (r = 1 + q) and the 455 rationals of §12, against Solver "ILP".

### Results of §33 (`scripts/47_peeling.wl`, `data/47_output.txt`; 646 rationals)

- **G1 ❌.** Every denominator prime in the least-sum list for 427/646. First failures 31/30 ({30}), 29/28, 28/27, …:
  a single composite factor a covers several denominator primes at once and is cheaper than one factor per prime.
- **G2 ❌ as an algorithm.** Prime-by-prime peeling drops below 1 and fails for 570/646 (5/4 → 5/6 → …). In the 76
  cases where it completes it gives the least sum every time (76/76, excess 0) — observed, not proved; it could
  serve as a cheap upper bound (and hence a small candidate pool) for the ILP.
- Reading: the theorem K6 is specific to 2^m/p, where the numerator offers nothing; with a general numerator and
  composite denominators the cheapest repairs are composite factors whose a + 1 meets the numerator, which is
  what the ILP finds. Integers need no speed-up (the Pratt tree is the factorisation itself).

## 34. Correction: peeling must work on negative coordinates, not on denominator primes (G3 pre-registered)

Jan: "nepřehlédli jsme něco? jak může odlupování selhat ve světle důkazu? … je to kvůli tomuto [u složené]?"
Partly. The theorem covers only 2^m/p. §33 applied its step outside that range in two ways:
1. **Wrong basis (my implementation).** It peeled primes of the classical denominator. The obstruction is a negative
   coordinate in the seed basis: 31/30 has coordinates e(31) − e(30) = {31: 1}, no negative one, so it is the seed
   {30} and needs no peeling; twos in a denominator are usually paid by the ones of the numerator's Pratt tree
   (23/16). The 570 "falls below 1" of §33 are mostly this artefact; §33's G1/G2 verdicts stand for the classical
   version only.
2. **Composite u (Jan's point).** The theorem's step uses that p is prime (p | ∏ a forces a multiple of p); for
   composite u its prime factors can be spread over several factors (128/117 → {15, 39}).

**Seed-basis peeling:** while some coordinate is negative, take the largest prime p with e_p < 0, emit p, r ← r·p/(p+1)
(i.e. e ← e + e(p) − e(p+1)); at the end emit the seeds of the nonnegative coordinates.
- **Claimed (proof), wrong at p = 2, corrected:** for odd p a step raises e_p by one and can lower only coordinates at
  primes of the tree of p + 1, all ≤ (p+1)/2 < p, so the odd part terminates. For p = 2 the factor 3/2 changes the
  coordinates by e(2) − e(3) = {3: −1}: e_2 stays, and the first run looped 2 ↔ 3 (25/22, found during the run, killed).
  A negative 2-coordinate needs a composite factor with c(a)_2 < 0 (e.g. 9/8: {3: 2, 2: −1}); peeling now works on odd
  primes only and counts a remaining negative e_2 as a failure.
- **G3 🤔.** It gives the least sum on the 646 rationals of §33. Prediction: not always (128/117 is a candidate failure,
  optimum {15, 39} has no 13); measure the share and the excess.

### Results of §34 (`scripts/48_seed_peeling.wl`, `data/48_output.txt`; 646 rationals)

- **G3 mostly.** Seed-basis peeling gives the least sum for 576/646 (89 %; classical peeling of §33: 76/646). Excess 2 in
  4 cases, all with denominator 21 = 3·7 (44/21: least {1, 21}, peeling {3, 4, 7, 10}): one composite factor (22/21)
  beats the two prime steps. Stuck at a negative 2-coordinate in 66 cases (e.g. 128/117 → least {15, 39}), which
  peeling cannot repair by construction. Valid list whenever it ends (product checked).
- Use: a cheap exact-or-upper-bound step. Where it ends it gives an upper bound U for the ILP (tight in 576/580 of those
  cases), hence a small candidate pool; where it sticks at 2 the ILP is needed anyway. Not yet wired into the module.

## 35. Expansion of the fraction: least sum as a shortest path over integers (pre-registered before the run)

Jan: "ani když zlomek chytře rozšířím? co se stane, když solver s odlupováním pustíš na nevykrácený zlomek? skončí
algoritmus stejně?" — Yes, the same: coordinates depend only on the value (v_p of numerator minus denominator; Wolfram
reduces 384/351 to 128/117 on input). But expansion in another sense works: a list a₁, …, a_k for M/N (lowest terms)
is a chain of integers Nt = c₀ → c₁ → … → c_k = Mt with c_{i+1} = c_i (a+1)/a, a | c_i, cost a, where t = ∏ a / N is an
integer (∏ a = N·g, ∏ (a+1) = M·g). Example 128/117: 117 → 120 → 128 = (40/39)(16/15). So least sum = min over t of the
shortest path from Nt to Mt in the graph c → c + g (g | c), cost c/g; twos are just divisibility of the intermediate
numbers, there is no "negative 2-coordinate".
- **E1 ✅ (proof above):** every list gives such a chain and every chain gives a list (telescoping).
- **E2 🤔.** min over t ≤ 12 of the shortest path equals the least sum for all 66 rationals where seed peeling got
  stuck (§34), and for all 646. Prediction: holds for most; some need t > 12.
- **E3 🤔.** t = 1 already suffices for a majority. Test with Dijkstra (Python), against the SciPy ILP (§27).

### Results of §35 (`scripts/49_divisor_chain_paths.py`, `scripts/50_chain_hard_cases.py`, `data/49_*`, `data/50_*`)

- **E2 ✅** min over t ≤ 12 of the shortest chain = least sum for all 646 rationals (SciPy ILP as reference), including
  all 66 where seed peeling got stuck at a negative 2-coordinate.
- **E3 ✅** t = 1 suffices for 643/646; 25/21 needs t = 2 (t = 1: {7, 24}, sum 31; t = 2: {9, 14}, sum 23), 28/25 and 29/25
  need t = 3 ({13, 25} → {15, 20}; {13, 25, 28} → {15, 20, 28}).
- **Speed** (Dijkstra in Python, t ≤ 3, against the SciPy ILP): 1001/997 0.00 s (t = 2) vs 0.14 s; 10007/9973 0.00 s (t = 3)
  vs 32.5 s; 123457/98765 2.8 s (t = 1) vs 32.1 s; 83/23 0.00 s vs 6.5 s. Same least sums everywhere.
- Caveat: exactness needs t up to the expansion of an optimal list, and no bound on that is proved (the ILP's candidate
  bound is empirical too); the two methods agree on all 651 cases tested, which makes them a mutual check.
- Reading: Jan's "smart expansion" is exactly right in the integer picture: the 2-coordinate problem of peeling is
  divisibility of intermediate integers, and the chain c → c + c/a is the telescoping step of the Egyptian-fraction
  algorithms.

## 36. The expansion bound; `"Solver" -> "Chain"` in the paclet

**Bound on t (Jan: "a tu mez bys odvodit nedokázal, než integruješ chain jako default?").** Not a useful one.
- ✅ Exact condition: for an ordering of the list and each prime p, v_p(t) ≥ max_i (Σ_{j≤i} v_p(a_j) − Σ_{j<i} v_p(a_j + 1))
  − v_p(N) (a_i must divide the intermediate number): a ballot condition per prime, min over orderings. For one prime
  alone, putting the factors with p | a + 1 first makes it 0; the primes compete for the order.
- ✅ Weak bound: t ≤ ∏ a / N for any order; with a known cost C every better list has ∏ a ≤ e^{C/e}, so t ≤ e^{C/e}/N
  certifies exactness — usable for tiny C (25/21: t ≤ 224), hopeless for 10007/9973.
- 🔬 In all 651 cases t ≤ 3, and the t needed are products of 2 and 3 only. No explanation.
So the chain is added as an option, not as the default.

**Module.** `"Solver" -> "Chain"`, `"Expansion" -> 12`: Dijkstra over integers (priority queue), ties by (sum, length),
best over t = 1..Expansion. Tests first (4 new): equals Search on 19 rationals; known values incl. the expansions
25/21 → {9, 14}, 28/25 → {15, 20}, 29/25 → {15, 20, 28}; Expansion 1 gives {7, 24} for 25/21; 1001/997 and 10007/9973 fast.
Module 67/67. Against the ILP on 250 random rationals: no disagreement. Timing: 1001/997 2.6 ms (ILP 2.5 s),
10007/9973 0.11 s (ILP 10.1 s), 123457/98765 156 s (ILP 16 s): the graph has about (M − N)·t nodes, all t up to 12 are
searched. Next: A* with h(c) = f(Mt/c), consistent because a step c → c(a+1)/a costs a and changes f by
f(a+1) − f(a) ≤ a (the lemma of §5).

## 37. A stronger lower bound and A* for the chain (proof first; A1–A3 pre-registered before the run)

Jan: "rozhodně, A*, lepší heuristiku než lemma z §5 nemáme? nejde jít „najisto“?"

**✅ Theorem (positive part).** For every rational r > 1, S(r) ≥ f⁺(r) := Σ_q (q − 1)·max(e_q(r), 0).
*Proof.* For a list, e(r) = Σ c(a_i). Seeds (a + 1 prime) have c ≥ 0, so a deficit −e_q > 0 is covered by factors with
a + 1 composite, and their total −c(a)_q ≥ −e_q. For such a factor d(a) > f(a) (§5: f(a+1) < a for composite a + 1)
and f(a) = Σ_q (q−1) e_q(a) ≥ Σ_q (q−1) max(0, −c(a)_q), since −c(a)_q ≤ e_q(a). Summing,
S = f(r) + Σ d(a) ≥ f(r) + Σ_q (q−1)(−e_q)⁺ = Σ_q (q−1) e_q⁺. ∎
(It is weak for kits — f⁺(2^m/p) is about m, the price about 2.3p — and strong when the negative part is large.)
**Direct bound:** every factor is at most the remaining product x, so a ≥ 1/(x − 1): S(x) ≥ ⌈1/(x − 1)⌉.
**A\*:** h(c) = max(f⁺(Mt/c), ⌈1/(Mt/c − 1)⌉) is admissible (a chain from c to Mt is a list for Mt/c).
- **A1 🤔 (sanity).** S ≥ f⁺ on the 646 rationals of §33.
- **A2 🤔.** A* returns the same least sum as the Dijkstra chain on 250 rationals (admissibility guarantees it).
- **A3 🤔.** 123457/98765 (Dijkstra chain 156 s): A* at least 5× faster; nodes expanded reported for both.

### Results of §37 (`scripts/51_astar_chain_prototype.wl`, `data/51_output.txt`)

- **A1 ✅** S ≥ f⁺ on all 635 rationals of the set (0 violations).
- **A2 ✅** A* = Dijkstra on 250 rationals (as admissibility guarantees).
- **A3 ✅ after one optimisation.** 123457/98765: nodes expanded 1546609 → 7901 (196× fewer). First version 53 s against
  189 s (3.6×, short of the predicted 5×): the heuristic was evaluated for every generated neighbour with a full Pratt
  tree. With the cheap direct bound first and memoised integer coordinates (f⁺(Mt/c) = Σ (q−1) max(e_q(Mt) − e_q(c), 0)),
  34 s against 237 s (6.9×). Still slower than the ILP there (16 s) because all twelve expansions t are searched;
  1001/997 0.01 s, 10007/9973 0.10 s.

## 38. Hybrid of the chain and the ILP (pre-registered before the implementation)

Jan: "Timing@Table[… k + 31/61 …, "Solver" -> "ILP"] je v souhrnu výrazně rychlejší než Chain, nějaká hybrid methoda by k
mání nebyla?" Measured per k (k = 1..10): ILP 18–69 ms, Chain with Expansion 12: 52–457 ms, Chain with t = 1 alone:
2–27 ms, all equal sums. The cost of Chain is the loop over twelve expansions, not the search for t = 1.
Hybrid: (1) Chain with t = 1 gives a list and a tight cap C₁; (2) the ILP with that cap, so its pool keeps only factors
with d(a) ≤ C₁ − f(r) instead of the loose telescoping bound; (3) equal sums = two independent methods agree; a smaller
ILP sum means the chain needed a larger t, and the ILP list is returned. Ties by (sum, length, lexicographic).
- **H1 🤔.** Hybrid = ILP = Chain (sums) on 250 rationals.
- **H2 🤔.** Faster than Chain on Jan's table (sum of times), and faster than both alone on 10007/9973 and 123457/98765.

### Results of §38 (`scripts/52_hybrid_benchmark.wl`, `data/52_output.txt`)

- **H1 ✅** Hybrid = ILP = Chain (sums) on 250 rationals. Module tests first (3 new), 70/70.
- **H2 partly.** Jan's table k + 31/61 (sum of ten): ILP 0.21 s, Chain 2.38 s, Hybrid 0.32 s (faster than Chain ✅, not than ILP).
  1001/997: ILP 2.55, Chain 0.013, Hybrid 0.60 s; 10007/9973: ILP 10.4, Chain 0.15, Hybrid 5.5 s (❌ against Chain: the ILP
  check costs more than the chain itself, even with the tight cap); 123457/98765: ILP 16.3, Chain 32.3, Hybrid 8.9 s
  (✅ faster than both). Hybrid is never far from the best and always cross-checked; the price of the check is the ILP.

## 39. Structure over the Farey sequence (pre-registered before the run)

Jan's plot: least-sum lists of 1 + q, q in Farey 31, padded to equal length, as 3D points; the q with lists of length ≤ 2
lie in one coordinate plane and form lines. In the chain picture (§35) the list of 1 + m/n is the shortest path n → n + m
with steps c → c + g (g | c), cost c/g. For m = 2 that path is n → n+1 → n+2 for every odd n: {n, n + 1}, a line.
- **F1 🤔 (affine families).** For fixed numerator m ≤ 6 and n in a fixed class mod L_m = lcm(1, …, m) (gcd(m, n) = 1),
  from some n₀ on the least-sum list of 1 + m/n has the same length and every element is affine in n. Test: n ≤ 220,
  three consecutive members n, n + L, n + 2L ≥ 40 of each class; report the share of affine classes.
- **F2 🤔 (slopes).** Then S(1 + m/n) ≈ c·n per class; report the slopes c per m (prediction: c = 1 for m = 1, 2 for m = 2,
  3/2 for m = 3 by the paths n → n+1 → n+3 or n → n+2 → n+3, and not monotone in m).

### Results of §39 (`scripts/53_farey_affine_families.wl`, `data/53_output.txt`)

| m | L | classes | affine | slopes S/n per class |
|---|---|---|---|---|
| 1 | 1 | 1 | 1 | 1 |
| 2 | 2 | 1 | 1 | 2 |
| 3 | 6 | 4 | 3 | 3/2 |
| 4 | 12 | 6 | 2 | 4/3, 5/2, 8/3, 37/12 |
| 5 | 60 | 48 | 28 | from −5/12 to 57/20 |
| 6 | 60 | 20 | 6 | from −1/5 to 3 |

- **F1 ✅ for m ≤ 3, ❌ beyond.** m = 1: {n}; m = 2: {n, n + 1} (path n → n+1 → n+2); m = 3: e.g. n = 43: {22, 43}, the path
  43 → 44 → 46, i.e. {(n+1)/2, n}, a line of slope 2 in the (a, b) plane. These are the lines in Jan's plot. From m = 4
  on the cheapest path depends on the divisors of n + 1, …, n + m − 1 beyond their residues mod lcm(1..m) (a large
  divisor of n + i allows a cheap long step), so the families break up; negative "slopes" are the signature.
- **F2 ✅ for the predicted values** c = 1, 2, 3/2 for m = 1, 2, 3; not monotone in m (m = 4 has classes with 4/3).
