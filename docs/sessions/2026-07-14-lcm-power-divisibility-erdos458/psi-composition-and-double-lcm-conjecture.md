# ψ-composition notation, K(Ψ(n)) closed form, and the Ψ∘Ψ (double-LCM) conjecture

**Date:** July 14, 2026 (late-session addendum)
**Context:** follow-up to `README.md` in this session folder (K(m), b(k), Lemma 1). This note
introduces notation for the "nested psi" objects that came up while trying to speed up
evaluating `LCM @@ Range[LCM @@ Range@p]`.

> ## ⚠️ Corrections (2026-11-15)
>
> Calibrated in [`2026-11-15-lcm-power-divisibility-revisit`](../2026-11-15-lcm-power-divisibility-revisit/README.md)
> (§4.6, script 04). Theorems 1 and 2 stand. Two statements of the conjecture section are wrong and are
> struck through below:
>
> - **eqL / eqP / eqF ("expect them to fail somewhere").** The note's own heuristic says the opposite. A
>   failure needs a proper prime power in the last prime gap below m; the expected number is about
>   m^{−1/2} per m, and the sum over the family converges at once: for m = Ψ(p) it is 9·10⁻³ over all
>   p ≥ 10 and 2·10⁻⁵ over p ≥ 20; for p# 8·10⁻⁵ over p ≥ 23; for p! 10⁻⁶ over p ≥ 15. With the small
>   cases checked (rechecked: no collision for Ψ(p), prime powers 3 ≤ p ≤ 200; p#, p < 200; p!, p ≤ 80),
>   the right expectation is that **no counterexample exists** — unprovably.
> - **eqS (m = p(p−1)), "early fluke or steady rate?"** Neither. Squares cannot collide (that would need
>   no prime in (r², r² + r], against Oppermann's conjecture), so only odd powers can, and their expected
>   total is finite (≈ 3 in the Cramér model, almost all from tiny bases). Searched for all integers
>   3 ≤ p ≤ 10⁹: **p = 37 is the only failure.**
>
> Also: in the shifted notation of the parent session K(m) = max{k : m^k | Ψ(m+1)}; the shift is cosmetic
> (m^k | Ψ(m+1) ⟺ m^k | Ψ(m)), see the parent's correction C1.

---

## Notation

- **ψ(n) := Σ_{k=1}^{n} Λ(k)** — Chebyshev's second function (`Sum[MangoldtLambda[k],{k,1,n}]`),
  already used in the parent session.
- **Ψ(n) := exp(ψ(n)) = LCM(1, 2, …, n)** — new for this note. Deliberately the same letter as
  ψ, capitalized: Ψ(n) is nothing but "ψ, exponentiated." Matches the parent session's `L(n)`.

With this notation, tonight's objects are:

| Old notation | = | New notation |
|---|---|---|
| `L(n)` = `LCM@@Range@n` | = | Ψ(n) |
| `K(L(n))`, `KfL[n]` | = | 𝒦(n) := K(Ψ(n)) |
| `LCM@@Range[LCM@@Range@p]` | = | Ψ(Ψ(p)) — Ψ composed with itself |

---

## Theorem 1 (✅ PROVEN): closed form for 𝒦(n)

For **n a prime power**:

> 𝒦(n) = ⌊ψ(n) / ln n⌋

**Proof.** For any prime r ≤ n, write e_r(n) = ⌊ln n / ln r⌋ (r's valuation in Ψ(n), by Lemma 1
of the parent session). Using ⌊⌊x⌋/k⌋ = ⌊x/k⌋ for integer k:

$$\left\lfloor \frac{\log_r(\Psi(n){+}1)}{e_r(n)}\right\rfloor \;\ge\; \left\lfloor\frac{\ln \Psi(n)}{\ln r \cdot \lfloor \ln n/\ln r\rfloor}\right\rfloor \;\ge\; \left\lfloor\frac{\psi(n)}{\ln n}\right\rfloor,$$

with equality in the middle step iff ln(n)/ln(r) is an exact integer, i.e. n is an exact power
of r. Since n has (unique factorization) exactly one prime base q, only r = q achieves this;
every other prime gives strict inequality. So q realizes the minimum over primes — which is
exactly the definition of 𝒦(n) = K(Ψ(n)) — and no prime beats it. ∎

Verified exactly: 466/466 prime-power points to n = 3000, zero deviation from
`Floor[Sum[MangoldtLambda[k],{k,1,n}]/Log[n]]`.

**"Base prime" (definition).** For n a prime power, its base prime is the unique prime q with
n = q^k (k = Ω(n)). Standard name: q = rad(n) (the radical), which collapses to a single prime
exactly when n is a prime power.

---

## Theorem 2 (✅ PROVEN, unconditional): largest prime factor of the residuum

Let m = Ψ(p), K = 𝒦(p), and define the residuum

> R(p) := Ψ(m) / m^K.

Then, for p ≥ 3:

> **largest prime factor of R(p) = NextPrime(m, −1) =: q(p)** (the largest prime ≤ m).

**Proof.** m's prime support is exactly {primes ≤ p} (Lemma 1). So m^K can only ever remove
factors of primes ≤ p from Ψ(m). Every prime r with p < r ≤ m is completely untouched by the
division, retaining its full Ψ(m)-exponent ⌊log_r m⌋ ≥ 1 in R(p). Since m = Ψ(p) grows
exponentially past p, q(p) > p for all p ≥ 3, so q(p) is untouched — hence present in R(p) — and
by definition no prime exceeds it while staying ≤ m. ∎

(p = 2 is degenerate: m = Ψ(2) = 2 = p, so R(2) = 1 has no prime factors at all.)

Verified exactly against brute-force `FactorInteger` on the real residuum, p = 3..9
(e.g. p=7: m=420, predicted 419, true largest factor 419 ✓; p=9: m=2520, predicted 2503, true
largest factor 2503 ✓).

---

## Conjecture (❌ FALSIFIED in general; 🔬 generically true) — Ψ∘Ψ mostly collapses to a single Ψ at a nameable prime

Equivalent forms (algebraically identical):

> **Ψ(Ψ(p)) = Ψ(q(p))** &nbsp; (`one[p] = 1`)

i.e. LCM(1..LCM(1..p)) equals LCM(1..q(p)) exactly, where q(p) = NextPrime(Ψ(p), −1) is
elementary and cheap to compute (no factoring required — a fast primality search).

The real content of this claim doesn't depend on m being built from Ψ, a primorial, or a
factorial — it's a single generic statement about *any* m: "Ψ(m) = Ψ(prevprime(m))," i.e. no
stray prime power sits strictly between prevprime(m) and m. That was tested tonight against
five different m-sequences:

| name | m(p) | m ever a prime power itself? | status |
|---|---|---|---|
| eqL | Ψ(p) = LCM(1..p) | never (p≥3: ≥2 distinct prime factors) | 🔬 holds, p=2..~1000s tested |
| eqP | p# (primorial) | never (p≥3: ≥2 distinct prime factors) | 🔬 holds, tested small p |
| eqF | p! | never (p≥4: ≥2 distinct prime factors) | 🔬 holds, tested small p |
| eqS | p(p−1) | never for p≥3 (coprime factors, prime power can't split coprime) | ❌ **falsified at p=37** |
| eqX | p² | **often**, whenever p is prime | ❌ falsified almost immediately |

**eqX is not a real test of the conjecture.** `PrimePowerQ[p^2]` is true whenever p itself is
prime — a trivial, structural disqualification unrelated to gap statistics. And even at the
p where p² isn't a prime power (e.g. p=6, m=36), eqX(6) ≠ 0 anyway: 32 = 2⁵ sits in (31, 36].
p² is simply too tiny a window to survive contact with nearby small-prime powers — it fails for
two compounding, uninteresting reasons, not one interesting one.

**eqS is a real test, and it found a real counterexample.** p(p−1) is never itself a prime
power (proof: gcd(p,p−1)=1, and a prime power's only nontrivial coprime factorization splits
off a 1), so it isn't disqualified the way eqX is. Yet:

> **eqS(37) ≠ 0.** m = 37·36 = 1332, prevprime(1332) = 1327, and **1331 = 11³** is a prime
> power sitting strictly in (1327, 1332] — a genuine, verified gap-collision counterexample.
> (Confirmed directly: `FactorInteger[1332] = {{2,2},{3,2},{37,1}}`, not a prime power itself;
> the only prime power in the open-closed interval is 1331.)

**This changes the epistemic status of the whole family.** The claim was never going to be a
theorem — Theorem 2 already flagged it as gap-conjecture-adjacent — but eqS(37) makes that
concrete: the general statement "Ψ(m) = Ψ(prevprime(m))" is **false**, not merely unproven. It
holds only generically. eqL, eqP, eqF (and `one[p]` itself) have not yet produced a
counterexample, but that's a search-depth artifact, not evidence of a deeper protection: their
m grows exponentially-or-faster in p, so the search space to the first accidental collision is
astronomically larger than eqS's quadratic growth — eqS just got there first because it's
by far the cheapest place to look. ~~Expect eqL/eqP/eqF/`one[p]` to fail somewhere too, at a scale
we simply haven't reached.~~ **[Corrected 2026-11-15]** The expected number of failures is about
Σ m^{−1/2}, negligible beyond the range already checked: expect *no* failure for these three.

### What this reduces to

Ψ is a step function, constant between consecutive prime-power points. So Ψ(m) = Ψ(n₀) where
n₀ := the largest prime power ≤ m — that much is **free**, definitional, no proof needed. The
conjecture is the strictly stronger, non-free claim that **n₀ is itself prime**, i.e. n₀ = q(p),
i.e. **no prime power r^e (e ≥ 2, r < q(p)) of some smaller prime sits strictly inside the gap
(q(p), m]**.

### Why this would NOT mean Ψ∘Ψ is "fully understood"

Even granting the conjecture:

1. It gives no closed form for the **value** Ψ(Ψ(p)) in terms of p — only the index that
   reproduces it. Computing Ψ(q(p)) costs exactly as much as computing Ψ(m) did (same order,
   since q(p) ≈ m). No opacity is removed.
2. Proving it in general is the same *species* of question as Erdős #458 and the k_max
   dip-criterion already in the parent session: a claim that no coincidental prime power lands
   in a specific short window near a specific point. That's local prime-gap territory, gated
   behind Legendre-strength gap bounds — the same obstruction the parent session already named
   and set aside as out of scope.

### The precise sense in which "we don't understand ψ" here

ψ (equivalently Ψ, equivalently the exact factorization of Ψ(n)) is only ever probed at an
extraordinarily sparse, fast-growing sequence of special arguments: p, Ψ(p), Ψ(Ψ(p)), … .
The conjecture does **not** require understanding ψ globally or on average — that part
genuinely is understood, via PNT/Chebyshev bounds (θ(x) ~ x, ψ(x) ~ x, ψ − θ = O(√x ln²x)).
It requires knowing the **exact local placement of prime powers in a short window** at each of
these special giant values — precisely the fine-grained information average-order theorems
don't supply. So the objection is not a new kind of ignorance; it's the standard
prime-gap/local-placement gap, resurfacing at Ψ-iterated points instead of at generic n.

---

## Open directions (gate-checked)

### Active
**[2026-11-15] Both closed** (see the corrections at the top).

- ~~Find the first counterexample to eqL/eqP/eqF (or `one[p]`) directly, now that eqS has shown
  the family isn't protected — even if astronomically far out for eqL/eqP/eqF, worth knowing
  whether a *smaller* accessible counterexample exists before assuming "generically true" is
  the final word for those three specifically.~~ Heuristically none exists; nothing to search.
- ~~Characterize how often eqS fails for larger p (is p=37 an early fluke or does the failure
  rate settle into the density one would predict from prime-power sparsity?) — cheap, since
  eqS is the fast probe.~~ Done: p = 37 is the only failure for p ≤ 10⁹; no steady rate, the
  expected total is finite.

### Considered and rejected
- **General proof that Ψ(m)=Ψ(prevprime(m)) always holds** — already falsified (eqS@37); no
  longer a live direction.
- **Proving it holds specifically for m=Ψ(p), p#, p!** — would still be gap-conjecture-strength
  (same obstruction as Erdős #458, per the parent session), and eqS's counterexample is direct
  evidence the underlying phenomenon is a real, occasionally-failing one, not a quirk of eqS's
  construction. Not pursued tonight; consistent with the parent session's existing "Attacking
  #458 / Legendre-type gap bounds — out of scope by construction" entry.
