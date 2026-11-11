# 2026-11-11 — Egypt orbit × Artin, revisited: is the Artin channel the right one, and is "T_min ≤ 2" true?

**Provenance:** Jan, after the survey of the OpenAI manuscript collection (`~/github/openai-math`, 721
manuscripts): "could you think about Artin × egypt-orbit, whether it deserves a closer look?"
**Builds on:** [`2026-04-19-egypt-compression-involution-orbits`](../2026-04-19-egypt-compression-involution-orbits/README.md)
(Theorem 1: T_min = 1 ⟺ B ∈ ⟨2⟩_A or A ∈ ⟨2⟩_B; "Theorem 2", conjectured: T_min ≤ 2 for every orbit).
**Notes:** [`mersenne-law-notes.tex`](mersenne-law-notes.tex) (OpTeX, 4 pp; compile three times) — the criterion, the
counterexamples, the rotated-block lemma and the Mersenne law, written for reading.
**External input considered:** OpenAI, *Primitive roots for every admissible integer base* (2026-10-04),
not formalized, not refereed; rests on its Theorem 1.2, a zero-free half-plane Re s > 1 − 10⁻⁶ for all
finite-order Hecke L-functions of cyclotomic fields containing μ₁₂.

---

## 0. Gate-check (written before any computation)

**Channel match for the Artin input.** Artin-type theorems speak about *prime* moduli p with
⟨2⟩_p = (ℤ/p)^×. The orbit question is about *pairs of odd integers* {A, B}. Easiness of {A, B} needs only
B ∈ ⟨2⟩_A, an event of probability 1/i_A for a random B, where i_A = φ(A)/ord_A(2) is the index of ⟨2⟩.

- For a typical odd integer A the group (ℤ/A)^× is far from cyclic: i_A ≥ 2^{ω(A)−1}, and in fact
  φ(A)/λ(A) grows faster than any power of log A for almost all A. So 1/i_A → 0 for almost all A.
- Hence the natural density statement is not "37.4 % of primes are 2-complete" but
  **"the proportion of easy orbits tends to 0"**. The April figure "14.3 % hard for A, B ≤ 100" would then
  be a small-range value of a quantity that tends to 100 %, not a constant.
- 2-complete A are prime powers: a set of density zero among odd integers. The OpenAI theorem would upgrade
  "infinitely many 2-complete primes, assuming Artin" to "unconditionally (if the preprint holds)", with a
  lower bound x/log²x that is still short of the conjectured density. That is the whole gain.

**Verdict on the Artin channel:** matches only a density-zero slice of the orbit question. One sentence in a
write-up at most; not worth a session.

**What the closer look is really about: Theorem 2.** If almost all orbits are hard, then "T_min ≤ 2 for
every orbit" carries the whole compression claim, and it is only conjectured. Reformulation:

*Lemma (to be validated, H0).* T(x) = ⌈n/2⌉ with n the CF tail length, so T_min(O) ≤ 2 iff the orbit
contains x with tail length ≤ 4. With x = 2^α X/(2^α X + 2^β Y), 1/x = 1 + ρ, ρ = 2^β Y/(2^α X), the tail
length of x is 1 + len(frac ρ), where len(r/N) is the number of partial quotients of r/N ∈ [0,1). For
α = 0 the fractional part is r/X with r = 2^β Y mod X, which depends on β only modulo ord_X(2). So, up to
finitely many small-α cases,

    T_min(O_{A,B}) ≤ 2  ⟺  the coset B·⟨2⟩ ⊂ (ℤ/A)^× contains r with len(r/A) ≤ 3,
                            or the coset A·⟨2⟩ ⊂ (ℤ/B)^× contains r with len(r/B) ≤ 3.

This is a finite, exact decision procedure (cost ord_A(2) + ord_B(2) CF expansions), and it is a
Zaremba-type question: does a multiplicative coset meet the set S₃(N) of numerators with short CF?

**Heuristic.** r/N = [0; c₁, c₂, c₃] means N = c₁(c₂c₃+1) + c₃, r = c₂c₃+1, so
|S₃(N)| ≈ Σ_{c₃} #{m | N − c₃, m ≡ 1 mod c₃}, of order log²N — tiny compared with N. A coset of size
ord_N(2) meets it with "probability" about ord_N(2)·log²N / N. For the April test cases this is ≳ 1
(small N, e.g. N = 1449, ord 66). For moduli with ord_N(2) ≈ log N (Mersenne numbers, divisors of 2ⁿ ± 1)
it is about log³N/N → 0 on *both* sides.

## 1. Pre-registered hypotheses

| | Hypothesis | Confirms | Falsifies | Status |
|---|---|---|---|---|
| H0 | The coset criterion is correct and my implementation of it reproduces April's data | hard fraction 14.3 % for some natural reading of "A, B ≤ 100 odd coprime"; T_min = 2 for F₁₅/F₁₆ and F₂₅/F₂₆ with witnesses 305/24433 and 1449/80557480347049 among the minimisers; agreement with direct enumeration of α, β on all pairs ≤ 60 | any mismatch | ✅ |
| H1 | The proportion of hard orbits (T_min ≥ 2) among coprime odd pairs A < B ≤ N increases with N | monotone increase over N = 100, 300, 1000, 3000; above 25 % at 1000 and above 30 % at 3000 | flat or decreasing | ✅ |
| H2 | **"Theorem 2" is false**: there are orbits with T_min ≥ 3, and they appear among pairs with small ord(2) on both sides | at least one coprime pair in the pool {2^a − 1, 2^a + 1 and their divisors, a ≤ 61} with T_min ≥ 3 by the exact criterion | every pair of the pool has T_min ≤ 2 (then the structure of the cosets — runs of ones — rescues the conjecture and the heuristic is wrong for a reason worth finding) | ✅ (so the April conjecture is ❌ FALSIFIED) |
| H3 | |S₃(N)| is of order log²N | ratio |S₃(N)|/log²N bounded and bounded away from 0 on average for N up to 10⁶ | power growth | ✅ (to 2·10⁵ only) |

Risk noted for H2: the coset elements 2^k(2^c − 1) mod (2^a − 1) are highly structured, and
(2^c − 1)/(2^a − 1) has the CF length of c/a, so short expansions may be much more frequent than random.

## 2. Results (all computations exact integer arithmetic; outputs next to the scripts)

**H0 ✅ — the criterion is right.** `01`: hard fraction for coprime odd A < B ≤ 100 with A = 1 included is
14.36 % (April: 14.3 %); F₁₅/F₁₆ and F₂₅/F₂₆ give T_min = 2 at the April witnesses 305/24433 and
1449/80557480347049. `02`: no mismatch against direct enumeration of α, β < 130 on all pairs ≤ 60 (the 4
mismatches of the first run were the brute force stopping at 40 < ord₅₉(2) = 58). `03`: walking the orbit
with σ(x) = (1−x)/(1+x), κ(x) = 1−x themselves (400 steps each way, no parametrization lemma) gives the
same minima and a single signature per orbit.

**H2 ✅ — ❌ "Theorem 2" (T_min ≤ 2 for every orbit) is FALSE.** Eight orbits with A < B ≤ 300 have
T_min = 3:

    {73,205} {105,127} {127,205} {127,219} {165,257} {165,259} {205,241} {219,257}

e.g. 73/278 (signature {73, 205}, ord₇₃(2) = 9, ord₂₀₅(2) = 20): every element of its orbit has CF tail
length ≥ 5. This is a proof, not a scan: the tail length is periodic in the exponent (period ord), one
period was enumerated on each of the four branches, and the involution walk agrees. As predicted, the
moduli are the ones with small ord(2): 73 | 2⁹ − 1, 127 = 2⁷ − 1, 257 = 2⁸ + 1, 205 | 2²⁰ − 1.
April missed them because its scans (A·B ≤ 2000, {A,B} ≤ {30,50}, two Fibonacci fractions) contain no
pair with small order on both sides: the smallest counterexample has A·B = 13335.

**T_min is unbounded — ✅ PROVEN (§5).** For coprime 2 ≤ a < b the orbit of {2^a − 1, 2^b − 1} has minimal
tail length exactly ℓ(a/b), the number of partial quotients of a/b, so T_min = ⌈ℓ(a/b)/2⌉. With consecutive
Fibonacci exponents T_min = 2, 2, 3, 3, …, 8 for (a,b) = (3,5), …, (987,1597) (`05`); among all coprime
exponent pairs a < b ≤ 61: T_min = 1 for 171, 2 for 637, 3 for 252, 4 for 11 (`04`).

**H1 ✅ — the proportion of easy orbits decreases.** Exact for N ≤ 1000, 4000 random pairs beyond:

| N | 100 | 300 | 1000 | 3000 | 10⁴ | 3·10⁴ |
|---|---|---|---|---|---|---|
| T_min ≥ 2 | 14.4 % | 23.4 % | 32.4 % | 38.6 % | 45.0 % | 51.1 % |
| T_min ≥ 3 | 0 | 0.09 % | 0.25 % | 0.5 % | 0.5 % | 0.5 % |

The limit 100 % is the heuristic of §0 (index of ⟨2⟩ → ∞ for almost all A), not something this table
shows; the growth is slow. The T_min ≥ 3 share stays small for random pairs, consistent with
ord_N(2)·log²N/N ≳ 1 for typical N.

**H3 ✅ (range 10³–2·10⁵).** |S₃(N)|/log²N has mean 0.82, 0.98, 0.82 per decade, extremes 0.40–1.42.

## 3. Honest assessment

- **Artin channel:** closed as a direction. It concerns a density-zero slice (prime-power A); the OpenAI
  theorem, if it stands, changes one conditional sentence. Not worth citing an unformalized 90-page
  preprint that rests on a new zero-free half-plane for Hecke L-functions.
- **What the closer look paid for:** the April conjecture is false, and the right object is the coset
  criterion — T_min(O_{A,B}) is the least ⌈(1 + len(r/N))/2⌉ over two cosets of ⟨2⟩, computable exactly in
  ord_A(2) + ord_B(2) CF expansions. That also settles the April open item "closed-form T = 2 witness":
  `MinimalEgyptianRep` can return the true orbit minimum for every input instead of the depth-6 BFS.
- **Self-adversarial:** (i) is this Zaremba-flavoured statement new? Unknown — "CF length on a coset of
  ⟨2⟩ mod N" is close to work on continued fractions of 2^k/N-type families; needs a literature look before
  any write-up. (ii) T_min measures tuple count only; April already noted that minimising T does not
  minimise bit size. The practical value is unchanged; what changed is the truth of the structural claim.

## 4. Open directions (gated)

- ✅ **Paclet (done 2026-11-11):** `OrbitMinimalWitness[q]` (exact orbit minimum by the coset criterion,
  option `"MaxOrder"`), used by `MinimalEgyptianRep` ahead of the BFS; 9 new tests in
  `Tests/MoebiusInvolutions.wlt` (T = 1 theorem on a grid, the eight counterexamples, Mersenne law for
  a < b ≤ 14 and (21,34), April's Fibonacci witnesses, round trip); `make test` 565/565.
- **Literature look before any write-up** (Zaremba-type statements on cosets of ⟨2⟩; q-analogues of
  Euclid's algorithm — the j = 0 case of the Lemma is the classical gcd(2^a − 1, 2^c − 1) computation).

**Considered and rejected:** density of hard orbits "= function of Artin's constant" (wrong object, see
§0); using the OpenAI simultaneous-primitive-roots companion (conditional on four inputs of an unverified
paper, and still about primes only).

## 5. The Mersenne law (✅ PROVEN; added the same day at Jan's request)

Notation: [n] = 2^n − 1; ℓ(c/a) = number of partial quotients after the leading 0 in the canonical
continued fraction of c/a (= number of division steps of Euclid's algorithm on (a, c)); len(r/N) the same
for r/N. For coprime 1 ≤ c < a and 0 ≤ j < a put

    ρ_j = 2^j [c] mod [a]        (a block of c ones, rotated by j in a cyclic word of a bits),
    F(a, c, j) = len(ρ_j / [a]).

gcd([a], [c]) = [gcd(a,c)] = 1, so ρ_j/[a] is in lowest terms. Call the state *unwrapped* if j + c ≤ a
(then ρ_j = 2^j[c] as an integer) and *wrapped* otherwise.

**Lemma (rotated blocks).** F(a, c, j) ≥ ℓ(c/a) for every j, with equality at j = 0.

*Proof.* Induction on a. If c = 1 then ℓ = 1 and any non-integer has len ≥ 1. Let c ≥ 2.

*(1) Unwrapped, first division.* Put e = a − j ≥ c and e' = e mod c. Then
[a] = 2^j[e] + [j] and [e] = Q[c] + [e'] with Q = 2^{e'}[c⌊e/c⌋]/[c], so

    [a] = Q · 2^j[c] + (2^j[e'] + [j]) = Q · ρ_j + [h],      h = j + e' = a − c⌊(a − j)/c⌋,

and [h] < ρ_j because e' ≤ c − 1. So the first remainder is [h], where **h is the number congruent to a
modulo c in the window [j, j + c − 1]**. Write a = qc + s (0 < s < c); then h = s + ic with 0 ≤ i < q.

*(2) Second division.* 2^h ≡ 1 and [c] ≡ [c mod h] modulo [h], so the next remainder is
2^{j mod h}[c mod h] mod [h], a rotated block again, and gcd(c mod h, h) = gcd(c, a) = 1. Hence

    F(a, c, j) = 2 + F(h, c mod h, j mod h)   if h ≥ 2,        F(a, c, j) = 2   if h = 1.

- i ≥ 1 (h > c): the new state is (h, c), and c/h = [0; i, …] has the same tail as c/a = [0; q, …], so
  ℓ(c/h) = ℓ(c/a) and by induction F(a,c,j) ≥ 2 + ℓ(c/a).
- i = 0, h = s ≥ 2: the new state is (s, c mod s), exactly two steps of Euclid on (a, c):
  ℓ(c/a) = 2 + ℓ((c mod s)/s), so F(a,c,j) ≥ ℓ(c/a) by induction.
- h = 1: then s = 1, c/a = [0; q, c], ℓ(c/a) = 2 = F.

For j = 0 always i = 0 and the recursion is Euclid's algorithm on the exponents, so F(a,c,0) = ℓ(c/a).

*(3) Wrapped.* Then ρ_j = [a] − ρ̃ with ρ̃ = 2^{j+c−a}[a−c] unwrapped and ρ̃ < [a]/2. So [a] = 1·ρ_j + ρ̃,
and ρ_j = (Q̃ − 1)ρ̃ + R whenever [a] = Q̃ρ̃ + R (Q̃ ≥ 2): the pair (ρ_j, ρ̃) has the remainder sequence of
([a], ρ̃). Hence F(a, c, j) = 1 + F(a, a − c, j + c − a) ≥ 1 + ℓ((a−c)/a) ≥ ℓ(c/a), the last step because
the expansions of x and 1 − x differ in length by exactly one. ∎

**Theorem (Mersenne law).** Let 2 ≤ a < b be coprime, A = 2^a − 1, B = 2^b − 1. The minimal continued
fraction tail length over the ⟨σ, κ⟩-orbit with signature {A, B} is ℓ(a/b), attained at A/(A + B).
Consequently

    T_min(O_{A,B}) = ⌈ℓ(a/b)/2⌉.

*Proof.* Orbit elements are x = 2^α X/(2^α X + 2^β Y), {X,Y} = {A,B}, min(α,β) = 0 (April's
parametrization lemma), and tail(x) = 1 + len(frac ρ) with ρ = 2^β Y/(2^α X). Put c = b mod a ≥ 1, so
ℓ(a/b) = 1 + ℓ(c/a).

- X = A, α = 0: frac ρ = ρ_β/[a] with block c, so tail = 1 + F(a, c, β mod a) ≥ 1 + ℓ(c/a) = ℓ(a/b),
  with equality at β = 0.
- X = B, α = 0: frac ρ is the rotated block a in b bits, tail = 1 + F(b, a, β mod b) ≥ 1 + ℓ(a/b).
- X = B, β = 0, α ≥ 1: ρ = A/(2^α B) < 1, len ρ = 1 + F(a, c, ·), tail ≥ 2 + ℓ(c/a).
- X = A, β = 0, α ≥ 1, 2^α A > B: len ρ = 1 + F(b, a, ·), tail ≥ 2 + ℓ(a/b).
- X = A, β = 0, α ≥ 1, 2^α A < B: then α + a ≤ b, 2^α A is the unwrapped state (b, a, α), and
  frac ρ = [h]/(2^α A) is what remains of it after its first division: tail = F(b, a, α) ≥ ℓ(a/b). ∎

**Corollary.** T_min takes every positive integer value; e.g. T_min(O_{[F_n],[F_{n+1}]}) = ⌈(n−1)/2⌉ for
Fibonacci numbers F_n ≥ 2 (F_1 = F_2 = 1), since ℓ(F_n/F_{n+1}) = n − 1.

**Checks (`06`, exact):** the first-remainder formula on 76 025 unwrapped states, the two recursions on
72 021 + 71 115 states, the Lemma on all 147 140 states with a < 90, and the Theorem on all 1 196
coprime pairs 2 ≤ a < b ≤ 64 — no exception.

**Self-adversarial notes.**
- *How much is new?* The j = 0 case is the textbook fact that Euclid on (2^a − 1, 2^c − 1) runs on the
  exponents. The content is the rotations: step (1), where the window [j, j + c − 1] selects a stage
  h = s + ic of the *subtractive* algorithm, and the observation that selecting an intermediate stage can
  only lengthen the expansion. Probably folklore-adjacent; unchecked against the literature.
- *Is base 2 load-bearing?* Not in the Lemma: nothing but 2^h ≡ 1 mod [h] and digit concatenation is used,
  so it holds verbatim for repunits in any base g ≥ 2, i.e. for g^j(g^c − 1)/(g − 1) mod
  (g^a − 1)/(g − 1) (`07`: bases 2, 3, 5, 10, all states with a < 48). Base 2 is forced only by the orbit, whose
  generator is doubling.
- *Scale.* The family reaches T_min = t first at exponents of size φ^{2t}, i.e. moduli of size
  2^{φ^{2t}}: doubly exponential. Generic counterexamples are far smaller ({73, 205} against
  {255, 8191} for t = 3); the Mersenne family is the one that can be proved, not the extremal one.
