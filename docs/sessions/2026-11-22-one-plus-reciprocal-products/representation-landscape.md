# Other finite product representations of ℚ>0: what any of them must pay

**Provenance:** Jan, 2026-11-25: "they provide a finite way to decompose every rational into a product. Are there any
OTHER possible representation that would do the same, e.g. with better properties?" Follow-up: "⊕-Engel, zatím hrubou
silou, nejde-li selhání ukázat hned symbolicky", and on the Pratt basis: "neplatí vyšší cenu než klasická prvočísla,
ale dokáže i 'prvočísla faktorizovat'… jaká je tedy reálná nevýhoda?"

**Notes:** OpTeX summary of this file in `one-plus-reciprocal-notes-3.tex` (part III, 4 pp).

**State:** §1–4 are proofs plus one brute-force check (`scripts/75_oplus_engel.py`, run after the proof of §3).
§5 C1 was pre-registered (commit 3348d84) before its script was written.

---

## 1. No positive generating set gives uniqueness or a homomorphism (✅ PROVEN)

Let G ⊂ ℚ>1 be any set (finite or not, superparticular or not) whose finite products, without division, give every
rational r > 1.

- **Factorisations are never unique.** For g ∈ G and N large, g = (1 + 1/N) · gN/(N + 1) with both factors > 1; each is
  a product of elements of G, so g has a factorisation of length 1 and one of length ≥ 2. Iterating, every element has
  factorisations of every length beyond some point (infinite elasticity).
- **No representation is compatible with multiplication.** If rep : ℚ>1 → multisets over G with ∏ rep(r) = r and
  rep(rs) = rep(r) ⊎ rep(s), then from g = x₁⋯x_k (all xᵢ > 1, possible for every k) |rep(g)| ≥ k for all k, a
  contradiction.

The reason is that ℚ>1 has no atoms: there are always elements arbitrarily close to 1, and these witnesses are exactly
the superparticular ratios 1 + 1/N. ℕ under · has unique factorisation because only finitely many elements lie below
any given one, so it is the denominators that break uniqueness. The non-uniqueness of superparticular lists is
therefore not a defect of superparticulars: every positive commutative system has it, and uniqueness must be paid for
in one of four currencies (§2).

Trilemma: **positive**, **homomorphic** (compatible with ·) and **finite** — any two, never all three.

## 2. The four currencies

| System | Pays with | Unique | Homomorphic | No factoring needed | Size |
|---|---|---|---|---|---|
| Primes {p}, exponents in ℤ | **signs** | yes | yes | no | minimal |
| Pratt basis {p/(p−1)} (this session) | **signs** | yes | yes | no (recursively p − 1) | factors ≤ 2 |
| Finite Cantor, a_{k+1} ≥ a_k² (README §22) | **order condition** | yes | no | **yes** | digits at least square at each step; growth in bits of r: §6c |
| Telescoping m/n = ∏_{i=n}^{m−1} (i+1)/i | order condition | yes (reduced m/n) | no | yes | length m − n |
| Least length / least sum (this session) | **optimisation** | up to ties | no (§30) | no (ILP) | smallest |
| Stern–Brocot word in L, R | **non-commutativity** | yes, free monoid | no | yes | Σ CF partial quotients |

- **Signs.** ℚ>0 ≅ ℤ^(∞), so every basis gives a unique homomorphic representation; primes, {p/(p−1)} and {(p+1)/p}
  differ by unitriangular changes of basis. What differs between bases is which functions become linear (§5), not the
  structure.
- **Order.** The non-strict greedy Cantor expansion terminates (the excess M − N of the remainder strictly decreases)
  and is unique; the information goes into the size of the last factors. It is the counterpart of the
  Fibonacci–Sylvester greedy for Egyptian fractions.
- **Non-commutativity.** Every positive rational is a unique word in R: x ↦ x + 1 and L: x ↦ x/(x + 1) applied to 1
  (the continued fraction read as runs). This is the only currency that gives genuine freeness together with
  positivity; the price is composing maps instead of multiplying numbers. It ties to the CF ↔ Egypt theorem.
- **Optimisation.** Least length (A277608) and least sum: smallest lists, at the cost of an ILP and ties
  (atoms 20/9, 112/81, 135/52).

## 3. ⊕-Engel: considered and rejected (✅ PROVEN non-existence, 🔬 brute-force check)

Since x ⊕ y = (1 + x)(1 + y) − 1 (README §10), a superparticular product is a ⊕-sum of unit fractions, and the
Egyptian-fraction algorithms can be transported. The greedy transports to Cantor. The Engel expansion
x = 1/a₁ + 1/(a₁a₂) + … (finite and unique for rationals, no factoring) would transport to

  r = ∏ (1 + 1/d_k),  d₁ | d₂ | ⋯ | d_K strictly increasing.

**Lemma.** If r = m/n ∈ (1, 2) has such a representation with K factors, then v_q(n) ≥ K for every prime q | d₁.
*Proof.* r < 2 forces d₁ ≥ 2. A prime q | d₁ divides every d_k, hence no d_k + 1, so nothing cancels it:
v_q(n) = Σ_k v_q(d_k) ≥ K. ∎

**Corollary.** A rational in (1, 2) with squarefree denominator n has a ⊕-Engel representation only if r = 1 + 1/n
(5/3, 7/5, 11/6, 13/10 have none). The stricter Engel condition (nondecreasing d_{k+1}/d_k) is a special case, so it
fails too.

**Brute force** (`scripts/75_oplus_engel.py`, `data/75_output.txt`): all 650 727 chains with d_k ≤ 3000.
- Lemma: 0 violations.
- Coverage: 462 of the 12 232 rationals in (1, 2] with denominator ≤ 200 are hit (3.8 %; 200 of them are 1 + 1/n). The
  cap d ≤ 3000 makes this a lower bound, but non-coverage for squarefree denominators holds without the cap.
- Non-trivial hits have the predicted shape: 7/4 = 3/2 · 7/6, 15/8 = 3/2 · 5/4, 43/24 = 3/2 · 7/6 · 43/42,
  31/25 = 6/5 · 31/30.
- Every hit had exactly one representation; worthless since representations almost never exist.

**Why.** The Engel step x′ = a·x − 1 relies on multiplication distributing over +; it does not distribute over ⊕
(a·(x ⊕ y) ≠ ax ⊕ ay). A divisibility chain gives all factors common primes, which only pile up in the denominator. Any
milder chain condition that still forces shared primes hits the same lemma.

## 4. Is it worth searching further?

- **Signs:** no new structure is possible, only a choice of which functions to linearise (§5).
- **Non-commutativity:** Stern–Brocot is the answer and is classical.
- **Order vs optimisation:** the question first written here ("is there an admissibility rule giving every rational
  exactly one list with length and factors polynomial in the bit size?") was ill-posed: as stated the answer is a
  trivial yes (§6a). The meaningful version, with local rules, is §6.

## 5. The real cost of the Pratt basis {p/(p−1)}

What it gains over primes:
- **Euler φ is linear** (superparticular-gcd.md §5a): e(φ(n)) = e(n) − Σ_{p|n} δ_p, and Shapiro's iterated-totient
  height H(n) is read off as the number of 1's in R(n). Likewise (immediate; novelty not checked) the basis {(p+1)/p}
  linearises Dedekind's ψ(n) = n ∏_{p|n} (1 + 1/p): e(ψ(n)) = e(n) + Σ_{p|n} δ_p.
- "Factoring primes": a prime p gets the non-trivial coordinates of its Pratt tree.

What it costs:
1. **Computation.** In the prime basis a known prime p has the coordinate e_p = 1 for free. In the Pratt basis it needs
   the factorisation of p − 1, then of q − 1 for every q | p − 1, and so on, i.e. a Lucas–Pratt primality certificate
   (Pratt 1975: every prime has a short certificate built from the factorisation of p − 1). Short to check, but finding
   it means factoring p − 1, which in the worst case is as hard as factoring an arbitrary number of that size.
   "Factoring primes" is therefore not free: it is factoring their neighbours. For typical integers the overhead over
   `FactorInteger` is 1.0–2.7× (superparticular-gcd.md §8); the gap is unbounded on primes with hard p − 1 (C1 below).
2. **No new information.** The change of basis is unitriangular and the Pratt tree is a deterministic function of the
   primes: the coordinates are a reorganisation of the prime factorisation, not extra data about r.
3. **Classical arithmetic becomes harder to read.** d | n ⟹ d ≼ n (n = d·k with k an integer, whose coordinates are
   ≥ 0), but not conversely: 2 ≼ 3 (3 = 3/2 · 2) while 2 ∤ 3. v_p(n), rad(n), gcd and lcm are not read off directly
   (the duality φ ↔ rad of superparticular-gcd.md §5a).
4. **Signs remain.** The nonnegative cone is not ℚ>1: 4/3 = 2 · (3/2)⁻¹ has a negative coordinate although it is itself
   a superparticular ratio. A positive superparticular list for fractions still needs the optimiser (price of
   division), so the Pratt basis does not solve the positive problem; it lives in the "signs" currency.

**Pre-registered (before `scripts/76_pratt_cost.wl`):**
- **C1 🤔** For primes p = 2qr + 1 with q, r random primes of D digits, `SuperparticularCoordinates[p]` costs about
  `FactorInteger[2qr]` (factoring a 2D-digit semiprime), while the prime-basis coordinate costs one `PrimeQ[p]`.
  Prediction: ratio ≥ 100× at D = 15 and growing with D; at D = 25 seconds or more against milliseconds.
  *Falsify:* ratio below 10× at D = 25, or not growing with D.

**Results** (`data/76_output.txt`; one p per D, round trip checked):

| D | digits of p | `PrimeQ[p]` | `FactorInteger[p−1]` | `SuperparticularCoordinates[p]` | ratio |
|---|---|---|---|---|---|
| 10 | 20 | 0.08 ms | 2.1 ms | 1.7 ms | 21× |
| 15 | 30 | 0.11 ms | 26 ms | 27 ms | 249× |
| 20 | 41 | 0.20 ms | 190 ms | 195 ms | 974× |
| 25 | 50 | 0.23 ms | 3.7 s | 3.2 s | 13 813× |

- **C1 ✅.** The Pratt coordinates cost exactly the factorisation of p − 1 (the rest of the tree is negligible), and
  the ratio to the prime basis grows with D, roughly like semiprime factoring against a primality test. At a
  cryptographic size (two 100-digit q, r) the prime-basis coordinate of p is still milliseconds and the Pratt
  coordinate is out of reach.

## 6. Local rules with polynomial length and factors (Jan, 2026-11-25: "jak moc lokální musí pravidlo být?")

### 6a. Why the question needs locality (✅ PROVEN, 🔬 checked)

- **Small lists exist.** For r = m/n > 1 choose t ≤ m such that [nt, mt] contains a power 2^s. Go up from nt to 2^s by
  c → c + 2^{v₂(c)} (factor 1 + 1/odd(c)), and down from mt to 2^s by clearing the lowest set bit (halving at a pure
  power of 2); read backwards, the down steps are superparticular as well. This gives O(log m) factors, each ≤ m². It is
  a binary trick; we have not checked whether it is in the literature (the related integer bound is ℓ(N) ≤ ⌊log₂ N⌋ + popcount(N) − 1 in README §1).
  `scripts/77_binary_chain.py` (`data/77_output.txt`): 20 000 random m/n up to 3·10¹², product exact, length ≤
  1.39 · bits(m), largest factor ≤ m². Examples: 5/3 = 4/3 · 5/4; 13/10 = 31/30 · 9/8 · 19/18 · 39/38 (chain
  30 → 32 → 36 → 38 → 39).
- **Uniqueness by fiat.** Any deterministic algorithm defines a "rule" (admissible = what the algorithm outputs), so
  with any rule allowed the question is trivially positive.

What makes continued fractions, Engel and Cantor canonical is that the rule is **local**: a condition on a window of
w consecutive digits (plus conditions at the two ends), checkable without knowing r. Any fixed w is acceptable: a
w-window rule is a 2-window rule on (w−1)-tuples (higher-block presentation), so pairs are not essential. A window
growing with the list is excluded, since that readmits the algorithm-as-rule. Continued fractions show that the
non-commutative world has such a rule with O(b) digits each ≤ H, so the question is whether a **commutative analogue
of continued fractions** exists.

Counting does not decide it: with digits that square at each step and largest digit of B bits there are about 2^{2B}
lists, far more than the ~H² rationals of height H once B ~ log H.

### 6b. Threshold rules are Cantor's rule (✅ PROVEN)

Threshold class: a_{k+1} ≥ f(a_{k−w+2}, …, a_k) for some function f and fixed window w (no end conditions, or the same
end condition for both lists below).

**Lemma.** If the rule gives every rational at most one admissible finite list, then f(…, b) ≥ b² for every b ≥ 2 that
is admissible in some context.
*Proof.* 1 + 1/a = (1 + 1/(a+1)) · (1 + 1/(a(a+2))). Let a be admissible as the last digit after some context; a + 1
is then admissible there too (threshold). If f(…, a+1) ≤ a² + 2a, the lists […, a] and […, a+1, a² + 2a] are both
admissible and have the same product. So f(…, a+1) > a² + 2a = (a+1)² − 1. ∎

**Consequence.** The admissible lists of such a rule are Cantor-admissible (a_{k+1} ≥ a_k²). Finite Cantor expansions
are unique (README §22), so the representation, whenever it exists, is the greedy Cantor expansion. A threshold rule
with any window has nothing beyond Cantor; whether Cantor is polynomial decides the whole class.

### 6c. Size of the greedy Cantor expansion (pre-registered before `scripts/78_cantor_growth.py`)

Greedy step on r = 1 + u/v: a = ⌈v/u⌉, new excess u′ = ua − v = (−v) mod u, new denominator v(a+1). The excess
strictly decreases, so K ≤ u, and the digits at least square, so bits(a_K) ≥ 2^{K−1} bits(a₁). The largest digit is
polynomial in b = bits of r only if K = O(log b).

- **G1 🤔** For random r = m/n ∈ (1, 2) with b-bit m, n (b = 4, 8, 12, 16, 20; 300 samples each), the number K of
  greedy factors grows linearly in b (median K/b roughly constant, in [0.2, 1.5]), because u′ = (−v) mod u behaves
  like a uniform residue and u shrinks geometrically. *Falsify:* median K at b = 20 at most 1.5 × the median at b = 8
  (flat or logarithmic growth).
- Consequence if G1 holds: the largest digit has 2^{Θ(b)} = H^{Θ(1)} bits, exponential in the bit size, and threshold
  rules are dead. The digit bits are recorded, not predicted separately (they follow from squaring). A run is censored
  once a digit exceeds 2²⁴ bits.
- **G2 (follow-up, only if G1 holds) 🤔** An explicit family with K ≥ c·b, to turn G1 into a proof.

**Results** (`scripts/78_cantor_growth.py`, `data/78_output.txt`; b = 24–40 post hoc, same script with other b):

| b | 4 | 8 | 12 | 16 | 20 | 24* | 28* | 32* | 40* |
|---|---|---|---|---|---|---|---|---|---|
| median K | 1 | 2 | 4 | 5 | 6 | 7 | 7 | 8 | 9 |
| mean K | 1.41 | 2.54 | 3.75 | 4.77 | 5.69 | 6.65 | 7.25 | 8.18 | 9.50 |
| median bits of largest digit | 4 | 13 | 27 | 55 | 110 | 220 | 344 | 602 | 1682 |
| max bits of largest digit | 7 | 43 | 140 | 547 | 2476 | 8123 | 4357 | 22206 | 44315 |

(* post hoc; nothing censored.)

- **G1 ✅ on the pre-registered range.** Median K/b = 0.25–0.33 for b ≤ 20; the median at b = 20 is 3× the median at
  b = 8 (falsification threshold 1.5×).
- **Post hoc: K grows sublinearly.** K/b drifts down to 0.23 at b = 40; between b = 20 and 40 mean K grows by 1.67×
  (linear would be 2×, logarithmic 1.23×). Something like b/log b or b^{3/4} fits; the range cannot tell.
- **The digits are what matters, and they are superpolynomial (🔬).** Doubling b multiplies the median digit bits by
  4.2 (8 → 16), 11 (16 → 32), 15 (20 → 40): the local exponent d in bits ~ b^d rises 2.1 → 3.5 → 3.9, as for
  exponential growth (about 2^{b/5}), and unlike any fixed polynomial.
- **Verdict.** Threshold rules with any window are numerically dead: their only candidate (Cantor, §6b) needs digits with
  superpolynomially many bits for typical rationals. A proof needs G2 (an explicit family with K ≫ log b).

**G2 attempt (2026-11-25), not closed.**
- *Records* (`scripts/79_cantor_records.py`, `data/79_output.txt`; all reduced m/n ∈ (1, 2), n ≤ 2048): the longest
  expansion for an h-bit numerator has exactly K = h − 1 factors for h = 5…12 (13/7, 29/15, 49/25, 113/63, 163/83,
  474/239, 614/315, 1312/673, 2454/1229), digit bits doubling (2, 3, 5, 10, 21, 42, … for 1312/673). So the worst case
  is linear in b (🔬); the last digit then has about H bits.
- *No regular family seen.* The excess sequences of the records look random (`scripts/80_cantor_excess.py`,
  `data/80_output.txt`: 2454/1229 → 1225, 407, 399, 239, …). Excess decreasing by exactly 1 at each step exists only for
  K = 2 (none for K = 3…8 with v < 10⁶). The natural families (2 − 1/n, a/(a−1) − ε) follow the squaring tail
  ∏(1 + x^{2^j}) and give K ≈ log log H only.
- *Why it is hard.* Continuity (a rational close to a real shares its first digits) gives only K ≳ log b. Beyond that,
  long expansions need repeated cancellation: in s = 1/(r − 1) = N/q the step is a = ⌈s⌉, p = aq − N,
  q′ = p / gcd(p, N(a+1)), N′ = N(a+1)/gcd(…), so the denominators shrink only if the residues p stay large.
- *Plausible construction, unproved.* Fix q₀ and choose the first digit a₀ digit by digit in the mixed radix
  (q₁, q₂, …): p_k depends only on a₀ mod q₁⋯q_k, so each level can pick its residue to keep q_{k+1} ≥ q_k/2. If each
  level has a good choice, b ≈ Σ log q_k and K ≈ √(2b) ≫ log b. Proving that a good choice exists needs a bound on
  value sets of polynomials of degree ~2^k mod q_k (Weil-type), valid only while 2^k ≪ √q_k. Status: G2 ⏸️ open;
  "threshold rules are dead" stays 🔬.

### 6d. Non-threshold local rules: what they must survive

- **The relations to kill.** (1 + 1/x)(1 + 1/y) = 1 + 1/a ⟺ (x − a)(y − a) = a(a + 1), so every divisor d of a(a+1)
  gives 1 + 1/a = (1 + 1/(a+d))(1 + 1/(a + a(a+1)/d)) (checked for a < 300). Lemma 6b uses d = 1; telescoping
  (a → 2a, 2a+1) is d = a. A unique rule must forbid one side of each of these, and of the longer relations.
- **Subsets of Cantor add nothing.** A rule whose admissible lists are all Cantor-admissible yields the greedy Cantor
  expansion or nothing. A new rule must allow a_{k+1} < a_k² somewhere and kill the relations with holes, not thresholds.
- **Height inflation (heuristic).** Dividing the remainder by (a+1)/a multiplies its denominator by up to a + 1, so a
  digit chosen by approximating the remainder (greedy, alternating signs, any "nearest" rule) makes the next digit
  about the square of the current one. Polynomial size needs digits chosen by divisibility (a | numerator,
  a + 1 | denominator), as in the integer-chain picture of README §35. This is the commutative obstacle: the
  continued-fraction step x ↦ 1/x − a does not raise the height.

Examples (verdicts by hand, no runs unless stated):
1. **Jan's Pratt rule** R(a_k) ⊆ R(a_{k+1}) (a_k ≼ a_{k+1}): not unique. 2 = [1] = [2, 3] (R(2) = {1} ⊆ R(3) = {1, 2}),
   4/3 = [3] = [6, 7]; in general [a] = [2a, 2a+1] whenever 2a + 1 is prime (n ≼ n + 1 for n + 1 prime). The rule
   contains all Engel chains (d | n ⟹ d ≼ n). It does not force a common factor of a_k − 1 and a_{k+1} − 1: 3 ≼ 6
   while gcd(2, 5) = 1.
2. **Alphabet rules** (window 1, digits from a fixed set): all digits even ⟹ every product has odd reduced numerator,
   so 2 has no representation; and 5/4 = 7/6 · 15/14 (d = 2) with both digits even. Sparse alphabets lose existence,
   rich ones keep relations.
3. **Binary chain rule** (§6a read as a digit rule): odd digits with a_{i+1} = odd part of (a_i + 1), then a power of
   2, then a_{i+1} = (a_i + 1)·2^e, e ≥ 1. Local, polynomial, divisibility-type. Not unique: 5/3 = [3, 4] = [15, 2, 24]
   (odd multipliers t = 1 and t = 5 of the chain). Open whether a local tweak removes the multiplier.
4. **Alternating products** r = ∏ (1 + (−1)^{k+1}/a_k), a_k increasing (Pierce-like): Lemma 6b does not apply (it
   needs two + factors), the excess follows Euclid's u′ = v mod u, but by height inflation the digits should still
   square (🤔).
5. **Euclidean window-3 rule** a_{k+1} ≡ a_{k−1} (mod a_k), a_{k+1} > a_k (digits shaped like CF denominators;
   neighbours coprime when the first two are; geometric growth): untested.

### 6e. Can a local condition remove the multiplier of the binary rule? (pre-registered before `scripts/81_binary_rule_peak.py`)

Binary-rule lists of r = m/n ∈ (1, 2) correspond to odd t with a power 2^s in [nt, mt] (even t repeat a list, the
digits are invariant under doubling the chain). There are infinitely many such t. The only place in the list where
the two phases meet is the peak: last up step 2^j (into 2^s) and first down step 2^{j′} (out of 2^s). Candidate local
conditions on that pair: P1 j′ < j, P2 j′ ≤ j, P3 j′ = j − 1, P4 j′ > j, P5 j′ = j (vacuous when a phase is empty).

- **B1 🤔** No P1–P5 leaves exactly one t for every reduced m/n ∈ (1, 2) with n ≤ 40 (odd t ≤ 4001). Expected: each
  leaves several t for some r, or none for some r. Reason: all candidates see only the exponents at the peak, and
  for large t these exponents take every value pattern infinitely often.
- **B2 🤔** Distinct odd t give distinct digit lists (no accidental coincidences), same range.

**Results** (`scripts/81_binary_rule_peak.py`, `data/81_output.txt`; 489 rationals, odd t ≤ 4001):

| condition | r with 1 admissible t | r with ≥ 3 | admissible t for 3/2 |
|---|---|---|---|
| P1 j′ < j | 0 | 489 | 343 |
| P2 j′ ≤ j | 0 | 489 | 684 |
| P3 j′ = j − 1 | 2 | 485 | 2 |
| P4 j′ > j | 0 | 489 | 636 |
| P5 j′ = j | 5 | 484 | 342 |

- **B1 ✅.** No peak condition comes close: every one leaves hundreds of t for almost all r (a positive share of all
  odd t ≤ 4001). Example: 3/2 = [2] = [3, 8] = [7, 4, 20] = [13, 7, 8, 18, 38] = ….
- **B2 ✅.** 0 coincidences: distinct t give distinct lists, so the non-uniqueness is exactly the multiplier.
- **Why (post hoc).** The digit recurrences a_{i+1} = odd(a_i + 1) and a_{i+1} = (a_i + 1)·2^e are the same for every t,
  so a condition on exponents cannot see t. Picking one t means picking the least t with a power of 2 in [nt, mt],
  a condition on the fractional part of log₂ n t, which no fixed window of digits sees. Binary rule: considered and
  rejected as a canonical form (it remains a cheap polynomial representation, §6a).

### 6f. Three more candidates (Jan, 2026-11-25: "postupuj autonomně"; pre-registered before scripts 83–85)

**F. Stern–Brocot chain (new idea).** If p/q < p′/q′ are Farey neighbours (p′q − pq′ = 1), their ratio is
p′q/(pq′) = 1 + 1/(pq′), a superparticular ratio. So a chain of Farey neighbours gives a superparticular product, and
the chain of **left Stern–Brocot ancestors** of r = m/n (from 1/1 up to m/n, each the left parent of the next) is
canonical: digits a_i = p_i q_{i+1}.
- ✅ Every r > 1 has exactly one such chain (left parents are unique), digits ≤ mn (p_i ≤ m, q_{i+1} ≤ n): canonical,
  no factoring, no optimisation, polynomial digits.
- 🔬 Length = c₀ + c₂ + c₄ + … − [the CF [c₀; c₁, …] has odd length] (`scripts/82_stern_brocot_chain.py`,
  `data/82_output.txt`, 5000 random r, 0 failures; the parity term was found after a first check failed). So length is
  half the Stern–Brocot word: unary in the partial quotients. Integers are the worst case: N = [1, 2, …, N−1], the
  telescope. Examples: 5/3 = [2, 9] (same as Cantor), 13/10 = [4, 35, 90].
- Locality: the rule is a window-2 condition on the **partial products** x_i (x_i is the left parent of x_{i+1}), not on
  the digits. That is a third kind of locality, between digit windows and algorithms; recorded as such.
- **F1 🤔** For random m/n ∈ (1, 2) with b-bit n (b = 8 … 40, 300 samples), the mean length grows faster than b
  (sum of partial quotients is typically ~ b², heuristic), and the maximum over the sample is far above b. Falsify:
  mean length ≤ 2b at b = 40.

**E. Euclidean window-3 rule.** a_{k+1} ≡ a_{k−1} (mod a_k), a_{k+1} > a_k, with virtual a₋₁ = 0, a₀ = 1 (so a₂ ≡ 1
(mod a₁)): digits shaped like CF denominators.
- **E1 🤔** Uniqueness or existence fails among reduced m/n ∈ (1, 2) with n ≤ 30 (all admissible lists with digits
  ≤ 3000). Reason: nothing in the rule matches the relations of §6d to holes.

**A. Alternating products** r = ∏ (1 + (−1)^{k+1}/a_k): at a + step take the largest a with 1 + 1/a ≥ r, at a − step
the largest b with 1 − 1/b ≤ r.
- ✅ Termination: the excess follows u′ = v mod u (Euclid), strictly decreasing.
- ✅ Squaring: r ∈ (1 + 1/(a+1), 1 + 1/a] gives r/(1 + 1/a) ∈ (1 − 1/(a+1)², 1], so b ≥ (a+1)²; symmetrically the next
  a ≥ b² − 1. This makes the height-inflation heuristic of §6d a theorem for this rule.
- **A1 🤔** Digit bits grow superpolynomially as for Cantor: median bits of the largest digit at b = 20 at least 50, and
  doubling b multiplies them by more than 4 (b = 8 → 16 → 32).

**Results of 6f** (`scripts/83_sb_chain_length.py`, `84_euclid_rule.py`, `85_alternating.py`; `data/83–85_output.txt`):
- **F1 ✅, weakly.** Mean length 14.6, 40.2, 49.4, 97.9, 87.7 for b = 8 … 40 (2.19 b at b = 40, criterion > 2b met by a
  hair); the mean is driven by single large partial quotients (max 2567 at b = 32). The median grows steadily:
  8, 18, 29, 44, 56, i.e. median/b = 1.0 → 1.4, consistent with b log b (typical sum of partial quotients). Typical
  length near-linear, worst case unary (integers, large partial quotients).
- **E1 ✅.** Of 277 targets only 115 are represented (digits ≤ 3000; missing 10/7, 13/7, 11/8, …) and 63 have several
  lists: 3/2 = [2] = [4, 5], 5/3 = [2, 9] = [3, 4] = [4, 5, 9]. Structural reason: the telescope [a] = [2a, 2a+1]
  always satisfies 2a + 1 ≡ 1 (mod 2a).
- **A1 ✅.** Median bits of the largest digit 14, 62, 126, 828 at b = 8, 16, 20, 32 (×4.4 and ×13 per doubling);
  K ≈ 0.3 b as for Cantor. Alternating signs do not escape squaring (proved above).

**R. Compressing the runs of the Stern–Brocot chain (pre-registered before `scripts/86_run_compression.py`).**
Inside a run the chain is x_k = (P + kp)/(Q + kq), k = 0 … c, with p/q the fixed right parent (pQ − Pq = 1). Then
x_{k′}/x_k = 1 + (k′ − k)/((P + kp)(Q + k′q)), superparticular iff (k′ − k) | (P + kp)(Q + k′q). For integers
(P/Q = 1/1, p/q = 1/0) this is the integer chain c → c + d, d | c, where the binary chain works with no multiplier
(the start is fixed). Candidate canonical compression: steps = the binary digits of c, highest first (H) or lowest first
(L), starting at k = 0.
- **R1 🤔** For runs with c ≥ 4 in random r (b = 16, 32), the H or L compression is admissible (every step
  superparticular) for under 20 % of runs; integer-like runs (p = 1, q = 0) always succeed. If so, binary compression
  is not a general fix.

**Results** (`scripts/86_run_compression.py`, `data/86_output.txt`; runs with c ≥ 4 from 400 random r per b):

| b | runs | H admissible | L admissible |
|---|---|---|---|
| 16 | 339 | 19.5 % | 25.1 % |
| 32 | 696 | 17.5 % | 21.8 % |

- **R1 mixed.** H under 20 % as predicted; L slightly above (25 %, 22 %), so the threshold is missed for L. Either way
  binary compression fails for most runs.
- **❌ my side claim "integer-like runs always succeed".** Integer runs 1/1 → N/1: H succeeds for 0 and L for 8 of
  1996 N. The working integer chain (1 → 2 → 4 → 6 → 7) doubles first and is not the bit schedule of c = N − 1; I
  conflated the two. (No integer-like runs occur in (1, 2) anyway.)
- **Post hoc: the right analogue of doubling.** The step δ = P + kp always divides (P + kp)(Q + k′q), and it maps
  y_k = P + kp to (1 + p) y_k: geometric growth inside every run, base 1 + p (doubling for integers, p = 1). A down
  phase with steps P(1 + p)^i (each added at most p times) stays admissible, but it reaches only remainders divisible by
  P; others need the second factor Q + k′q or unit steps. Open whether a deterministic schedule exists that is
  polynomial for every run and whose compressed lists are still parsed uniquely.

### 6g. Where §6 stands

| rule | unique | exists for all r | digits | length |
|---|---|---|---|---|
| threshold (any window) = Cantor | ✅ | ✅ | superpolynomial (🔬) | ~0.3 b |
| ⊕-Engel (divisibility chain) | — | ❌ | — | — |
| Jan's Pratt chain a_k ≼ a_{k+1} | ❌ | — | — | — |
| binary rule | ❌ (multiplier t) | ✅ | ≤ m² | O(b) |
| Euclidean window 3 | ❌ | ❌ | — | — |
| alternating products | ✅ (greedy) | ✅ | superpolynomial (squares, proved) | ~0.3 b |
| Stern–Brocot chain (state-local) | ✅ | ✅ | ≤ mn | Σ alternate partial quotients (median ~ b log b, worst unary) |

The Stern–Brocot chain is the first canonical form with polynomial digits; its only defect is the unary length of
long runs, exactly the defect of the Stern–Brocot word against the continued fraction. The open question is now
concrete: compress runs (base 1 + p doubling inside a run) without losing uniqueness.

### 6h. What is compressed, and canonical forms as descent maps (Jan: "RLE stern-brocott cesty řešením není, že, co tady přesně komprimujeme?")

- **Not the path.** Run-length encoding the Stern–Brocot path is the continued fraction: a description of r, not a
  product. What has to be compressed is the **total factor of a run**: c steps give c superparticular factors whose
  product x_c/x₀ = 1 + c/(P z_c) (z_c = Q + cq) has numerator c and is not superparticular. Compression = writing
  this ratio of excess c as few superparticular factors, canonically.
- **✅ Jump lemma.** From the end x_c = m/n of the last run, the jump back to x_{c−δ} is one superparticular step iff
  δ | mn. *Proof.* The condition is δ | y_{c−δ} z_c with y_{c−δ} = y_c − δp, so δ | y_c z_c = mn. ∎
- **✅ Canonical forms = descent maps.** Call a canonical form hereditary if the list of r is the list of some
  predecessor r′ plus one digit, as convergents are prefixes of a continued fraction. Such forms are exactly maps
  T: ℚ>1 → ℚ≥1 with r/T(r) superparticular whose iterates reach 1: the lists are the T-orbits read backwards, and
  existence and uniqueness are automatic (T defines a tree). The Stern–Brocot chain is T = left parent, Cantor is
  T = remove the first greedy factor (hereditary on suffixes). A window-2 rule on partial products is "x_i = T(x_{i+1})".
- **✅ Height descent gives polynomial digits.** If H(T(r)) < H(r) for all r, the length is at most H and every digit
  is at most about H³: with r′ = T(r) < r, r − r′ ≥ 1/(n n′) and a = r′/(r − r′) ≤ r′ n n′. The left parent always
  decreases the height (p′ < p, q′ ≤ q), so a height-decreasing predecessor always exists.
- **Height-greedy descent T_h:** T_h(r) = the predecessor r a/(a+1) ≥ 1 of least height (tie: least a). For integers it
  is binary-like: 7 → 6 → 3 → 2 → 1. Finding it needs the divisors of m and n (candidates a ≡ 0 mod g₂ | n,
  a ≡ −1 mod g₁ | m), so it costs factoring.

**Pre-registered (before `scripts/87_height_descent.py`):**
- **T1 🤔** For random m/n ∈ (1, 2) with b-bit n (b = 8, 16, 24, 32, 40; 200 samples), the depth of T_h is at most
  3b for every sample, and mean depth / b stays roughly constant (≤ 2). *Falsify:* some sample deeper than 3b, or
  mean depth / b growing steadily.
- **T2 🤔** On the same samples the maximum depth of T_h is far below the maximum Stern–Brocot length (the heavy tail
  of long runs disappears).

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Results** (`scripts/87_height_descent.py`, `data/87_output.txt`; post hoc `scripts/88_height_descent_adversarial.py`,
`data/88_output.txt`):

| b | 8 | 16 | 24 | 32 | 40 |
|---|---|---|---|---|---|
| T_h depth, mean | 4.2 | 7.3 | 10.4 | 13.0 | 15.5 |
| T_h depth, max | 9 | 12 | 17 | 23 | 24 |
| Stern–Brocot length, max | 249 | 855 | 1374 | 1964 | 2836 |
| largest digit, bits (max) | 12 | 21 | 28 | 37 | 43 |

- **T1 ✅.** Every sample within 3b (max 0.6 b); mean depth / b = 0.53, 0.46, 0.43, 0.41, 0.39, slightly falling.
- **T2 ✅.** The heavy tail is gone: max depth 24 against 2836 at b = 40.
- **Digits** stay at about H (≤ b + 3 bits), well inside the proven H³.
- **Post hoc, adversarial.** Exhaustive over all reduced m/n ∈ (1, 2) with n ≤ 300: max depth / bits(m) = 1.17
  (59/31, depth 7). Long-run families: 2 − 1/N and (3N+3)/(2N+1) with N ≈ 2^e give depth ≈ b/2; 1 + 2/N gives 2;
  Fibonacci ratios ≤ 0.70 b. But single steps can creep: 563/283 → 562/283 → 560/283 lowers the height by 1 and 2 (worst
  one-step ratio 0.998, two-step 0.995), like odd N → N − 1 for integers; the creep makes the numbers more divisible
  and big drops follow. So a proof of depth O(b) needs an amortised argument; status 🔬.
- **✅ Integers (post hoc).** On integers T_h(N) = N/2 for even N and N(p − 1)/p for odd N with p its least prime
  factor (N − 1 for prime N); checked for N ≤ 3000. An odd step lands on an even number, so two steps take N below
  N/2: depth ≤ 2 log₂ N + 1 for every N (observed max 1.58 · bits(N) for N ≤ 3000). This is the amortised pattern
  the fraction case needs: a slow step followed by a guaranteed fast one, i.e. a potential that drops by a constant
  every step (here Φ = 2 log₂ N + [N odd]).
- **Verdict.** T_h is a hereditary canonical form (state-local, a tree) with digits ≤ H³ proven and depth ≈ 0.4 b
  observed: it meets the goal of §6, except that computing it needs the divisors of m and n (factoring), and the
  depth bound is unproved.

**Pre-registered follow-up (before `scripts/89_smooth_descent.py`):**
- **C1 🤔** Restricting the candidates to divisors of the 100-smooth parts of m and n, plus the left parent (which
  is the candidate g₁ = m, g₂ = n), so that no factoring is needed: mean depth at most 2× that of T_h and every sample
  within 3b, same samples. *Falsify:* either bound broken at some b ≤ 40.

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Results** (`scripts/89_smooth_descent.py`, `data/89_output.txt`; post hoc `scripts/90_smooth_bound_scan.py`,
`data/90_output.txt`):
- **C1 ✅.** Mean depth of the 100-smooth variant T_B: 4.4, 7.9, 11.8, 15.8, 20.5 (mean/b ≈ 0.5, constant), 1.03–1.33×
  that of T_h; max 10, 14, 23, 30, 56, all within 3b.
- **Post hoc: the tail is fragile.** Mean depth / b and max depth for smaller B:

| B | b = 8 | 16 | 24 | 32 | 40 |
|---|---|---|---|---|---|
| 1 (left parent and a_min only) | 0.70 / 16 | 0.97 / 148 | 1.48 / 1374 | 1.08 / 150 | 1.29 / 444 |
| 2 | 0.65 / 17 | 0.69 / 67 | 0.85 / 266 | 0.89 / 109 | 0.93 / 120 |
| 10 | 0.60 / 12 | 0.59 / 24 | 0.61 / 54 | 0.71 / 109 | 0.77 / 268 |
| 100 | 0.54 / 10 | 0.49 / 14 | 0.49 / 23 | 0.49 / 30 | 0.51 / 56 |

  Small B brings back the Stern–Brocot tail, and even for B = 100 the maximum grows faster than b. Reading: a long run
  can be shortcut in one step only by δ | mn (jump lemma), so the divisors of mn are what compresses runs; a fixed
  smoothness bound misses the runs whose useful δ has a large prime. The robust version is T_h, with factoring.

### 6i. Where §6 stands now

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

| canonical form (descent map T) | digits | length | cost |
|---|---|---|---|
| Cantor (greedy first factor) | superpolynomial (🔬) | ~0.3 b | none |
| alternating greedy | superpolynomial (squares, ✅) | ~0.3 b | none |
| Stern–Brocot left parent | ≤ mn (✅) | Σ alternate partial quotients, worst unary | extended Euclid |
| smooth height descent T_B (B = 100) | ≤ H³ (✅) | ~0.5 b, tail growing (🔬) | trial division by primes ≤ B |
| height-greedy descent T_h | ≤ H³ (✅), ≈ H observed | ≈ 0.4 b, ≤ b + 2 for n ≤ 1000 (🔬) | factoring m, n at each step |
| **2-adic numerator descent T₂ (§6k)** | **< m (✅)** | **≤ 2 log₂(m − n) + 1 (✅), ≈ 0.86 b observed** | **one v₂ and one gcd per step** |

Open: (i) prove depth(T_h) = O(b) (amortised; single steps can creep); (ii) is factoring necessary for polynomial
length, i.e. does every cheap descent map have a heavy tail? The jump lemma suggests the run lengths force the
divisors of mn, but that is not a proof.

### 6j. Anatomy of the creep, and a worst-case test (Jan: "ano, pojď na to")

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Anatomy** (`scripts/91_creep_anatomy.py`, `data/91_output.txt`). The moves of T_h are combinations of two pure
moves: numerator m → m − d with d | m (ratio m/(m − d) superparticular iff d | m), and denominator n → n + d′ with
d′ | n; both followed by reduction. When n is prime the denominator stays fixed and T_h is the integer descent
m → m − d with the largest d | m, d ≤ e = m − n (excess), down to (n+1)/n → 1. Example 563/283: excess 280, 279, 277,
137, 32, 11, 4, 3, 1, 0. For all reduced m/n, n ≤ 200, the first step is a pure numerator move in 5111 of 12231 cases,
and 2734 of the 2735 creeping first steps (height ratio > 0.9) are numerator moves.

So a creep is an m without a divisor just below e. How often that happens is the problem of integers with a divisor in
an interval: recalled from memory, not checked (Ford, Annals 2008), the density of integers with a divisor in (y, 2y]
decays like (log y)^{−δ} (log log y)^{−3/2}, δ = 1 − (1 + log log 2)/log 2 ≈ 0.086. If so, creeps lengthen slowly as
numbers grow and depth O(b) may fail by a slowly growing factor. A potential of the integer type (2 log N + [N odd])
cannot capture that, so the worst case is tested before looking for Φ.

**Pre-registered (before `scripts/92_worst_case_prime_denominator.py`):**
- **W1 🤔** For prime n near 2^k (k = 12, 16, 20; three primes each), the maximum over m ∈ (n, 2n) (all m for k ≤ 16,
  50 000 random m for k = 20) of depth / bits(m) stays bounded: at most 1.5 and not increasing steadily with k.
  *Falsify:* the maximum grows with k (e.g. 1.2 → 1.4 → 1.6).
- **W2 🤔** The deepest orbits are numerator creeps (fixed prime denominator), as in the anatomy above.

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Results** (`scripts/92_worst_case_prime_denominator.py`, `data/92_output.txt`):

| k | max depth / bits(m), three primes n ≈ 2^k | depth of the worst orbit |
|---|---|---|
| 12 (all m) | 0.92, 0.86, 1.00 | 12, 12, 14 |
| 16 (all m) | 1.00, 1.00, 1.00 | 17, 17, 17 |
| 20 (50 000 m) | 0.95, 0.95, 0.95 | 20, 20, 20 |

- **W1 ✅.** The worst case is about one step per bit and does not grow from k = 12 to 20. Whatever the
  divisor-in-interval density does, it does not show up in this range.
- **W2 ✅.** In every worst orbit all steps but the last keep the prime denominator fixed.

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Exhaustive (post hoc,** `scripts/93_exhaustive_depth.py`, `data/93_output.txt`**):** all 304 191 reduced m/n ∈ (1, 2)
with n ≤ 1000: depth(T_h) ≤ bits(m) + 2, equality in 4 cases (first 719/401, depth 12). 🔬 conjecture:
depth(T_h) ≤ b + O(1).

### 6k. A descent with a proved polynomial bound: 2-adic numerator descent T₂ (proof first)

**Definition.** For r = m/n > 1 reduced, e = m − n, J = ⌊log₂ e⌋, v = v₂(m): T₂(r) = (m − d)/n reduced, with
d = 2^{min(v, J)}.

**✅ Theorem.** T₂ is a descent map: r/T₂(r) = m/(m − d) = 1 + 1/((m − d)/d) is superparticular (d | m) and
T₂(r) ≥ 1 (d ≤ e). Digits a = (m − d)/d < m. No factoring: only v₂ and one gcd per step. The depth is at most
(L + 1)(L + 2)/2 with L = ⌊log₂ e⌋ ≤ b, so length O(b²) and digits < H: **a hereditary canonical form, polynomial in
both, provably.**
*Proof of the depth bound.* Let g = gcd(m − d, n), e′ = (e − d)/g the new excess. (i) If v ≥ J then d = 2^J and
e − d < 2^J, so J drops. (ii) If v < J and g > 1 then e′ ≤ (e − 1)/2, so J drops. (iii) If v < J and g = 1 then
e′ = e − d (J does not grow) and the new numerator m − 2^v has v₂ ≥ v + 1. So between two drops of J there are at most
J steps of type (iii), and the level J = 0 (e = 1) ends in one step ((n+1)/n → 1). Summing J + 1 over the levels
L, L − 1, …, 0 gives the bound. ∎

**Pre-registered (before `scripts/94_two_adic_descent.py`):**
- **D1 (implementation check)** Orbits of T₂ end in 1, products reproduce r, depth ≤ (L+1)(L+2)/2, for all reduced
  m/n ∈ (1, 2) with n ≤ 300 and 200 random r per b ∈ {8, 16, 24, 32, 40}.
- **D2 🤔** Typical depth is far below the bound and far above T_h: mean depth between b and b²/4 at b = 40, and the
  worst sample within a factor 3 of the bound only for small b.

**Results** (`scripts/94_two_adic_descent.py`, `data/94_output.txt`; `scripts/95_two_adic_linear_bound.py`,
`data/95_output.txt`):
- **D1 ✅.** No violation for n ≤ 300 or the random samples; products reproduce r; digits < m.
- **D2 ❌.** Mean depth 5.7, 12.5, 20.2, 27.7, 34.5 for b = 8 … 40, i.e. 0.71–0.87 b, **below** b, and the worst sample
  is 0.07 of the quadratic bound at b = 40. The quadratic bound was loose; the reason gives a linear one:

**✅ Theorem (linear bound).** depth(T₂(m/n)) ≤ 2⌊log₂(m − n)⌋ + 1.
*Proof.* Odd n: every reduction g divides n, so it is odd and does not change v₂ of the numerator. While v < J each
step raises v by at least 1 (v₂(m − 2^v) ≥ v + 1) and J does not grow: at most L such steps. Once v ≥ J, a step
subtracts 2^J, so J drops, and the new numerator has v₂ ≥ J > J′: from then on every step drops J, at most L + 1
steps. Even n: m is odd, so v = 0, d = 1 and g is even, hence e′ ≤ (e − 1)/2 and J drops; denominators only lose
factors, so once odd they stay odd and the odd case applies to the remaining levels. Total ≤ 2L + 1. ∎
- Check: all 304 191 reduced m/n ∈ (1, 2) with n ≤ 1000, no violation, bound attained 999 times; 2000 random r for
  each b = 64, 128, 256, 400, no violation, max depth / (2L + 1) = 0.66 → 0.55; an adversarial family
  (n = 2^k · odd, excess 2^j − 1) reaches 0.67.

**What this settles.** T₂ is a hereditary canonical form (a descent map, so one list per rational) with length
≤ 2 log₂(m − n) + 1, digits < m, and cost one v₂ and one gcd per step: polynomial in both, provably, without
factoring. It is the binary rule of §6a done right: walking down from m towards n instead of through a power of two
removes the multiplier t. Novelty not checked: we have not searched the literature for this descent, for the bound, or for O(log)
superparticular representations of rationals in general. Locality is state-local (window 2 on partial
products: x_i = T₂(x_{i+1})), not a window on digits.

## 7. Literature check (2026-11-25, Jan: "zkus to dohledat … ať víme, jestli neobjevujeme kolo")

About a dozen web searches plus the pages and abstracts listed; saved copies in `papers/` (`melham-2009-engel-product-expansions.txt`,
`wikipedia-superparticular-ratio.txt`). Not read in full: the Knopfmacher papers, Wilson's archive notes, the
Bloom–Elsholtz survey, Campbell's paper. "Not found" below means not found in this short search, not "new".

**Found, i.e. known:**
- *Existence of decompositions.* Every ratio > 1 is a product of superparticular (epimoric) ratios via the telescope,
  and each one splits as (2n+2)/(2n+1) · (2n+1)/(2n); both go back to Greek music theory and are stated on the
  Xenharmonic wiki (seen through a search snippet; the page blocks text browsers).
- *Farey neighbours (§6f F).* bc − ad = 1 ⟹ (c/d)/(a/b) = bc/(ad) superparticular is known in tuning theory: Erv
  Wilson's 1996 notes ("Epimore Tree", "Mediant & Epimore") and Narushima, *Microtonality and the Tuning Systems of Erv
  Wilson* (2017), Fig. 6.1, "Farey series of order 5 with superparticular intervals between each ratio"; Wilson's Scale
  Tree is his rediscovery of the Stern–Brocot tree. The left-ancestor chain as a canonical product and its length
  formula were not found.
- *⊕-Engel (§3)* is the **Engel product expansion** of A. and J. Knopfmacher, Monatsh. Math. 104 (1987) 29–44:
  A = ∏ (1 − 1/(a₁⋯a_n)) for 0 < A < 1 (with a product of 1 + 1/(a₁⋯a_n) for A > 1), a₁ ≥ 2, a_{n+1} ≥ a_n − 1,
  unique with nondecreasing digits; infinite expansions, and rationals need not terminate (A. Knopfmacher,
  "Rational numbers with predictable Engel product expansions", Applications of Fibonacci Numbers 5, 1993; R. S. Melham,
  JIS 12 (2009) 09.6.4). Our lemma (v_q(n) ≥ K for finite ones) was not seen in what we read.
- *Cantor products* (Cantor 1869) and the Knopfmacher constructions of ℝ were already in README §1; A. Knopfmacher also
  has a "radix product" (Fibonacci Quart. 28 (1990) 290–297).
- *Integers.* A277608 (least number of factors, Myers 2016, from UKMT MOG 2016 problem 5), A117497 (divisor addition
  chains b → b + d, d | b; J. M. Campbell, Integers 24 (2024) A94), A014701. The bound ⌊log₂ N⌋ + popcount(N) − 1 is the
  binary-method bound of addition chains; on integers T₂ climbs by doubling to 2^{⌊log₂ N⌋} and then adds the lower bits
  from the top, a chain of that same length (whether this exact chain is named somewhere: not checked).
- *Additive analogue of the goal.* For Egyptian fractions "short and small" is a known theme: Yokota (J. Number Theory 24,
  1986) calls an algorithm *ideal* if it gives short expansions without large denominators; Tenenbaum–Yokota (J. Number
  Theory 35, 1990) give ≤ (1 + o(1)) log N / log log N terms with denominators ≤ 4N (log N)² log log N; Bleicher–Erdős
  (1976) started it. These are algorithms, not hereditary canonical forms.

**Not found:** rationals (non-integers) as products of few superparticular ratios with an O(log) bound or least counts;
the 2-adic descent T₂ and its bound 2⌊log₂(m − n)⌋ + 1; canonical forms as descent maps; the height-greedy descent;
the threshold lemma of §6b; the atomless no-go of §1 as stated (it is ordinary factorisation-theory reasoning; the
statement itself was not searched).

## 8. Canonical against optimal length (pre-registered before `scripts/96_vs_shortest.*`)

ℓ(r) = least number of superparticular factors (paclet `Method -> "Shortest"`, exact search; feasible to about
12 bits). Compared with the lengths of T₂ (§6k) and T_h (§6h).
- **S1 🤔** T_h ≤ T₂ in at least 90 % of cases (T_h is a greedy on height, T₂ ignores the divisors of m and n).
- **S2 🤔** ℓ grows more slowly in b than both canonical lengths: mean T₂ / mean ℓ is larger at b = 12 than at b = 6.
  Data: all reduced m/n ∈ (1, 2) with n ≤ 64, and 100 random m/n with b-bit n for b = 6, 8, 10, 12 (30 s limit per ℓ,
  timeouts counted and dropped).

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Results** (`scripts/96_vs_shortest_samples.py`, `96_vs_shortest_ell.wl`, `96_vs_shortest_summary.py`;
`data/96_*.csv`, `data/96_output.txt`; 4 timeouts at b = 12 dropped):

| sample | mean ℓ | mean T_h | mean T₂ | T₂ / ℓ | T_h / ℓ | T_h ≤ T₂ | T_h = ℓ | max T₂ − ℓ |
|---|---|---|---|---|---|---|---|---|
| all n ≤ 64 (1259) | 2.77 | 3.18 | 3.79 | 1.37 | 1.15 | 98 % | 67 % | 5 |
| b = 6 | 2.94 | 3.49 | 4.06 | 1.38 | 1.19 | 96 % | 62 % | 4 |
| b = 8 | 3.23 | 4.07 | 5.71 | 1.77 | 1.26 | 98 % | 47 % | 7 |
| b = 10 | 3.75 | 5.14 | 7.51 | 2.00 | 1.37 | 96 % | 24 % | 9 |
| b = 12 | 4.04 | 5.81 | 8.83 | 2.19 | 1.44 | 95 % | 19 % | 9 |

- **S1 ✅** (95–98 %).
- **S2 ✅.** Per extra bit, ℓ grows by about 0.18, T_h by 0.39, T₂ by 0.79 (b = 6 → 12), so T₂ / ℓ rises from 1.38 to
  2.19. The range is too short to tell whether ℓ grows linearly with a small slope or more slowly. Dropping the 4
  timeouts biases ℓ slightly downwards at b = 12.
- Reading: the canonical forms pay a factor that grows with b; T_h stays within 1.5 ℓ here, T₂ within about 2.2 ℓ.

Paclet: `SuperparticularRepresentation[r, Method -> "TwoAdic"]` (commit ce9875a, 8 tests, make test 664/664).

## 9. Towards a bound for T_h: the T₂ potential (pre-registered before `scripts/97_potential_hybrid.py`)

The proof of §6k is a potential argument: Ψ(r) = 2J + 1 − min(v, J) (J = ⌊log₂(m − n)⌋, v = v₂(m), Ψ(1) = 0) drops by
at least 1 at every T₂ step (odd n: phase 1 raises v, phase 2 lowers J with min(v, J) = J; even n: J drops, so
Ψ ≤ 2J′ + 1 ≤ 2J − 1), and Ψ ≤ 2L + 1.
- **P1 🤔** Ψ does **not** drop at every T_h step (n ≤ 300): T_h can raise the denominator and with it the excess, and
  it ignores v. Expected: a positive share of steps with ΔΨ ≥ 0.
- **P2 🤔** The hybrid T_h* = least-height predecessor among those with Ψ(r′) < Ψ(r) (the T₂ step is always one, so
  depth ≤ 2L + 1 is automatic and digits ≤ H³ still hold) has mean depth within 10 % of T_h (b = 8 … 40, same samples
  as §6h).

> ⚠️ **Superseded by §10 (erratum).** The numbers in this block come from a T_h implementation with a CRT sign bug (candidates with denominator cancellation were wrong). Hypotheses and proofs stand; measured values and the creep analysis are corrected in §10.

**Results** (`scripts/97_potential_hybrid.py`, `data/97_output.txt`):
- **P1 ✅.** Along all T_h orbits of reduced m/n ∈ (1, 2), n ≤ 300: 3023 of 113 513 steps (2.7 %) do not lower Ψ; first
  20/11 → 15/11 (Ψ 5 → 5: the numerator move by 5 lands on an odd numerator). So the T₂ potential does not prove the
  T_h bound directly.
- **P2 ✅, better than predicted.** Mean depth of T_h* against T_h: 4.14/4.21, 7.26/7.29, 10.26/10.44, 12.76/13.03,
  14.89/15.46 for b = 8 … 40 (ratio 0.96–0.995); max 8, 12, 17, 21, 24. Restricting to Ψ-decreasing steps costs nothing
  and even helps slightly.
- **✅ T_h* has the bound.** depth ≤ 2⌊log₂(m − n)⌋ + 1 (every step lowers Ψ by at least 1, Ψ ≤ 2L + 1) and digits ≤ H³
  (height descent), observed depth ≈ 0.37 b. It needs the divisors of m and n (factoring), like T_h; it is a
  constrained greedy, less natural than T_h or T₂.
- The bound for plain T_h stays open (🔬, ≤ b + 2 for n ≤ 1000); with T_h* it matters less.

| canonical descent | depth bound | observed depth | digits | cost |
|---|---|---|---|---|
| T₂ | ≤ 2⌊log₂ e⌋ + 1 ✅ | ≈ 0.86 b, ≈ 2.2 ℓ at 12 bits | < m ✅ | v₂ + gcd |
| T_h | open (🔬 ≤ b + 2, n ≤ 1000) | ≈ 0.39 b, ≈ 1.4 ℓ at 12 bits | ≤ H³ ✅ | factoring |
| T_h* | ≤ 2⌊log₂ e⌋ + 1 ✅ | ≈ 0.37 b | ≤ H³ ✅ | factoring |

## 10. Erratum: CRT sign bug in T_h (found 2026-11-25 while porting T_h to the paclet)

**The bug.** The Python candidates for T_h (`scripts/87_height_descent.py`, copied into 89 and 97) were meant to be
a ≡ −1 (mod g₁), a ≡ 0 (mod g₂) for g₁ | m, g₂ | n, but the line `(-pow(g1, -1, g2) % g2) * g1 - 1` gives
a ≡ −2 (mod g₂). Every candidate was still a valid predecessor (any a ≥ a_min is), so all orbits were correct
superparticular representations and every height-descent bound (digits ≤ H³) holds; but the predecessors with
cancellation in the denominator were missing, so "T_h" was a weaker greedy. Found because the Wolfram port
(`Method -> "HeightDescent"`, commit 70cef27) chose 563/283 → 187/94 where Python chose 562/283. Fixed with
`pow(g1, -1, g2) * g1 - 1` plus an assertion; the fixed Python agrees with the paclet on 60 test rationals; all
dependent scripts were rerun (outputs overwritten in `data/87–93, 96, 97`). T₂ (§6k), its theorem, and the T_h* bound
are unaffected.

**Corrected results.**

| b | 8 | 16 | 24 | 32 | 40 |
|---|---|---|---|---|---|
| T_h depth, mean | 3.5 | 5.0 | 6.7 | 7.7 | 8.4 |
| T_h depth, max | 7 | 8 | 10 | 12 | 12 |
| mean depth / b | 0.44 | 0.31 | 0.28 | 0.24 | 0.21 |
| largest digit, bits (max) | 16 | 31 | 46 | 64 | 79 |
| T_B (B = 100), mean / max | 3.9 / 7 | 7.2 / 12 | 10.6 / 16 | 13.8 / 24 | 17.3 / 29 |

- **T1 ✅, T2 ✅** (§6h). Mean depth / b now *falls* (0.44 → 0.21): growth is sublinear in this range. Digits reach
  about 2b bits (≈ H², not ≈ H as first stated), inside the proven H³.
- **Adversarial (88).** Exhaustive n ≤ 300: max depth / bits(m) = 1.0 (13/7, depth 4). Worst one-step height ratio
  0.996 (541/271 → 539/270), but worst **two-step** ratio 0.496 (421/211 → 419/210 → 209/105): over n ≤ 300, two
  steps always at least halve the height. If that holds in general, depth(T_h) ≤ 2 log₂ H + 1 follows at once.
  2 − 1/N with N ≈ 2^e: depth 7, 8, 8, 15 (e = 10 … 40). Integer results unchanged (n = 1 has no g₂ > 1).
- **C1 ❌** (§6h): T_B / T_h = 1.11, 1.45, 1.58, 1.80, 2.06, so the pre-registered "at most 2×" fails at b = 40;
  every sample is still within 3b. Smooth scan (90): B = 100 maxima 7, 12, 16, 24, 29 ≈ 0.7 b, so "the maximum grows
  faster than b" is **retracted**; small B still brings back long tails (B = 1: 1374, B = 2: 134, B = 3: 138).
- **Creep anatomy (§6j) 🔙 retracted.** With the correct candidates, the first step is a pure numerator move in 4 of
  12 231 cases (not 5111); the 81 creeping first steps (height ratio > 0.9) are all mixed moves. 563/283 now runs
  563/283 → 187/94 → 85/47 → 34/19 → 16/9 → 4/3 → 1 (excess 280, 93, 38, 15, 7, 1, 0). The "divisor in an interval"
  worry was about an artefact of the bug.
- **W1 ✅** (§6j): max depth / bits(m) = 0.77, 0.71, 0.79 (k = 12), 0.65 ×3 (k = 16), 0.62, 0.57, 0.57 (k = 20),
  falling with k. **W2 ❌**: the worst orbits keep the denominator fixed in no step.
- **Exhaustive n ≤ 1000 (93):** depth(T_h) ≤ bits(m) for all 304 191 rationals, equality twice (13/7 first).
  🔬 conjecture: depth(T_h) ≤ b.
- **§8 against ℓ:** T_h / ℓ = 1.03, 1.05, 1.06, 1.06, 1.07 (all n ≤ 64, b = 6, 8, 10, 12) and T_h = ℓ in 92, 86, 82, 79,
  76 % of cases; T_h ≤ T₂ in 98–100 %. S1 ✅, S2 ✅ (the T₂ numbers are unchanged). T_h is close to optimal here.
- **§9:** P1 ✅ (Ψ fails to drop on 1348 of 94 995 T_h steps, 1.4 %, first 13/7 → 11/6, Ψ 5 → 5); P2 ✅, but T_h* and
  T_h now have the same depth to within 1 % (ratio 0.991–0.999): the earlier "T_h* is 1–4 % shorter" was an artefact.
  T_h*'s only advantage is the proved bound.

**Corrected summary of the canonical descents.**

| descent | depth bound | observed depth | vs ℓ at 12 bits | digits | cost |
|---|---|---|---|---|---|
| T₂ | ≤ 2⌊log₂ e⌋ + 1 ✅ | ≈ 0.86 b | ≈ 2.2 ℓ | < m ✅ | v₂ + gcd |
| T_h | open; 🔬 ≤ bits(m) for n ≤ 1000, two steps halve H for n ≤ 300 | 0.44 b → 0.21 b (b = 8 → 40) | ≈ 1.07 ℓ | ≤ H³ ✅, ≈ H² observed | factoring |
| T_h* | ≤ 2⌊log₂ e⌋ + 1 ✅ | = T_h within 1 % | — | ≤ H³ ✅ | factoring |

**Next.** The two-step halving (H(T_h²(r)) ≤ H(r)/2 for n ≤ 300) is the natural lemma for a T_h bound; it should be
pre-registered on a larger range before any proof attempt.

## 11. A bound for T_h itself: parity (proof first; check pre-registered before `scripts/98_parity_lemmas.py`)

**✅ Lemma A (even state halves).** Let r = m/n > 1 be reduced. If m is even, the predecessor m/(n+1) (a = n) has
height ≤ m/2; if n is even, the predecessor (m − 1)/n (a = m − 1) has height ≤ (m − 1)/2. Hence H(T_h(r)) ≤ H(r)/2.
*Proof.* Both are predecessors: r/(m/(n+1)) = (n+1)/n and r/((m−1)/n) = m/(m − 1) are superparticular, and both
values are ≥ 1 since m ≥ n + 1. Even m: n is odd, so g = gcd(m, n+1) ≥ 2 and the reduced height is
max(m, n+1)/g ≤ m/2 (or the value is 1 if m = n + 1). Even n: m is odd, so g = gcd(m − 1, n) ≥ 2 and the height is
(m − 1)/g. T_h picks the least height among all predecessors (its candidate set is complete for the least height,
§6h), so it does at least as well. ∎

**✅ Lemma B (odd state turns even).** If m and n are both odd, every predecessor r a/(a+1) ≠ 1 has an even numerator
or an even denominator in lowest terms.
*Proof.* gcd(ma, n(a+1)) = gcd(m, a+1) · gcd(a, n) because gcd(m, n) = gcd(a, a+1) = 1; both factors divide odd
numbers, so the reduction is by an odd number, and the factor 2 of whichever of a, a+1 is even survives. ∎

**✅ Theorem.** depth(T_h(r)) ≤ 2 log₂ H(r) for every r = m/n > 1, H = max(m, n).
*Proof.* Φ(r) = 2 log₂ H + [m, n both odd] for r ≠ 1. From an even state the height at least halves (A): Φ drops by
at least 2 − 1 = 1. From an odd state the height drops and the new state is even (B): Φ drops by at least 1. Every
state ≠ 1 has Φ ≥ 2, so after k steps with r_k ≠ 1, k ≤ Φ(r) − 2, and one more step reaches 1:
depth ≤ Φ(r) − 1 ≤ 2 log₂ H. ∎

So plain T_h has a proved polynomial bound after all: depth ≤ 2 log₂ H, digits ≤ H³. (T_h*'s bound
2⌊log₂(m − n)⌋ + 1 is in terms of the excess and is better for r close to 1; the two bounds are independent.) The
argument is the integer one (odd → even → halve) carried to fractions by Lemma B. It only uses that T_h's choice is
at least as low as the two parity candidates, so it holds for any descent that is at least as good as them in height.
Novelty not checked.

**Pre-registered check (before `scripts/98_parity_lemmas.py`):**
- **Q1 (implementation check of A and B)** For all reduced m/n ∈ (1, 2) with n ≤ 500, 2000 random r at b = 64
  (Python) and 200 at b = 128 (paclet, because of factoring time; range reduced before the run), b-bit n,
  m ∈ (n, 4n) so r > 2 occurs too, at every step of every orbit: even state ⟹ H(T_h(r)) ≤ H/2; odd state ⟹ T_h(r) has an even
  numerator or denominator; depth ≤ 2 log₂ H. Expect no violation.

**Results** (`scripts/98_parity_lemmas.py`, `scripts/98_parity_lemmas_b128.wl`, `data/98_output.txt`):
- **Q1 ✅ where run.** Exhaustive n ≤ 500 (76 115 rationals): no violation of A, B or the depth bound; max depth /
  log₂ H = 1.08. b = 64, 2000 random r with m < 4n: no violation; max depth / log₂ H = 0.26.
- **b = 128 not completed:** the paclet run hit the 8 GiB memory cap ("No more memory available") before printing; no
  result, to be rerun with fewer samples or more memory.

## 12. Without factoring (Jan: "nenašel by se algoritmus, který by fungoval bez ní? … semiprimes by mohly posloužit jako minimální příklad")

- **T₂ never factors**, for primes and composites alike; that is why prime rows of T2Digits look binary (§ chat
  2026-11-25: digits are ⌊N/2^{b_i}⌋ − 1 over the set bits, then ⌊log₂ N⌋ ones).
- **✅ Exact T_h is as hard as finding the least prime factor.** For an odd composite integer N every predecessor
  N a/(a+1) has height N a/g with g = gcd(N, a + 1), minimised by the least prime p | N (g = p, a = p − 1), so
  T_h(N) = N(p − 1)/p (checked for N ≤ 3000, §6h) and p = N/(N − T_h(N)). For a semiprime N = pq, T_h(N) = (p − 1)q
  hands over the factor. Any procedure that computes T_h factors such N.
- **✅ The parity bound needs no factoring.** §11 uses only that the chosen predecessor is at least as low as the two
  parity candidates (m − 1)/n and m/(n + 1), each one gcd. So every descent T_par = least height over a cheap
  candidate set containing them is canonical (a tree), has digits ≤ H³ and depth ≤ 2 log₂ H, with no factoring.

**Cheap candidate set** (gcd and extended Euclid only): the parity pair (a = m − 1, a = n), the T₂ step, the
Stern–Brocot left parent, the numerator and denominator lowbit moves m → m − 2^{v₂(m)} (if ≤ e) and
n → n + 2^{v₂(n)}, and the Cantor greedy a_min.

**Pre-registered (before `scripts/99_cheap_descent.py`):**
- **F1 (implementation check)** depth(T_par) ≤ 2 log₂ H on the samples below; products reproduce r.
- **F2 🤔** Mean depth of T_par is at most 1.5× that of T_h for b = 8 … 40 (same samples as §6h), and above T_h (it
  sees fewer divisors).
- **F3 🤔** At b = 12, mean T_par / ℓ is between T_h / ℓ (1.07) and T₂ / ℓ (2.19), reusing the §8 ℓ values.

**Results** (`scripts/99_cheap_descent.py`, `data/99_output.txt`):

| b | 8 | 16 | 24 | 32 | 40 |
|---|---|---|---|---|---|
| T_h mean / max | 3.52 / 7 | 5.00 / 8 | 6.69 / 10 | 7.67 / 12 | 8.40 / 12 |
| T_par mean / max | 3.95 / 8 | 6.98 / 12 | 10.18 / 16 | 13.40 / 21 | 16.33 / 25 |
| T_par / T_h | 1.12 | 1.40 | 1.52 | 1.75 | 1.94 |
| T_par / b | 0.49 | 0.44 | 0.42 | 0.42 | 0.41 |

- **F1 ✅** (bound, products, digits asserted on every orbit).
- **F2 ❌.** The factor over T_h exceeds 1.5 from b = 24 on and keeps growing: T_par is linear (≈ 0.41 b), T_h sublinear.
- **F3 ✅.** T_par / ℓ = 1.10, 1.11, 1.17, 1.29, 1.31 (all n ≤ 64, b = 6 … 12), between T_h / ℓ and T₂ / ℓ; T_par = ℓ in
  78 → 31 % of cases.
- **Reading.** Without factoring the proved bound survives and the length halves against T₂ (0.41 b against 0.86 b), but
  the extra shortening of T_h comes from the divisors of m and n, in line with the semiprime reduction above. Whether
  some other cheap candidate closes the gap is open; by the reduction it cannot reproduce T_h exactly.

## 13. Paclet methods: speed and length (Jan: "cesta B")

`Method -> "ParityDescent"` = T_par of §12 (commit cd9b4e9, 8 tests matched against `scripts/99_cheap_descent.py`,
make test 680/680). Benchmark `scripts/100_method_benchmark.wl`, `data/100_output.txt`: 20 random m/n ∈ (1, 2) with
b-bit n per row, time per rational, 60 s limit per method and row.

| b | Signed | TwoAdic | ParityDescent | HeightDescent (unconstrained) |
|---|---|---|---|---|
| 16 | 0.26 ms, 10.6 | 0.11 ms, 12.8 | 0.48 ms, 6.7 | 11.4 ms, 5.0 |
| 32 | 0.39 ms, 21.1 | 0.19 ms, 27.8 | 0.93 ms, 13.6 | 37.7 ms, 7.9 |
| 64 | 1.6 ms, 32.1 | 0.37 ms, 58.8 | 1.6 ms, 23.7 | 365 ms, 11.0 |
| 128 | 52 ms, 60.4 | 0.97 ms, 122.6 | 3.7 ms, 52.5 | timeout |
| 256 | timeout | 2.7 ms, 247.8 | 8.5 ms, 99.0 | timeout |
| 512 | timeout | 6.3 ms, 502.1 | 17.2 ms, 200.6 | timeout |
| 1024 | timeout | 15.7 ms, 1011.5 | 39.3 ms, 410.7 | timeout |

(entries: time per rational, mean length; "Signed" counts signed digits)

- TwoAdic is the fastest everywhere (2.5–4× faster than ParityDescent), with length ≈ b.
- ParityDescent has length ≈ 0.40 b, 2.4–2.5× shorter than TwoAdic, at milliseconds up to 1024 bits.
- Signed and HeightDescent stop being usable at 256 and 128 bits respectively (factoring).
- Note for a default: r < 1 needs no factoring either, since 1/(1 + 1/a) = 1 + 1/(−(a + 1)); the list of 1/r mapped by
  a ↦ −(a + 1) represents r with negative digits.
- **Decision (Jan, 2026-11-25):** `Method -> "TwoAdic"` is the default of `SuperparticularRepresentation`, for every
  r > 0 (r < 1 by the map above; all digits negative). "Signed" stays available; tests and `scripts/22_*.wl` that relied
  on the old default now name `Method -> "Signed"`.

## 14. Towards real numbers: which representation nests? (Jan: "zobecnit na libovolná reálná čísla (z konvergentů …), který zápis bude vhodnější?")

A real x > 1 gets an infinite product from a sequence of rational approximations only if their lists are nested
(each list contains the previous one as a multiset). Checked for x = π (`scripts/101_reals_nesting.wl`,
`data/101_output.txt`):

| approximations | TwoAdic | ParityDescent | Stern–Brocot left-ancestor chain |
|---|---|---|---|
| binary truncations ⌊x 2^k⌋/2^k, k ≤ 30 | nested ✅ | not nested | — |
| lower convergents (CF) | not nested | not nested | nested ✅ |

- **✅ TwoAdic on binary truncations.** For a reduced dyadic m/2^k (m odd, k ≥ 1) the T₂ step is d = 1 and lands on
  (m − 1)/2^k, which is the previous truncation with a 1-bit; so the lists nest, and
  x = TwoAdic(⌊x⌋) · ∏_{j ≥ 1, bit j of x = 1} (1 + 1/(2⌊x 2^{j−1}⌋)),
  one factor per 1-bit, digits growing like x 2^j (π: 24, 200, 6432, 12866, …; error 1.2·10⁻¹⁰ after 30 bits). It is the
  telescoping product of the binary truncations; with the integer closed form (digits ⌊N/2^b⌋ − 1) it is one binary
  picture from integers through dyadics to reals. Dyadic x has the usual second, non-terminating expansion.
  Novelty not checked.
- **Convergents** nest only in the Stern–Brocot chain (Farey neighbours, §6f), with length unary in the partial
  quotients (π: 2, 17, 309, 310, 312, 315 factors; the 292 shows).
- ParityDescent and HeightDescent are greedy on height and nest along neither sequence: unsuitable for reals.

## 15. Literature check, round 2 (targeted at T₂; Jan: "je nyní čas na další literature check?")

Nine more searches and three documents read (`papers/ukmog-2016-solutions.txt`, `papers/gong-1992-egyptian-fractions.txt`;
abstract of arXiv:1408.4162). Questions: (a) the binary-truncation product for reals (§14); (b) O(log) superparticular
products of rationals, the descent T₂ or its bound; (c) the parity bound of §11.

- **Closest known relative: the Egyptian-fraction "Binary Algorithm"** (K. Gong, *Egyptian Fractions*, UC Berkeley
  Math 196 survey, 1992, given there without attribution as the simplest practical-number method before
  Bleicher–Erdős): for p/q < 1 take 2^{k−1} < q ≤ 2^k, write p 2^k = sq + r and expand s/2^k and r/(q 2^k) via binary
  digits; at most 2 log₂ q terms, largest denominator < q². T₂ is the multiplicative counterpart (≤ 2 log₂(m − n) + 1
  factors, digits < m), not a transport of it (⊕ does not distribute over scaling, §3). Same shape of bound, different
  object.
- **UKMOG 2016 problem 5** (the source of A277608): the official solution for the (n+1)/n part is only the telescope
  ("Alia can obtain any positive integer except 1"); no counts, no binary method.
- **Oppenheim expansions** (Oppenheim 1972; Galambos, Quart. J. Math. 1970, and *Representations of Real Numbers by
  Infinite Series*, LNM 502, 1976) unify Engel, Sylvester, Lüroth series and Cantor products; not read in full. The
  binary-truncation product of §14 is an elementary telescoping rewrite of the binary expansion (factor
  1 + d_{j}/(2⌊x 2^{j−1}⌋), d_j the j-th bit), equivalent to it; no source found, and little to claim beyond the
  rewrite.
- arXiv:1408.4162 ("optimal factorizations of rational numbers") is about the t-metric Mahler measure, unrelated.
- Thue–Morse products (Woods–Robbins, Allouche et al.) put binary digits of the index into exponents, unrelated.

**Not found (two rounds, ≈ 21 searches):** O(log) superparticular products of non-integer rationals, T₂ and its bound,
canonical descent maps, the parity bound for height descent, the factoring reduction T_h(pq) = (p − 1)q. Most likely
places left unread: addition-chain literature for rational targets, Galambos LNM 502, the Knopfmacher papers.

