# LCM Power Divisibility: (n−1)^k | lcm(1..n), Trimmed-LCM Extremals, and the Erdős #458 Neighborhood

**Date:** July 14, 2026
**Participants:** Jan Popelka, Claude (Sonnet 5)

> ## ⚠️ Corrections (2026-11-15)
>
> Re-read on 2026-11-15; details, proofs and scripts in
> [`2026-11-15-lcm-power-divisibility-revisit`](../2026-11-15-lcm-power-divisibility-revisit/README.md).
> The original text is kept below; wrong statements are struck through and marked **[C1]–[C5]**.
>
> - **[C1] The shift is cosmetic.** m^k | lcm(1..m+1) ⟺ m^k | lcm(1..m) because gcd(m, m+1) = 1. Jan's
>   original observation was the unshifted `Divisible[LCM @@ Range@n, n^2]`; this session studied exactly
>   that condition (with m = n − 1) and then, in §4, dismissed it as an uninteresting variant. The claim
>   "the shift by 1 is what creates the interesting problem" is 🔙 RETRACTED. Only the *prime-power filter*
>   distinguishes the two phrasings, and §4 already identified the filter as an artifact.
> - **[C2] b(k) is in the OEIS.** 🔙 RETRACTED: "not in OEIS → submission candidate". b(2..6) is **A110612**
>   (Shepherd 2005, five terms); the k = 2 list is **A051283**; K(m) is **A346418**; the list minus one is
>   **A080170** (binomial gcd criterion, proved by Guo et al., arXiv:2606.22997). The July search used only
>   prefixes starting with the degenerate term 2.
> - **[C3] The asymptotics is known.** ln b(k) ~ k ln k is equivalent to max_{n≤x} K(n) ~ log x/log log x:
>   Erdős, Monthly Problem 10192 (1992), solution by R. Stong (1997). It also follows from the sandwich
>   M₀^k < b(k) ≤ 2M₀^k of the revisit session.
> - **[C4] Conjecture C is ❌ FALSIFIED.** The closed form with the least admissible prime fails first at
>   k = 23 (b(23) = lcm(1..109)/116 < lcm(1..107)); part (i) fails first at k = 33 (b(33) = lcm(1..169),
>   which contains 13² and does not divide lcm(1..167)). Exact replacement: b(k) is the least divisor
>   exceeding M^k of lcm(1..M), minimised over prime powers M in a short window above the least admissible
>   one. All twelve values of the table in §5 are correct (independently recomputed); Lemma 3 is correct.
> - **[C5]** The gap-sensitivity called "speculative, unquantified" in §6 is that window; it is exact.
>
> Unaffected: Lemma 1, the primorial analysis of §3 (including the k = 2 Bertrand argument and the dip
> criterion), the falsification of "primorial+1 is extremal" in §4, the table of b(k) for k ≤ 12, Lemma 3,
> and the account of Erdős #458.

## Status summary

- Reformulation lemma ✅ PROVEN (one line; cross-checked against direct `LCM @@ Range` for k = 2, 3 on all prime powers ≤ 5000 — exact match)
- Q1 (*do all primorials satisfy the condition?*) ✅ RESOLVED: for each fixed k, all but finitely many do; no fixed k works for all
- Q2 (*is there a restriction making the hit list primorial-only?*) ✅ RESOLVED NEGATIVELY: primorial+1 is not extremal for this condition
- Extremal sequence b(k) 🔬 computed exactly for k ≤ 12 by exhaustive enumeration; **7 of the values (k = 6..12) were pre-registered predictions from the structure conjecture, all confirmed**, including two that break the naive "divide by 2^t" sub-pattern exactly where predicted
- Trim closed form ✅ PROVEN (Lemma 3); minimizer-class statement ~~🤔 CONJECTURE, 🔬 verified k ≤ 12 (Conjecture C)~~ ❌ FALSIFIED at k = 23 and k = 33 **[C4]**
- Asymptotics `ln b(k) ~ k ln k` ~~🤔 PROOF SKETCH~~ known: Erdős 1992 / Stong 1997 **[C3]** (elementary, Chebyshev-only; no Legendre-strength input)
- Erdős #458: **related, not equivalent** — shared canonical object (OEIS A056604) and shared mechanism (growth of lcm(1..n) across prime gaps); #458 itself remains open, already verified numerically to 10^12 (direct) resp. 10^20 (via prime-gap records) by others in 2026
- ~~b(k) **not in OEIS** as of 2026-07-14 → submission candidate~~ 🔙 RETRACTED: b(k) is A110612 **[C2]**

---

## 1. Motivating question

Jan's starting observation: among prime powers n, the condition

```wolfram
Mod[LCM @@ Range[n] + 1, (n - 1)^k] == 1    (* i.e. (n-1)^k | lcm(1..n) *)
```

is satisfied by n = p# + 1 (primorial plus one) for k = 2 across the tested range, apparently even k = 3 — but also by many other n. Two questions:

- **Q1.** Do all primorials satisfy this (for a given k)?
- **Q2.** Is there a stronger/other restriction that yields a primorial-only list?

(The prime-power filter on n came from the adjacent A051453 context — Jan's hunt for primes 1 + lcm(1..n) — and turns out to be an artifact; see §4.)

## 2. Reformulation

**Lemma 1** (✅ PROVEN). For prime q, `v_q(lcm(1..n)) = ⌊log_q n⌋`. Hence for n ≥ 3, k ≥ 1, writing n − 1 = ∏ q^{e_q}:

> (n−1)^k | lcm(1..n) ⟺ **q^{k·e_q} ≤ n for every prime q | n−1.**

*Proof.* k·e_q ≤ ⌊log_q n⌋ ⟺ q^{k·e_q} ≤ n. ∎

**Corollary** (k = 1 vacuous). q^{e_q} ≤ n − 1 < n always, so k = 1 holds for every n. The condition only bites from k = 2.

The condition is thus a *shifted smoothness* statement: every prime power in n − 1 must stay below the k-th root of n. Cross-checked exactly against direct `LCM @@ Range` computation (k = 2, 3, all prime powers n ≤ 5000): identical hit lists (229 resp. 11 hits for n ≥ 3).

## 3. Q1: primorials — co-finitely yes, never all

For n = p# + 1 all exponents in n − 1 = p# are 1 and the largest prime p is binding, so the condition holds iff

> k ≤ k_max(p) = ⌊log_p(p# + 1)⌋ ≈ θ(p)/ln p ~ p/ln p (Chebyshev/PNT).

Computed values:

| p | 2 | 3 | 5 | 7 | 11 | 13 | 17 | 19 | 23 | 29 | 31 | 37 | ... | 97 |
|---|---|---|---|---|----|----|----|----|----|----|----|----|-----|----|
| k_max | 1 | 1 | 2 | 2 | 3 | 4 | 4 | 5 | 6 | 6 | 7 | 8 | ... | 18 |

So for each **fixed** k, all but finitely many primorials satisfy the condition (effective via Chebyshev bounds on θ), but no fixed k ≥ 2 works for all of them (k = 2 fails at p = 2, 3; k = 3 additionally at p = 5, 7 — correcting the session-opening guess that k = 3 "probably holds" for the small cases). **Answer to Q1: no for "all", yes co-finitely.**

### Addendum (same day, Jan's follow-up): can it break *after* the beginning?

For fixed k the failing primorials are {p : k_max(p) < k}; a failure **beyond the initial segment** (for some k) exists iff k_max(p) ever *dips* at consecutive primes (take k = k_max(p) just before the dip). Findings:

- **k = 2: provably never breaks again** (✅ unconditional). For p ≥ 5 the binding constraint is p² ≤ p# + 1, and Bertrand gives a prime q ∈ (p/2, p), so ∏_{q′ < p} q′ ≥ 2q > p and p# > p². Complete failure set = {2, 3} (witnesses: 4 ∤ lcm(1..3) = 6; 36 ∤ lcm(1..7) = 420, since v₃(420) = 1). No Legendre/gap input needed.
- **Exact dip criterion.** Since ⌊log_p(p#+1)⌋ = ⌊θ(p)/ln p⌋ exactly (p# is never a power of p, nor is p#+1: p | p# ⟹ p ∤ p#+1), the continuous ratio moves by 1 − θ(p)·ln(p′/p)/(ln p · ln p′) per prime step; it decreases iff **θ(p)·ln(p′/p) > ln p·ln p′**, i.e. gap ≳ ln²p — the Cramér–Granville scale. Even then the floor only dips if θ(p)/ln p sits just above an integer (alignment condition).
- **Computation** (script 03): zero dips for all p ≤ 10^6; max dip-criterion ratio 0.680 (at p = 370261); floors certified at 80-digit precision (min integer-distance of θ/ln p for 2 < p ≤ 10^6 is 1.65·10⁻⁵, at p = 547741).
- **Beyond:** no known prime gap anywhere satisfies the criterion — e.g. all gaps below 10^20 are ≤ 1854 < 2121 ≈ ln²(10^20) (per the #458 verification, §6). Granville's refinement of Cramér predicts limsup g/ln²p ≥ 2e^{−γ} ≈ 1.12 > 1, so dips — hence genuinely *late* primorial counterexamples for the then-current k — plausibly exist far out, needing an exceptional gap **and** near-integer alignment simultaneously. 🤔 Another precise locus where only the fine structure touches gap conjectures; k = 2 is immune outright.

## 4. Q2: no — primorial+1 is not extremal

Natural sharpening attempt: maybe primorial+1 numbers are the *record-setters* of

> K(m) := max { k : m^k | lcm(1..m+1) } = min over q^e ∥ m of ⌊⌊log_q(m+1)⌋ / e⌋.

**Falsified.** Record scans up to 2·10^6:

- restricted to n = m+1 prime power (the original filter): records n = 3, 31, 421, 32761 = 181² with m = 2, 30, 420, 32760 = 2³·3²·5·7·13 — note 32760 *skips* 11;
- unrestricted: records m = 2, 30, 420, 27720, 1531530 (K = 1..5); 27721 = 19·1459 and 1531531 = 43·35617 are not prime powers, which is why the restricted scan jumped to the nearby square 181².

Already at K = 3 the record 420 = 2²·3·5·7 beats every primorial: balanced higher exponents on small primes pack more "smoothness per unit size" than squarefree ∏q. 17# + 1 = 510511 only has K = 4 while 32761 (≈ 15.6× smaller) already achieves it. **Answer to Q2: no natural restriction isolates primorials, because they are not the extremal objects — trimmed LCM values are (§6).**

### Side question: the variant n^k | lcm(1..n)

- k = 1: trivial for every n (n ∈ {1..n}).
- k ≥ 2 with n a prime power p^a: **impossible** (needs p^{ka} ≤ p^a). Verified: zero hits ≤ 5000.
- k ≥ 2, unrestricted squarefree n: equivalent to `P(n)^k ≤ n` (largest prime factor below the k-th root) — the classical smoothness condition, verified exactly on all squarefree n ≤ 5000. For non-squarefree n a high multiplicity of a small prime can bind instead (n = 4: needs 2⁴ ≤ 4).

~~So the unshifted variant is classical (Dickman territory); the *shift* by 1 in the original condition is what creates the interesting problem. Closed as a rediscovery channel.~~ 🔙 RETRACTED **[C1]**: the unshifted variant with unrestricted n is the *same* condition as the one studied in this document (take m = n; gcd(m, m+1) = 1). What is true: under the prime-power filter the unshifted form is empty, and S_k differs from the n^{1/k}-smooth numbers only by a set of size O(x^{1−1/(2k)}), so its density is Dickman's ρ(k) — but its least element b(k) is the subject of §5.

## 5. Extremal sequence b(k)

**Definition.** b(k) := least m ≥ 2 such that m^k | lcm(1..m+1). (m = 1 excluded as degenerate. b is nondecreasing by definition; strictly increasing in the observed range. In the original variable: the least n with (n−1)^k | lcm(1..n) is b(k)+1.)

**Method.** Exhaustive constructive enumeration: generate *all* m ≤ X whose prime powers q^e satisfy q^{ke} ≤ X (a superset of {m ≤ X : K(m) ≥ k}), then filter by the exact condition q^{ke} ≤ m+1. Any minimum found below X is the true global minimum. Candidate counts stay in the hundreds even at X = 2·10^20.

**Results** (k ≤ 5 found by direct scan; **k = 6..12 pre-registered predictions from Conjecture C below, then confirmed by enumeration** — hypothesis-first protocol):

| k | b(k) | = lcm(1..P)/trim | P | trim |
|---|------|------------------|---|------|
| 1 | 2 | lcm(1..2) | 2 | 1 |
| 2 | 30 | lcm(1..5)/2 | 5 | 2 |
| 3 | 420 | lcm(1..7) | 7 | 1 |
| 4 | 27720 | lcm(1..11) | 11 | 1 |
| 5 | 1531530 | lcm(1..17)/8 | 17 | 8 |
| 6 | 58198140 | lcm(1..19)/4 | 19 | 4 |
| 7 | 5354228880 | lcm(1..23) | 23 | 1 |
| 8 | 582272390700 | lcm(1..29)/4 | 29 | 4 |
| 9 | 36100888223400 | lcm(1..31)/2 | 31 | 2 |
| 10 | 5342931457063200 | lcm(1..37) | 37 | 1 |
| 11 | 941958815880242160 | lcm(1..43)/10 | 43 | 10 |
| 12 | 147573547821237938400 | lcm(1..47)/3 | 47 | 3 |

The top-prime sequence P(k) = 2, 5, 7, 11, 17, 19, 23, 29, 31, 37, 43, 47 skips 3, 13, 41. The k = 11 and 12 rows were predicted *before* enumeration specifically because they falsify the superficial "trim is always a power of 2" reading (trims 10 = 2·5 and 3): the conjecture predicted where the sub-pattern breaks, and it broke there.

**Lemma 3** (✅ PROVEN). Let P be prime with lcm(1..P) ≥ P^k − 1 and set j := ⌊lcm(1..P)/(P^k − 1)⌋. If j ≤ P − 1, then

> f(P, k) := min { d : d | lcm(1..P), P | d, d ≥ P^k − 1 } = **lcm(1..P) / j**,

and every such d satisfies d^k | lcm(1..d+1).

*Proof.* (a) Divisibility: if q^e ∥ d and d | lcm(1..P) then q^e ≤ P, so q^{ke} ≤ P^k ≤ d + 1; hence K(d) ≥ k by Lemma 1. (b) Minimality: d = lcm(1..P)/j′ ranges over divisors as j′ does; d ≥ P^k − 1 ⟺ j′ ≤ lcm(1..P)/(P^k − 1); since *every* integer ≤ P divides lcm(1..P), the maximal admissible j′ is exactly j; and j ≤ P − 1 ensures P ∤ j, so P | d. ∎

The trim column above equals ⌊lcm(1..P)/(P^k − 1)⌋ in all twelve rows (verified in script 02).

**Conjecture C** (~~🤔; 🔬 verified k = 2..12, seven values pre-registered~~ ❌ FALSIFIED 2026-11-15 **[C4]**: true for k ≤ 22, false at k = 23, 25, 33, …; 61 failures among k ≤ 2000). The global minimizer divides lcm(1..P) where P is its own largest prime factor; hence

> b(k) = min over primes P (with lcm(1..P) ≥ P^k − 1) of lcm(1..P) / ⌊lcm(1..P)/(P^k − 1)⌋.

In all data the minimizing P is also the *least* admissible prime, i.e. the least P with lcm(1..P) ≥ P^k − 1 (equivalently ψ(P) ≥ ln(P^k − 1)). What is genuinely open is (i) that the minimizer never contains a prime power q^e > P (Lemma 3 covers only the divisor class), and (ii) that least-P always wins — see the gap-sensitivity remark in §6.

**Asymptotics** (🤔 PROOF SKETCH, elementary). `ln b(k) = (1 + o(1)) · k·ln k`; with PNT, ln b(k) = k(ln k + ln ln k + O(1)).

- *Lower bound:* K(m) ≥ k forces every q^e ∥ m below (m+1)^{1/k}, so m | lcm(1..⌊(m+1)^{1/k}⌋) and ln m ≤ ψ((m+1)^{1/k}) ≤ c(m+1)^{1/k} (Chebyshev). Solving for m = b(k): ln b(k) ≥ (1−o(1)) k ln k.
- *Upper bound:* take P = least prime with ψ(P) ≥ k ln P (so P = O(k ln k) by Chebyshev). By minimality at the previous prime, ψ(P) ≤ k ln P + ln P + O(√P ln² P) (the ψ−θ correction), so the witness of Lemma 3 satisfies ln f(P,k) ≤ k ln P + o(k ln k). ∎ (sketch)

No Legendre-strength input anywhere; the sketch needs only ψ ≍ x and ψ − θ = O(√x ln²x). Not yet written up rigorously.

**OEIS status** (🔙 RETRACTED **[C2]** — the sequence without its first term is A110612; the searches below all began with the degenerate term or a shifted one) (checked 2026-07-14): searches for `2,30,420,27720,1531530`, the 4-term prefix, the shifted version `3,31,421,27721,1531531`, and the restricted-records `3,31,421,32761` all return **no results**. The only adjacent hit: `420,27720` lies in **A056604** = lcm(1..prime(n)) — which is exactly the structural statement of Conjecture C (our extremals are A056604 values with a small trim divided out), and is the sequence attached to Erdős #458.

## 6. Erdős problem #458

> **#458 (Erdős–Graham 1980, p. 91; OPEN, falsifiable).** With [1..n] := lcm(1..n) and p_k the k-th prime: is [1, ..., p_{k+1} − 1] < p_k·[1, ..., p_k] for all k ≥ 1?

Equivalently (comment by D. Weisenberg on the problem page): is the product of the distinct prime bases q whose powers q^a (a ≥ 2) fall strictly inside the gap (p_k, p_{k+1}) always < p_k? Erdős–Graham call it "almost certainly true" but note the proof is blocked by (a) ruling out two primes q with q² in one gap — which needs gaps < √p, essentially **Legendre's conjecture** — and (b) trouble from small primes.

**Verification status** (from the problem-page forum, dumps saved locally):

- direct computational check to p ≤ 10^12, no counterexample; worst case remains the gap (7, 11) containing 8 and 9, product 6 < 7 (Zeraoulia Rafik, Apr 2026);
- extended to 10^20 by combining the product criterion with prime-gap records (max gap ≤ 1854 below 10^20, while a two-square counterexample forces a gap > 2√p, i.e. p ≤ 859329, exhausted directly; all prime powers q^a, a ≥ 3, below 1.05·10^20 checked pairwise) — caveat: above 4·10^18 the gap bound rests on the distributed community search, not refereed work (bhowerton, Jun 2026).

**Relation to this session** (calibrated):

1. **Shared object.** Our conjectured extremals are precisely A056604 values with the trim of Lemma 3 divided out (verified k ≤ 12); A056604 is the OEIS sequence referenced by #458.
2. **Shared mechanism.** Both problems measure the growth of lcm(1..n) against primes near n. #458: does lcm grow by more than a factor p_k across a single prime gap? b(k): how far above P^k does the nearest admissible divisor of lcm(1..P) sit — controlled by ψ(P) − k ln P plus divisor granularity.
3. **Not an equivalence.** The b(k) asymptotics are unconditional and elementary, while #458 stays open regardless of anything computed here; no logical implication in either direction was identified. Where gap-sensitivity *does* enter b(k): switching the top prime from P to the next prime P′ costs a factor (P′/P)^k = exp((1+o(1))·k·g/P) with g the gap; at P ≍ k ln k and normal gaps g ≍ ln P this is e^{Θ(1)} — the *same order* as the trim granularity of Lemma 3. So exceptional gaps near k ln k would visibly distort which P wins and could break the "least admissible P" sub-pattern. (Speculative, unquantified; this is the precise locus where prime-gap information enters, and only the *fine structure for all k* — not the asymptotics — lives in Legendre-adjacent territory.) **[C5] Now exact:** the competitors are the prime powers in [M₀, 2^{1/k}M₀); a competitor wins for 43 of the k ≤ 2000, first at k = 23.

**References.**
- P. Erdős, R. L. Graham, *Old and New Problems and Results in Combinatorial Number Theory*, Monogr. Enseign. Math. 28, Genève 1980, p. 91 (via [ErGr80] on the problem page).
- T. F. Bloom, *Erdős Problem #458*, https://www.erdosproblems.com/458, accessed 2026-07-14. Local dumps: `papers/erdosproblem-458.txt`, `papers/erdosproblem-458-forum.txt`.
- OEIS A056604 (lcm(1..prime(n))), A003418 (lcm(1..n)), A002110 (primorials), A051453 (Jan's adjacent hunt), A005250 (prime-gap records, cited in the forum verification).

## 7. Open directions

Gate-checked per protocol (dimension relevance / simplicity / literature sanity / red flags / channel match).

### Active

**[2026-11-15] All three items below are superseded** — 1: the sequence exists (A110612) **[C2]**; 2: known (Erdős/Stong) **[C3]**; 3: the conjecture is false **[C4]**. Current open directions are in the revisit session.

1. ~~**OEIS submission of b(k)**~~ — "a(k) = least m ≥ 2 such that m^k divides lcm(1, ..., m+1)", terms for k = 1..12 computed exactly above; not in OEIS (searched 2026-07-14). Comments: trimmed-lcm structure (Lemma 3 + Conjecture C), cross-refs A003418 / A056604 / A002110, note the Erdős #458 adjacency. Companion candidates: P(k) and b(k)+1. Jan's call on whether/when; he has an OEIS account and submission history.
2. ~~**Write up the asymptotics**~~ `ln b(k) ~ k ln k` rigorously — elementary, self-contained, effective constants via Rosser–Schoenfeld; the sketch in §5 has all the ingredients. Modest but clean; would upgrade 🤔 → ✅.
3. ~~**Attack Conjecture C part (i)**~~ (minimizer has no prime power above its top prime): plausible via an exchange argument (replace q^e > P by nearby primes, show the product strictly drops while constraints stay satisfied). Before investing: run a counter-search over enumerated candidates at k = 13..15 for near-minimal m *outside* the divisor class — if one ever gets within the trim granularity of the minimum, the exchange argument is doomed. Speculative until that check.

### Considered and rejected

- **Attacking #458 / Legendre-type gap bounds** — out of scope by construction; 46-year-old open problem, obstruction explicitly identified by Erdős–Graham.
- **Numerical verification of #458** — already done to 10^20 (June 2026 forum comment); redoing it adds nothing.
- **The prime-power-restricted record sequence (3, 31, 421, 32761, ...)** — the restriction is an artifact of the A051453-adjacent starting filter, not a natural feature of the problem (it e.g. forces the K = 4 record onto the nearby square 181²); the unrestricted b(k) is the right object. Could be an OEIS footnote at most.
- **Bridge to the A051453 primality hunt** (1 + lcm primes) — channel mismatch: divisibility of lcm+1 by a small (n−1)^k vs primality of a huge integer; no shared mechanism identified. Data point: b(k)+1 is prime for k = 1, 2, 3 (3, 31, 421) and composite for k = 4, 5 (27721 = 19·1459, 1531531 = 43·35617); no structural reason to expect more.
- ~~**Deeper study of the unshifted variant n^k | lcm(1..n)** — reduces to classical P(n) ≤ n^{1/k} smoothness (Dickman); rediscovery risk with no new angle.~~ 🔙 **[C1]**: it is the variant studied here.

## 8. Scripts

- `scripts/01-records-and-checks.wl` — reformulation cross-check, primorial k_max table, record scans to 2·10^6 (restricted + unrestricted), the n^k variant (~5 min).
- `scripts/02-bk-enumeration.wl` — exhaustive enumeration of b(k) for k = 2..12 with the Lemma-3 trim cross-check (~2 min).
- `scripts/03-kmax-monotonicity.wl` — the §3 addendum: k = 2 witnesses, k_max dip search to p ≤ 10^6 with certified floors, dip-criterion ratios, first-breaking-k table (~1 min).

Hypothesis-first log: predictions b(6) = lcm(1..19)/4, b(7) = lcm(1..23), b(8) = lcm(1..29)/4 were derived by hand from Conjecture C and registered in-session before the first enumeration run; b(9) = lcm(1..31)/2, b(10) = lcm(1..37) before the second; b(11) = lcm(1..43)/10, b(12) = lcm(1..47)/3 (pattern-breaking trims) before the third. All seven confirmed exactly.
