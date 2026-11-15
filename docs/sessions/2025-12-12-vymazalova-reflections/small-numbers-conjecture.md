# Small numbers: what the intuition can and cannot mean

**Status:** 🤔 a philosophical thesis, sorted here into precise statements that are ✅ proved,
conditional, conjectural, or ❌ false
**Date:** 2025-12-12 · **Rewritten:** 2026-11-15
**Context:** discussion after reading Vymazalová on Egyptian mathematics
**Verification script:** [`small-numbers-checks.wl`](small-numbers-checks.wl) — all checks PASS
**Source dumps:** `papers/wikipedia-*.txt` for the pages listed under Sources

> **About the rewrite.** The 2025 version (in git, commit `dcbd251`) collected examples under one
> "Small Numbers Conjecture" and offered a weak and a strong formalisation. Read again a year later,
> the weak form is false, the strong form is not a statement, one of the worked examples was
> described incorrectly, one identity was wrong, and several items were numerology. The intuition
> itself survives, but as four or five different statements with different standing. This version
> keeps the intuition, separates the statements, and adds the evidence against.

---

## The intuition

> „Malá čísla jsou zajímavější než velká. Hon za velkými prvočísly je marný."

The first sentence is a judgement about where the interesting phenomena are. The 2025 note turned
it into a claim: *the structure of all natural numbers is encoded in small numbers; large numbers
are "harmonics" of small-number patterns.* That claim needs to be taken apart before it can be
tested.

## What it cannot mean

- ❌ **"For any arithmetic property, the behaviour on ℕ is determined by residues modulo small
  numbers."** False. A property decided by residues modulo a fixed $m$ is periodic, and primality is
  not periodic. The examples that looked like this (two squares, reciprocity) are special: they
  concern *abelian* phenomena, where class field theory really does reduce a question about a prime
  $q$ to a residue of $q$.
- **"There is a finite small-number basis from which all number-theoretic structure can be
  derived."** Not a statement that can be true or false as written. In the one sense in which it is
  precise — a finite amount of data deciding every arithmetic question — it is impossible
  (undecidability of Diophantine problems; Matiyasevich 1970).
- **"Large numbers are combinations of small patterns."** True only in the trivial sense that a
  number has digits and prime factors. By counting, most numbers below $2^k$ have no description
  shorter than about $k$ bits, so a typical large number is not a compressed combination of anything.

## Five statements that survive

### 1. A finite, small test set can decide an infinite question ✅ (in specific theories)

- **Fifteen theorem** (Conway–Schneeberger 1993; proof published by Bhargava, 2000). A
  positive-definite quadratic form with integer matrix represents every positive integer as soon as
  it represents 1, 2, 3, 5, 6, 7, 10, 14, 15. Each number is needed:
  $w^2+2x^2+5y^2+5z^2$ represents every $n\le200$ except 15 (check **S5**).
- **290 theorem.** For integer-valued forms the list is 29 numbers, the largest 290. Announced by
  Bhargava and Hanke in 2005; according to Wikipedia the proof exists as a preprint and, as of 2026,
  has not been published and its supporting code is no longer available. Cite as announced, not as
  settled literature.
- **Fermat.** An odd prime is a sum of two squares iff it is ≡ 1 (mod 4) (check **S1**).
- **Quadratic reciprocity.** For a fixed $a$, whether $x^2\equiv a \pmod q$ is solvable depends only
  on $q$ modulo $4|a|$ (check **S2**, $a=-1,2,3,5,6,7,10,13$). The 2025 note said the answer depends
  only on residues modulo 4; that is wrong — $(7|q)$ takes both values in each class modulo 4 — and
  its example works because $1000003\equiv11\pmod{28}$ and $(7|11)=-1$.
- **Negative Pell.** $x^2-ny^2=-1$ is solvable iff the continued fraction of $\sqrt n$ has odd
  period (classical; consistent with a search for $n\le100$, check **S3**).
- **Local–global principle** (Hasse–Minkowski). A quadratic form has a rational zero iff it has one
  over the reals and over every $p$-adic field.

What these have in common: the question lives in a theory with strong structure (quadratic forms,
abelian extensions). The finiteness is a theorem about that structure, not a general law.

### 2. A number is encoded by small residues ✅ — but encoded is not readable

By the Chinese remainder theorem, $n$ is determined by its residues modulo the prime powers up to
$M$ as soon as $\operatorname{lcm}(1,\dots,M)>n$, and that happens for $M\approx\ln n$:

| $n$ below | $10^3$ | $10^6$ | $10^{12}$ | $10^{24}$ |
|---|---|---|---|---|
| least $M$ | 9 | 17 | 29 | 59 |
| $\ln n$ | 7 | 14 | 28 | 55 |

(check **S6**, with an explicit reconstruction of 200 random $n<10^{30}$). This is the precise sense in
which "the small numbers contain the large ones". The catch is that the *size* of $n$, and anything
that depends on it — order, primality, the digits — is hard to read off the residues. Residues are
the $p$-adic view; size is the real view; the two are complementary, and most hard problems sit
where they meet. (The same pair of views appears in
[digit reversal](../../learning/lychrel-196.md) and in the
[lcm session](../2026-11-15-lcm-power-divisibility-revisit/README.md), where a prime's exponent is
decided by trailing zeros against total length.)

### 3. Small witnesses exist — mostly conditionally

- Under the generalised Riemann hypothesis every proper subgroup of $(\mathbb Z/n)^\times$ misses a
  number below $2(\ln n)^2$ (Bach 1990). This is what makes Miller's primality test deterministic.
  Observed: the least quadratic non-residue is below $2\ln^2p$ for every prime $p<10^6$; the largest
  is 43, at $p=366791$ (check **S4**).
- Unconditionally, fixed small bases suffice up to explicit limits (Pomerance–Selfridge–Wagstaff,
  Jaeschke, and later work):

  | for $n$ below | bases that suffice |
  |---|---|
  | 2,047 | 2 |
  | 1,373,653 | 2, 3 |
  | 3,215,031,751 | 2, 3, 5, 7 |
  | $2^{64}$ | the twelve primes 2, …, 37 |

  The first two limits were recomputed, and the third number checked to be a composite that fools
  all four bases (check **S4**).
- **Linnik.** The least prime in an arithmetic progression with difference $d$ is at most $c\,d^L$;
  $L\le5$ is proved (Xylouris 2011).

### 4. Global statistics are products of local factors — conjecturally

- **Bateman–Horn** (with Hardy–Littlewood's twin-prime conjecture as a special case): the density of
  prime values of polynomials is an Euler product of local densities, dominated by the small primes.
  See [the singular series](../../learning/singular-series.wl).
- **Birch and Swinnerton-Dyer**, in its original numerical form: the rank $r$ of an elliptic curve
  shows in the point counts modulo $p$, $\prod_{p\le x}N_p/p\approx C(\log x)^r$.

These are the closest thing to "large numbers are harmonics of small primes", and they are open.

### 5. Exceptional objects are small ✅ (complete lists)

- Imaginary quadratic fields with unique factorisation: $d=1,2,3,7,11,19,43,67,163$ and no others
  (Heegner 1952; Baker and Stark 1966). Recomputed for $d\le2000$ (check **S7**).
- Ramanujan–Nagell: $2^n-7$ is a square only for $n=3,4,5,7,15$ (Nagell). Recomputed for $n\le3000$.
- Pell: every solution of $x^2-ny^2=1$ is a power of the fundamental one, e.g.
  $(3+2\sqrt2)^k$ gives (3, 2), (17, 12), (99, 70) (check **S3**). The fundamental solution itself
  need not be small.

This is the form of the first sentence of the intuition that is simply true in many places: the
sporadic, the exceptional and the coincidental live among small objects, and beyond them behaviour
becomes regular.

## The evidence against

- **Guy's strong law of small numbers** (1988) is about exactly this: *"There aren't enough small
  numbers to meet the many demands made of them."* Patterns seen on small numbers are unreliable
  because small numbers are forced to coincide. His first example: the number of regions cut out by
  chords between $n$ points on a circle is 1, 2, 4, 8, 16 — and then 31 (check **S8**).
- Cyclotomic polynomials have coefficients 0, ±1 for every $n<105$; $\Phi_{105}$ has a −2 (check **S8**).
- **Pólya's conjecture** (most integers up to $x$ have an odd number of prime factors) first fails at
  $n=906{,}150{,}257$ (Tanaka 1980).
- **Mertens' conjecture** was disproved in 1985 (Odlyzko, te Riele); no explicit counterexample is
  known.
- **$\pi(x)>\operatorname{li}(x)$** first happens somewhere near $1.397\times10^{316}$ (Bays, Hudson 2000).
- In this project: a closed form for the least $n$ with $n^k\mid\operatorname{lcm}(1..n)$ held for
  $k\le22$ and failed at 23; and 196 is a small number about which nothing is known.

So "small" may mean $10^{316}$, and the small numbers themselves are where false patterns come from.

## What was numerology in the 2025 version

Kept here so that it is not mistaken for evidence again.

- **Pyramid ratio.** $7/11=0.63636$, $\sqrt\varphi/2=0.63601$, $2/\pi=0.63662$. Any number is within
  this distance of some fraction with a small denominator about one time in thirty, and coincidences
  among $\varphi$, $\pi$, $e$ at this level are generic (see the note at the head of
  [the Rogers–Ramanujan document](../../learning/rogers-ramanujan-golden-value.md)).
- **"φ from 11 and 20."** $2\gamma[-11/20]=\varphi$ and $2\gamma[-7/20]=1/\varphi$ are
  $2\cos(\pi/5)$ and $2\cos(2\pi/5)$ written in the shifted parameter of
  $\gamma[t]=\cos(3\pi/4+\pi t)$ — the regular pentagon. The numerators 11 and 7 come from the shift
  $3/4$, so their ratio $7/11$ is an artefact of the parametrisation. The third identity of the 2025
  note, $\sqrt2=\gamma[-1/2]+1$, was false: the value is $1+\sqrt2/2$ (check **S9**).
- **"√2 ↔ √3 duality."** The fundamental Pell solutions (3, 2) and (2, 1) share the entry 2, and
  $\tfrac43\cdot\tfrac32=2$ is arithmetic. The note said this happens only for 2 and 3; among
  $n<m\le200$ there are 120 such pairs (check **S9**).
- **"The 2/n table is organised by n mod 6."** Stated without a rule or a source; not supported by
  anything in the reading notes.
- **Continued fractions "determined by small quotients".** True by definition and not informative:
  for almost every real number the partial quotients are unbounded
  ([Gauss–Kuzmin](../../learning/gauss-map-metric-theory.md)).
- **The fine-structure constant, and "RH is really a statement about small primes".** Speculation
  with nothing behind it.

## A defensible formulation

> Large numbers behave generically. What is exceptional happens early; and what can be decided about
> large numbers is decided from local, small data — where a theory provides the reduction.

Three cautions belong to it: "early" has no universal bound (Skewes); the reduction exists only in
structured settings (abelian extensions, quadratic forms) and is conjectural elsewhere (statement 4);
and having the small data is not the same as being able to decode it (statement 2).

On the second sentence of the intuition — that hunting large primes is futile — nothing here bears
either way. It is a judgement about what is worth doing, and record primes have indeed produced
software and hardware tests rather than theorems.

## Open questions

Gate-checked; the 2025 list is replaced.

- **Considered and rejected.** *"Information density of small numbers"*: by the counting argument
  above, descriptive complexity does not favour small numbers beyond their length. *"Spectral
  decomposition of ℕ"*: the precise version is the explicit formula (primes ↔ zeros of ζ), which is
  classical; no new formulation is in sight. *Egyptian practice as evidence*: small denominators
  were a practical necessity, which says nothing about number theory.
- **Speculative.** Is there a quantitative form of statement 5 — a reason why complete lists of
  exceptional objects end where they do? In each proved case the reason is specific (class number
  bounds, linear forms in logarithms), and a common principle would need an idea that is not here.

## Sources

Verified this session (2026-11-15) from the pages named; dates and attributions as given there.

- [15 and 290 theorems](https://en.wikipedia.org/wiki/15_and_290_theorems) — both statements, the
  nine and the 29 numbers, the form missing only 15, the publication status of the 290 proof
- [Hasse–Minkowski theorem](https://en.wikipedia.org/wiki/Hasse%E2%80%93Minkowski_theorem)
- [Miller–Rabin primality test](https://en.wikipedia.org/wiki/Miller%E2%80%93Rabin_primality_test) —
  the table of sufficient bases; Bach's constant 2
- [Generalized Riemann hypothesis](https://en.wikipedia.org/wiki/Generalized_Riemann_hypothesis) —
  consequences: the $2(\ln n)^2$ bound
- [Linnik's theorem](https://en.wikipedia.org/wiki/Linnik%27s_theorem) — $L\le5$, Xylouris 2011
- [Bateman–Horn conjecture](https://en.wikipedia.org/wiki/Bateman%E2%80%93Horn_conjecture),
  [Birch and Swinnerton-Dyer conjecture](https://en.wikipedia.org/wiki/Birch_and_Swinnerton-Dyer_conjecture)
- [Heegner number](https://en.wikipedia.org/wiki/Heegner_number),
  [Ramanujan–Nagell equation](https://en.wikipedia.org/wiki/Ramanujan%E2%80%93Nagell_equation)
- [Strong law of small numbers](https://en.wikipedia.org/wiki/Strong_law_of_small_numbers) — the
  quotation; R. K. Guy, *Amer. Math. Monthly* **95** (1988), 697–712 (not inspected directly)
- [Pólya conjecture](https://en.wikipedia.org/wiki/P%C3%B3lya_conjecture),
  [Mertens conjecture](https://en.wikipedia.org/wiki/Mertens_conjecture),
  [Skewes's number](https://en.wikipedia.org/wiki/Skewes%27s_number)

**Not verified:** the undecidability statement is quoted from general knowledge (Matiyasevich's
theorem), not from a source consulted here; the counterexample values for Pólya and Skewes are cited,
not recomputed; the figure "one time in thirty" for the pyramid ratio is a rough count of fractions
with denominator at most 11, not a computation.

---

## Related

- [Vymazalová reflections](README.md) — the session this note belongs to
- [290-Theorem](../../learning/290-theorem.md), [Lychrel numbers and 196](../../learning/lychrel-196.md)
