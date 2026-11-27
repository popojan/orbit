# Superparticular gcd of a and 1 − a: collinear points

**Date:** 2026-11-26
**Status:** sections 1–30: session of 2026-11-26 (run 1: H1, H2, H4 ❌, H3 by the letter, H5 ✅; pre-registration 6541e06). Sections 31–37, `lines-null-and-diamonds.md` and `twin-control.md`: follow-up of 2026-11-26/27 — adversarial review, local structure of the pencil, nulls, diamonds, additive triples, control with other bases. **Sections 34 and 37 list which earlier readings are withdrawn and what is generic; read them first.**
**Paclet:** `Orbit/Kernel/SuperparticularProducts.wl` (`SuperparticularRepresentation`, `SuperparticularCoordinates`)
**Notes:** `sgcd-notes.tex` (OpTeX, revised after section 34; compile with `for i in 1 2 3; do optex sgcd-notes.tex; done`)

## 1. Setup

For a positive rational r, `SuperparticularRepresentation[r, Method -> "Signed"]` is the multiset
over {p − 1} ∪ {−p} read off the coordinates e_p(r) in the basis {p/(p−1)} of ℚ>0 (homomorphic).
For 0 < a < 1 let A = R(a), B = R(1 − a) and

- g(a) = Π over A ∩ B (multiset intersection) of (1 + 1/d), the *superparticular gcd*,
- x = Π over A \ B, y = Π over B \ A, so a = g x and 1 − a = g y.

In coordinates, g keeps the same-sign minimum of e_p(a) and e_p(1 − a) prime by prime. Unlike
gcd(k/q, (q−k)/q) = 1/q, g is informative for prime q as well (Jan's motivation for the chart (a, g)).

Points: (a, g(a)) for a in the Farey sequence F_N, 0 < a < 1. Jan's original code (multisets via
`CreateDataStructure["SortedMultiset"]`) and the coordinate formula agree on F_40.

## 2. Exploratory findings so far (not pre-registered)

- g(a) = g(1 − a); Denominator[g] divides Denominator[a] (checked to N = 40, assumed in the null model; later to N = 120; **fails from q = 158**, section 21 — runs 1–2 stay at N ≤ 140, runs 3 on use general homogeneous coordinates).
- (a, g) ↦ (x, y) = (a/g, (1 − a)/g) is projective, [k : j : q] ↦ [k : q − k : j] for a = k/q, g = j/q,
  so collinearity is the same in both charts (line counts identical at N = 21, 40). A line
  g = s a + c is (s + c) x + c y = 1.
- Structured lines: type 1 through (0, 0) (x fixed), type 2 through (1, 0) (y fixed), type 3
  horizontal (g fixed, x + y = 1/g). At N = 11 every line with ≥ 4 points is of these types.
- Line g = 1 − a (R(1 − a) ⊆ R(a)) ⟺ e_p(x) e_p(1 + x) ≤ 0 for all p, x = a/(1 − a). Its largest a is
  7/11 for N ≤ 54 and 39/55 from N = 55 (243/275 at N = 300).
- Generic (type 4) lines with ≥ 3 points: an excess over a full shuffle of g and over null A
  (same denominator of g, random numerator), none over null C (below): z = −1.3, 0.8, −0.4 at
  N = 11, 15, 21. Long lines: fewer than null C for ≥ 6 points (N = 40: 132 vs 183 ± 11; N = 60:
  838 vs 913 ± 23 and 838 vs 901 ± 35 with another seed), opposite sign at ≥ 4, 5 points for N = 60
  (z = +2.3, +1.9). Not a reclassification artefact: null C keeps the type 1, 2 counts (N = 40:
  24 vs 25.6) and the deficit survives in types 1 + 2 + 4 together (z = −3.6, −2.3).
  The single-denominator-lattice explanation was falsified (long lines mix ≥ 3 denominators in both).

**Null model C:** permute the actual g values among the a < 1/2 of equal denominator, mirror to
a > 1/2 (keeps g(a) = g(1 − a), Den g | Den a, the multiset of g per denominator class and so all
horizontal lines; destroys only which a carries which g).

## 3. Pre-registered hypotheses

Statistic: D_k(N) = number of generic lines with ≥ k points; T_k(N) = all lines with ≥ k points
(type 3 is identical under null C, so T_k − const tracks types 1 + 2 + 4). Null C with R = 200
replicates for N ≤ 80, R = 100 for N = 100, 120; z = (actual − mean)/sd, empirical one-sided
p_low = (1 + #{null ≤ actual})/(R + 1). N ∈ {30, 40, 50, 60, 80, 100, 120}, k = 3..8.
Multiple comparisons: about 40 (N, k) cells; a single |z| ≈ 2 is not evidence.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H1 | Deficit of long generic lines, k = 6 | z ≤ −2 and p_low ≤ 0.025 at every N ∈ {40, 50, 60, 80, 100, 120} | fails at ≥ 2 of these N | ❌ |
| H2 | The deficit extends to k = 7, 8 | same criterion at every N ∈ {60, 80, 100, 120} for both k | fails at ≥ 2 cells | ❌ |
| H3 | The relative deficit 1 − D_6/mean is a finite-size effect | it at N = 120 is below half its value at N = 40 | it does not halve | ⚠️ met by the letter, wrong in substance |
| H4 | The k = 4, 5 excess at N = 60 was noise | \|z\| < 2 at ≥ 5 of the 7 N, for k = 4 and for k = 5 | otherwise | ❌ |
| H5 | The longest generic line is shorter than under null C | actual < null median at every N ≥ 40 | ≥ 2 exceptions | ✅ |

Prior expectations (from §2, not criteria): H1 likely, H2 unknown, H3 likely (relative deficit
0.28 at N = 40, 0.08 at N = 60), H4 likely, H5 likely.

Scripts: `scripts/collinear.wl` (compiled pair-line codes, null C), `scripts/run.wl` (the run,
4 parallel kernels, raw replicate counts to `data/`).

## 4. Results

Raw counts: `data/nullC-N030.m` … `nullC-N120.m`; evaluation: `scripts/evaluate.wl`.
Deviation from the script as committed: `SeedRandom[1000 n + r]` did not evaluate on the subkernels
(`n` is local to the master's `Module`), so replicates are unseeded: valid (all 200, resp. 100, distinct
per N) but not reproducible.

z of generic lines with ≥ k points, actual vs null C (p_low, p_high ≤ 1/(R+1) means outside every replicate):

| N | points | R | k ≥ 3 | 4 | 5 | 6 | 7 | 8 | longest: actual / null median (min–max) |
|---|---|---|---|---|---|---|---|---|---|
| 30 | 277 | 200 | +0.3 | −1.2 | −0.3 | −2.9 | −2.7 | −1.1 | 8 / 10 (8–13) |
| 40 | 489 | 200 | −0.5 | +0.1 | −1.5 | −3.9 | −3.9 | −3.0 | 10 / 12 (10–16) |
| 50 | 773 | 200 | +0.3 | +0.5 | −1.3 | −2.4 | −3.4 | −2.8 | 11 / 15 (12–24) |
| 60 | 1101 | 200 | +1.2 | +2.9 | +1.8 | −2.4 | −3.7 | −3.1 | 12 / 17 (14–25) |
| 80 | 1965 | 200 | +0.8 | +4.1 | +4.9 | +0.6 | −1.5 | −3.5 | 15 / 22 (18–31) |
| 100 | 3043 | 100 | +4.8 | +8.9 | +7.3 | +7.0 | +3.6 | +1.1 | 19 / 27 (22–33) |
| 120 | 4385 | 100 | +9.7 | +12.7 | +11.5 | +11.0 | +8.6 | +5.1 | 21 / 32 (27–39) |

The same pattern holds for all lines (types 1–4); the types 1, 2 counts match null C closely.

- **H1 ❌, H2 ❌.** The deficit at fixed k = 6, 7, 8 holds for N ≤ 60 and turns into an excess
  (z = +7 to +11 at N = 100, 120).
- **H3 ⚠️.** The relative deficit 1 − D_6/mean goes 0.27 (N = 40) → −0.10 (N = 120), so the criterion
  "halves" is met, but the effect does not fade: it reverses sign. Not a finite-size fade-out.
- **H4 ❌.** The excess at k = 4, 5 is real and grows with N (k = 4: z = +2.9, +4.1, +8.9, +12.7 for
  N = 60…120); |z| < 2 only at N ≤ 50.
- **H5 ✅.** The longest generic line is shorter than the null median at every N ≥ 40, and from
  N = 50 on shorter than every replicate (p_low ≤ 1/(R+1)); the ratio actual/median is
  0.83, 0.73, 0.71, 0.68, 0.70, 0.66 for N = 40…120.

**Post-hoc reading (not pre-registered).** The stable feature is the tail: compared with null C,
the Signed assignment gives *more* lines of moderate length and *no very long ones*. A fixed k is
"in the tail" only while the longest lines are short, so the sign of D_k changes at a crossover
k*(N) that moves up with N (between 5 and 6 at N = 60, about 7 at N = 80, about 8 at N = 100,
above 8 at N = 120). Candidate for a future pre-registered test: the distribution of line lengths
relative to the longest null line (e.g. k/median longest), and whether actual/median longest
stays near 2/3. Mechanism unknown.

## 5. Pre-registered run 2: line lengths relative to the longest line

Written after run 1, before run 2. Run 1's z grows with N partly because counts grow: a fixed
relative excess gives z ∝ √count (k ≥ 4: relative excess −0.2 %, +3.7 %, +3.4 %, +5.0 %, +6.4 % for
N = 40, 60, 80, 100, 120, while z goes +0.1 → +12.7). The relative effect is what must be explained.

Data: full histograms of line lengths (generic and all) for the actual points and each null C
replicate, N ∈ {40, 50, 60, 80, 100, 120, 140}, R = 200 (N ≤ 80) or 100; seeds now injected
(`scripts/run2.wl`, output `data/hist-N*.m`). Notation: D_k = generic lines with ≥ k points,
L0(N) = null median of the longest generic line, u = k/L0.

Crossover k*(N): least k ≥ 3 with D_k(actual) < mean D_k(null) for every k' ≥ k at which the
null mean is ≥ 1. Run 1 estimate (crossover between consecutive k): u* = k*/L0 ≈ 0.38, 0.31, 0.32,
0.30, 0.31 for N = 40…100, so k*(120) ≈ 10 and k*(140) ≈ 11–12 if it scales with L0.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H6 | The crossover scales with the longest line | u*(N) ∈ [0.25, 0.40] for all seven N, and within ±0.05 of their mean for N ≥ 60 | any N outside [0.25, 0.40], or spread > ±0.05 for N ≥ 60 | ✅ |
| H7 | Longest actual / L0 stays near 2/3 | ratio ∈ [0.60, 0.75] for every N ∈ {60, …, 140} | ≥ 1 N outside | ✅ |
| H8 | The relative excess of moderate lines keeps growing | 1 − D_4(actual)/mean D_4(null) ≤ −6 % at N = 140 | > −6 % | ✅ |

Prior expectations: H6 likely (run 1 numbers), H7 likely, H8 uncertain (the trend 3.7 %, 3.4 %, 5.0 %,
6.4 % is not monotone). Mechanism hypotheses are deferred to a later run, after this one fixes
what is to be explained.

### Results (run 2)

Evaluation: `scripts/evaluate2.wl`, output `data/run2-evaluation.txt`.

| N | points | L0 | longest actual | ratio | k* | u* = k*/L0 | 1 − D_4/null (z) |
|---|---|---|---|---|---|---|---|
| 40 | 489 | 12 | 10 | 0.83 | 3 | 0.25 | 0.0 % (0.0) |
| 50 | 773 | 15 | 11 | 0.73 | 5 | 0.33 | −0.9 % (+0.5) |
| 60 | 1101 | 17 | 12 | 0.71 | 6 | 0.35 | −3.6 % (+2.8) |
| 80 | 1965 | 22 | 15 | 0.68 | 7 | 0.32 | −3.3 % (+4.5) |
| 100 | 3043 | 26 | 19 | 0.73 | 9 | 0.35 | −5.0 % (+8.8) |
| 120 | 4385 | 31 | 21 | 0.68 | 10 | 0.32 | −6.4 % (+13.0) |
| 140 | 5959 | 36 | 25 | 0.69 | 12 | 0.33 | −7.5 % (+20.1) |

- **H6 ✅.** u* ∈ [0.25, 0.40] for all N; for N ≥ 60 it is 0.335 ± 0.018. The N = 40 value 0.25
  sits at the floor of the definition (k* = 3 is the smallest possible). The sign pattern of
  (actual − null) over k is one block of + followed by one block of − at every N.
- **H7 ✅.** Longest actual / L0 = 0.71, 0.68, 0.73, 0.68, 0.69 for N = 60…140.
- **H8 ✅.** The excess at k = 4 reaches 7.5 % at N = 140 and grows with N.

Relative deficit 1 − D_k(actual)/D_k(null) at k = round(u L0): at u = 0.4 it is stable
(0.06, 0.12, 0.16, 0.18, 0.14, 0.17, 0.17), at u ≥ 0.5 it grows with N (u = 0.6: 0.45 → 0.75).

**Post-hoc observations (not pre-registered).**
- L0 grows linearly: L0/N = 0.30, 0.30, 0.28, 0.275, 0.26, 0.26, 0.26, and the actual longest line is
  about 0.18 N. A line contains at most a bounded number of points per denominator q, so the longest
  line length is a hit rate per denominator times N; the actual assignment reaches about 0.7 of the
  null's hit rate on its best line. (The earlier power-law fit N^0.68 vs N^0.86 over N ≤ 120 was a
  small-N artefact.)
- The scale-free description is: excess of lines shorter than L0/3, deficit above, crossover at a
  fixed fraction of the longest null line. Mechanism unknown; p = 2, 3 obstructions ruled out
  (section 6). Next natural probe: which denominators q contribute to the best lines (hit rate by
  q, by residue class and primality of q), actual vs null.

## 6. Pre-registered probes: local obstruction and pencils

Written before running `scripts/probe.wl` (single kernel, N = 80 with 60 null C replicates and
N = 100 with 30, generic lines with m ≥ 8 resp. 10 points). Motivation: the ratio longest actual /
L0 ≈ 0.7 (run 1) is compatible with a constant (local density) or a slow decline; Jan's intuition
favours a local obstruction.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H9 | Local obstruction mod 2: long actual lines occupy fewer of the 3 classes (k mod 2, q mod 2) than null lines of the same length m | the actual mean is below the null mean at every m with ≥ 5 actual lines, by ≥ 0.2, at both N | no consistent difference (any such m with actual ≥ null) | ❌ |
| H10 | Same mod 3 (8 classes (k, q) mod 3 with (k, q) ≠ (0, 0)) | same criterion, difference ≥ 0.3 | same | ❌ (weak tendency, see below) |
| H11 | The top-20 actual lines form a pencil | most top-20 lines through one point exceeds the null's 95 % quantile at both N | not at both N | ❌ |

Prior: Jan expects an obstruction (H9 or H10); I have no prior for H11. A mod-2 obstruction alone
would predict about 2 of 3 classes on actual long lines.

### Results (probes)

Output: `data/probe-output.txt`.

- **H9 ❌.** Mod 2 shows no obstruction: the actual mean of occupied classes is *above* the null at
  most m (N = 80, m = 8: 2.69 vs 2.57); 3 of 3 classes is the typical case in both.
- **H10 ❌ by the criterion, with a weak tendency.** Mod 3 the actual mean is below the null in 14 of
  the 16 (N, m) cells, by 0 to 0.6 (largest at the longest lines, e.g. N = 80, m = 14: 4.6 vs 5.9),
  but not by ≥ 0.3 everywhere (m = 8, 9, 12 at N = 80; m = 12, 16, 17 at N = 100). Nothing like a
  missing class: an obstruction would remove a class outright.
- **H11 ❌.** No pencil: at most 6 resp. 4 of the top-20 actual lines meet in one point, below the
  null medians 8 and 7.5. The top actual lines come in mirror pairs (a → 1 − a, forced by
  g(a) = g(1 − a)), e.g. 8a − 21g + 8 = 0 and 8a + 21g − 16 = 0 with 15 (N = 80) resp. 19 (N = 100)
  points; several pass through (−1, 0) or (−2, 0) and their mirrors, but not more than chance.

**Reading.** A local obstruction at p = 2 or 3 is not what shortens the long lines (Jan's
favoured mechanism, tested at the two smallest primes only; larger p untested). The mod-3 tendency
is a mild preference for fewer residue classes on the longest lines, consistent with, but not
specific to, the "multiplicative structure suppresses long additive coincidences" reading.

## 7. Pre-registered probe 2: which denominators feed the long lines

Written before running `scripts/probe2.wl`. Run 2 suggests reading the longest line as a hit rate
per denominator q (lines grow like N, actual ≈ 0.7 of the null). Question: is the missing 30 %
spread evenly over denominators (a global effect) or concentrated in some kind of q (local in q,
Jan's intuition)? Tail lines: generic lines with m ≥ ⌈L0/2⌉ (L0 from run 2: m ≥ 11, 13, 16 at
N = 80, 100, 120; null C with 60, 40, 30 replicates). Classes of q: odd prime, power of 2,
2 × odd prime, odd composite, other even. Statistic: share s_C of the points on tail lines with
q in class C, actual vs the null replicates (z), and hits per class actual/null.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H12 | The tail deficit is local in q: the composition of tail lines by class of q differs from the null | some class has \|z\| ≥ 3 with the same sign at all three N | every class has \|z\| < 2 at ≥ 2 of the 3 N | ❌ |

Prior: none on which class; if H12 holds, the class with the largest negative z is the candidate
for the mechanism (it would then need its own pre-registered test).

### Results (probe 2)

Output: `data/probe2-output.txt`.

| N | tail lines actual / null | z by class (odd prime, 2^j, 2·prime, odd composite, other even) | hits actual/null by class |
|---|---|---|---|
| 80 | 130 / 169 | −1.0, −0.2, −0.5, +0.9, +0.8 | 0.69, 0.69, 0.68, 0.74, 0.75 |
| 100 | 122 / 185 | −0.2, −0.9, +0.2, 0.0, +0.3 | 0.61, 0.55, 0.63, 0.62, 0.63 |
| 120 | 90 / 165 | −2.5, −0.1, +0.2, −0.1, +3.2 | 0.46, 0.50, 0.52, 0.50, 0.62 |

**H12 ❌.** The deficit of the tail is spread evenly over the kinds of denominator: every class loses
about the same fraction of its hits (0.7, 0.6, 0.5 of the null at N = 80, 100, 120). Only N = 120
hints at a shift (odd primes −2.5, other even +3.2), not repeated at the smaller N. Together with
section 6 (no p = 2, 3 residue obstruction): the shortening of the long lines is not local in q at
this resolution; the global reading (multiplicative structure of the remainders x, y against an
additive line equation) is the one left standing, still without a mechanism. The composition of
tail lines differs from that of all points (odd prime q over-represented) equally in actual and
null, so that is lattice geometry, not the Signed assignment.

## 8. Integer path a ↦ a − g(a, a + d) (pre-registered, exploratory)

Jan's `path`: (a, b) ↦ (a − g, b − g) with g the Signed common part. For positive integers
(proved): g is an integer, 1 ≤ g ≤ min(a, b), so the path ends at (0, b − a) after at most a steps;
d = b − a is invariant and the information is in the steps, a = Σ gᵢ. L(a, d) = number of steps.
Known (proved): L(a, 1) = 1 ⟺ a + 1 prime. Sufficiency in general: a = d(p − 1), p prime, gives
R(a) ⊆ R(dp) = R(a + d), so L = 1; also L(1, d) = 1 (R(1) = {}).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H13 | L(a, d) = 1 ⟺ a = 1 or a = d(p − 1) with p prime | holds for all a ≤ 300, d ≤ 100 | any counterexample | ❌ |
| H14 | Steps are smooth: most gᵢ are 3-smooth | ≥ 50 % of all steps of the paths (a, a + 1), a ≤ 3000, are 3-smooth | < 50 % | ✅ |

Also (no criterion): OEIS lookup of L(a, 1), dropping the leading terms.

### Results (integer path)

- **H13 ❌.** 2101 counterexamples, all of the kind "L = 1 but not predicted"; the condition is
  sufficient, not necessary. Example: a = 2 has L(2, d) = 1 for every d, since R(2) = {1} lies in
  every Pratt tree (2 | p − 1). In general L(a, d) = 1 ⟺ e(a) ≤ e(a + d) coordinatewise, which is
  just the definition; d = 1 is special because 1 + 1/a cannot split into several factors with
  digits ≤ a, which forces a + 1 prime.
- **H14 ✅.** Of the 15636 steps of the paths (a, a + 1), a ≤ 3000: 72.9 % are 3-smooth, 87.2 %
  5-smooth, 91.7 % 7-smooth, 41.8 % powers of 2. The common part of two Pratt trees is mostly the
  small-prime trunk.
- OEIS: L(a, 1) from a = 7 (3, 2, 3, 1, 3, 1, 2, 2, 4, …) not found (2026-11-26). Novelty beyond
  that not checked.

## 9. Pre-registered run 3: which prime coordinates carry the shortening

Written before running `scripts/run3.wl`. g_S keeps the same-sign minimum only at primes p in S
(g itself: S = all). Variants S: p ≤ 2, 3, 5, 7, 13; all; p > 2; p > 3. N = 60 (R = 100) and
N = 100 (R = 50), null C built from the same variant's values. Line counting by a hashed key
(`pairHash`, two moduli; Den g_S need not divide Den a, so coordinates reach ~4000), checked
equal to the exact counts of run 2 at N = 40, 60, 100. Readout ρ = longest actual / L0.

**Confound, fixed in advance:** a generic line meets each horizontal level g = const at most once,
so its length is at most the number of distinct values of g_S (levels: p ≤ 2: 3–4, p ≤ 3: 12–14,
p ≤ 5: 26–34, …). A variant counts as *evaluable* at N only if L0 ≤ 0.75 × levels; otherwise it is
reported, not judged.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H15 | Control: S = all reproduces run 2 | ρ ∈ [0.60, 0.75] at both N | otherwise | ✅ |
| H16 | Small primes suffice: the smallest evaluable P ∈ {3, 5, 7} (same P at both N) already shortens | ρ ≤ 0.80 at both N | ρ ≥ 0.90 at both N | ⏸️ inconclusive (see below) |
| H17 | Small primes are necessary: dropping p ≤ 3 removes the shortening | S = {p > 3}: ρ ≥ 0.90 at both N | ρ ≤ 0.80 at both N | ❌ |

Between the thresholds a hypothesis is inconclusive. Readout without criterion: onset P*, the
smallest P with ρ ≤ 0.80 at both N. Prior: Jan's local intuition predicts H16 and H17; the negative
mod-2/3 residue probes (section 6) make me expect H16 to fail.

### Results (run 3)

Output `data/run3-output.txt`, evaluation `scripts/evaluate3.wl` → `data/run34-evaluation.txt`.

| S | levels N = 60 / 100 | ρ at N = 60 | ρ at N = 100 | sign pattern N = 100 (k = 3, 4, …) |
|---|---|---|---|---|
| p ≤ 2 | 3 / 4 | 1.00 (not evaluable) | 1.00 | + |
| p ≤ 3 | 12 / 14 | 0.80 (4/5) | 1.00 (5/5) | +++ |
| p ≤ 5 | 26 / 34 | 1.00 | 1.14 | ++++++ |
| p ≤ 7 | 44 / 68 | 1.00 | 0.90 | +++++--- |
| p ≤ 13 | 68 / 135 | 0.82 | 0.77 | ++++++----- |
| all | 152 / 337 | 0.71 | 0.73 | ++++++------… |
| p > 2 | 113 / 239 | 0.68 | 0.68 | ++++------… |
| p > 3 | 53 / 107 | 0.68 | 0.68 | +++++++------… |

- **H15 ✅** (0.71, 0.73).
- **H16 ⏸️ inconclusive by the criterion** (the smallest evaluable P is 3: ρ = 0.80 and 1.00, lines of
  4–5 points). Outside the criterion the larger small-prime sets show no shortening either:
  P = 5 gives ρ = 1.00, 1.14 and P = 7 gives 1.00, 0.90. Small primes alone do not produce it.
- **H17 ❌.** Dropping 2 and 3 leaves the shortening intact: ρ = 0.68 at both N, the same as with
  all primes; dropping 2 alone also gives 0.68.
- Onset P* among {2, 3, 5, 7, 13}: none (p ≤ 13 gives 0.82, 0.77). The level count does not explain
  this: S = {p > 3} has fewer levels than S = {p ≤ 13} at N = 60 (53 vs 68) and is shortened, the
  other is not.

**Reading.** The shortening of the long lines is carried by the coordinates of the larger primes
(> 13 in this test), not by 2 and 3, in agreement with the negative residue probes (section 6) and
the uniform loss over kinds of q (section 7). Jan's local intuition, read as "a few small primes",
is not supported; what is left is the large-prime part of the Pratt structure.

## 10. Pre-registered run 4: the lattice-meet chart

**Extension to rationals (verified: integers ≤ 200, pairs in F_15).** For integers g is homogeneous,
g(cA, cB) = c g(A, B) (coordinates are ≥ 0 and min(e_c + u, e_c + v) = e_c + min(u, v)), so its
unique homogeneous extension to ℚ>0 is meet(a, b) = g(Da, Db)/D, the plain coordinatewise minimum
of the Signed coordinates (the lattice meet of ℚ>0 ≅ ⊕ℤ in the basis {p/(p−1)}; in multisets:
positive digits intersect, negative digits unite). Then a/meet ≥ 1, so meet ≤ min(a, b), and the
path (a, b) ↦ (a, b) − meet(a, b) on rationals is the integer path of (Da, Db) divided by D; it
always ends at (0, b − a). No sign extension is needed. Jan's g (same-sign minimum) differs for
rationals (a = 3/7: g = 6/7, meet = 2/7); both lines are kept.

**Run 4.** Points (a, meet(a, 1 − a)), a = k/q ∈ F_N, so meet · q = g(k, q − k) and Den meet | q
(exact counting, `lineHist`). Null C on the meet values, N = 60 (R = 100), N = 100 (R = 50), single
kernel (`scripts/run4.wl`). Same evaluable rule as section 9 (L0 ≤ 0.75 × levels).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H18 | The shortening of the longest generic line also holds in the meet chart | ρ ≤ 0.80 at both N | ρ ≥ 0.90 at both N | ⏸️ inconclusive |
| H19 | Same shape: one block of excess (short lines), one of deficit, crossover u* ∈ [0.25, 0.40] | at both N | sign pattern not of that shape, or u* outside, at either N | ❌ (N = 60 only) |

Prior: none; the meet chart puts all points below g = 1/2 and differs from Jan's g on most rationals.

### Results (run 4)

Output `data/run4-output.txt`; levels 256 (N = 60), 598 (N = 100).

| N | longest / L0 | ρ | k* | u* | sign pattern (k = 3, 4, …) |
|---|---|---|---|---|---|
| 60 | 14 / 17 | 0.82 | 6 | 0.35 | −++−−−−… |
| 100 | 20 / 28 | 0.71 | 10 | 0.36 | +++++++−−−… |

- **H18 ⏸️ inconclusive** (0.82 just above the threshold at N = 60, 0.71 at N = 100).
- **H19 ❌ by the criterion**, only because of the single minus at k = 3, N = 60; at N = 100 the
  shape and u* = 0.36 match Jan's chart. Qualitatively the meet chart behaves like Jan's g at
  N = 100; two values of N are not enough to say more.

## 11. sgcd versus gcd; pre-registered run 5: which large primes

**Deflation (verified integers ≤ 150, F_12).** sgcd(a, b) = T⁻¹(gcd(T a, T b)) with T = `SuperparticularAddress`: the meet is the ordinary gcd conjugated by the automorphism T, the gcd of the order a ≼ b ⟺ T(a) | T(b). Its lattice properties are inherited; the join is not closed on integers (join(5, 7) = 35/4); there is no Bézout or Euclid. Jan's same-sign g is not of this form on rationals (agrees with the meet on 118 of 2116 pairs in F_12). Paclet: `SuperparticularGCD`, `SuperparticularLCM` (commit 8595613).

**Theorem (integers, verified a, b ≤ 300).** gcd(a, b) divides sgcd(a, b), and sgcd(a, b) = gcd(a, b)
⟺ a | b or b | a. Proof: by homogeneity sgcd(a, b) = gcd · sgcd(a', b') with a', b' coprime; every
n ≥ 2 has a positive 2-coordinate (2 | n, or 2 | p − 1 for an odd prime p | n), so sgcd(a', b') ≥ 2
unless a' = 1 or b' = 1. (Jan's guess "sgcd = gcd ⟺ gcd > 1" fails both ways: (4, 6), (1, 5).)
Outside divisibility sgcd carries at least twice the gcd; for coprime a, b it records shared
structure of p − 1 of different primes, e.g. sgcd(7, 30) = 6.

**Lemma (primes above N/2 are inert).** For a = k/q ∈ F_N and a prime p > N/2: no p' ≤ N has
p | p' − 1 (that needs p' − 1 ≥ 2p > N, as p + 1 is not prime), so e_p(k/q) = v_p(k) − v_p(q); p cannot
divide both k and q − k. The common part at p, for Jan's g and for the meet alike, is
((p − 1)/p)^{v_p(q)} when p | q and 1 otherwise: constant on each denominator class, invisible to null C.
So the shortening must come from primes p ≤ N/2 with partners p' ≡ 1 (mod p), p' ≤ N (first layer:
p' = 2p + 1).

**Run 5** (`scripts/run5.wl`, same pipeline as run 3): S_c = {p > c N}, c ∈ {1/8, 1/6, 1/4, 1/3, 1/2},
N = 60 (R = 100), N = 100 (R = 50); readout ρ, evaluable rule as in section 9.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H20 | Lemma check: c = 1/2 leaves actual and null identical | ρ = 1 and identical histograms (actual = every replicate) at both N | any difference | ✅ |
| H21 | Primes above N/8 still carry the shortening | c = 1/8: ρ ≤ 0.80 at both N (if evaluable) | ρ ≥ 0.90 at both N | ❌ |
| H22 | It is gone by N/3 (only the 2p + 1 layer is left there) | c = 1/3: ρ ≥ 0.90 at both N, or not evaluable for lack of levels | ρ ≤ 0.80 at both N | ✅ only through "not evaluable" |

Readout without criterion: the largest c with ρ ≤ 0.80 at both N (the scale of the carrying primes).

### Results (run 5)

Output `data/run5-output.txt`, evaluation `scripts/evaluate5.wl` → `data/run5-evaluation.txt`.

| c (S = {p > cN}) | primes kept, N = 60 / 100 | levels | ρ N = 60 | ρ N = 100 |
|---|---|---|---|---|
| 1/8 | ≥ 11 / ≥ 13 | 23 / 31 | 0.93 | 0.95 |
| 1/6 | ≥ 11 / ≥ 17 | 23 / 26 | 0.93 | 0.95 (not evaluable) |
| 1/4 | ≥ 17 / ≥ 29 | 14 / 20 | 0.92 (n. e.) | 0.94 (n. e.) |
| 1/3 | ≥ 23 / ≥ 37 | 12 / 16 | 0.91 (n. e.) | 1.00 (n. e.) |
| 1/2 | ≥ 31 / ≥ 53 | 8 / 11 | 1.00 | 1.00 |

- **H20 ✅.** At c = 1/2 the actual histogram equals every null replicate, at both N (lemma and code agree).
- **H21 ❌.** Primes above N/8 alone give ρ = 0.93, 0.95: almost no shortening.
- **H22 ✅ only through the clause "not evaluable"** (12 and 16 levels): uninformative.
- Readout: no c with ρ ≤ 0.80.

**Combined with run 3.** S = {p > 3}: ρ = 0.68 (full effect); S = {p ≤ 7}: 1.00, 0.90 (none);
S = {p ≤ 13}: 0.82, 0.77 (partial); S = {p > N/8}: 0.93, 0.95 (almost none). Neither the band
5 ≤ p ≤ 13 nor the primes above N/8 carry the shortening alone; together (p > 3) they carry all of
it. The effect is not additive over primes: it comes from the combination, plausibly the chains
p | p' − 1 linking 5, 7, 11, 13 to the larger primes p' ≡ 1 (mod p) of the range — this is the
"global" reading made concrete, not yet tested.

**Caveat.** With few levels the length of a generic line is capped; at c = 1/8 L0 is 0.65–0.71 of
the level count (inside the pre-set rule, but close), so part of ρ ≈ 0.93 may be the cap. Run 3's
p ≤ 7 (L0/levels ≈ 0.15–0.18, ρ = 1.00, 0.90) shows that few-level variants can be unshortened
without the cap, so the cap is not the whole story.

## 12. Pre-registered run 6: removing single primes from {p > 3}

`scripts/run6.wl`: S ∈ {p > 3} (control), {p > 3} \ {p0} for p0 = 5, 7, 11, 13, and {p > 13}
(all four removed); N = 60 (R = 100), N = 100 (R = 50); readout ρ. Cap rule: ρ of two variants is
compared only if L0/levels ≤ 0.5 for both (the removals keep ≈ 50–100 levels, far from the cap).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H25 | Control: {p > 3} reproduces run 3 | ρ ∈ [0.60, 0.75] at both N | otherwise | ✅ |
| H23 | One prime's chains carry it | for some p0: ρ ≥ 0.85 at both N, while the other three removals stay ≤ 0.75 | no p0 reaches 0.85 at both N | ⏸️ inconclusive |
| H24 | Distributed: no single prime is essential | all four removals ρ ≤ 0.78 at both N | some removal ρ ≥ 0.85 at both N | ❌ |

Prior: H24 more likely (2 and 3 divide most p − 1 yet carry nothing, so frequency in p − 1 alone
does not decide); if H23 holds, 5 is my guess. {p > 13} is the cumulative check (expected ≈ run 5's
p > N/8, i.e. ρ ≈ 0.9).

### Results (run 6)

Output `data/run6-output.txt`, evaluation `scripts/evaluate6.wl` → `data/run6-evaluation.txt`.

| S | levels N = 60 / 100 | L0/levels | ρ N = 60 | ρ N = 100 |
|---|---|---|---|---|
| p > 3 | 53 / 107 | 0.36 / 0.29 | 0.68 | 0.68 |
| p > 3 without 5 | 31 / 62 | **0.55** / 0.44 | 0.88 | **0.93** |
| p > 3 without 7 | 41 / 72 | 0.39 / 0.36 | 0.75 | 0.77 |
| p > 3 without 11 | 43 / 87 | 0.40 / 0.31 | 0.82 | **0.85** |
| p > 3 without 13 | 50 / 95 | 0.36 / 0.29 | 0.67 | 0.68 |
| p > 13 | 14 / 26 | 0.93 / 0.81 | 0.92 (n. e.) | 0.95 (n. e.) |

- **H25 ✅.**
- **H23 ⏸️.** Removing 5 alone undoes most of the shortening (0.93 at N = 100, admissible by the cap
  rule; 0.88 at N = 60, where L0/levels = 0.55 exceeds the rule's 0.5), but the other removals do not
  all stay ≤ 0.75 (11 gives 0.82, 0.85; 7 gives 0.75, 0.77).
- **H24 ❌.** Not distributed evenly: 5 matters most, 11 next, 7 a little, 13 not at all.

**Post-hoc (not pre-registered).** The two primes that matter, 5 and 11, are consecutive in the
Cunningham chain 2, 5, 11, 23, 47 (each p' = 2p + 1); 7 and 13 are not in it. Counting partners
p' ≡ 1 (mod p) below 100 does not separate them (7 and 11 both have three). Candidate test: remove
23, remove {5, 11} together, and compare with removing a prime of equal partner count outside the
chain. Speculative.

## 13. Pre-registered run 7: all subsets of {5, 7, 11, 13, 23}

`scripts/run7.wl`: S = {p > 3} \ X for all 32 subsets X of {5, 7, 11, 13, 23}; N = 60 (R = 80),
N = 100 (R = 40); readout ρ(X), Δ(X) = ρ(X) − ρ(∅). Cap rule as in section 12 (compare only if
L0/levels ≤ 0.5 for both). All subsets of the primes 5 … N/2 would be 2^13 variants at N = 100.

Competing post-hoc readings from run 6: (a) the Cunningham chain 2, 5, 11, 23, 47 carries the
shortening; (b) the number of partners p' ≡ 1 (mod p), p' ≤ N decides (23 has one partner, 47,
below 100; 5 has five).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H26 | Chain: 23 matters at least as much as 7 | ρ({23}) ≥ ρ({7}) at both N | ρ({23}) < ρ({7}) − 0.03 at both N | ⏸️ inconclusive |
| H27 | The chain acts as a unit: removing 5 and 11 together adds less than the sum | Δ({5, 11}) < Δ({5}) + Δ({11}) − 0.05 at both N (admissible) | Δ({5, 11}) ≥ Δ({5}) + Δ({11}) − 0.02 at both N | ⏸️ not evaluable (cap rule) |
| H28 | Removing all five leaves no shortening | ρ({5, 7, 11, 13, 23}) ≥ 0.90 at both N (admissible) | ≤ 0.80 at both N | ⏸️ not evaluable (cap rule) |

Readout without criterion: a least-squares fit of Δ(X) with main effects and pairwise interactions
(R² of the additive part), per N.

### Results (run 7)

Output `data/run7-output.txt`, evaluation `scripts/evaluate7.wl` → `data/run7-evaluation.txt`.

Single removals, Δ = ρ(X) − ρ(∅) (ρ(∅) = 0.65, 0.70):

| X | Δ at N = 60 | Δ at N = 100 |
|---|---|---|
| {5} | 0.23 (n. a.) | 0.23 |
| {7} | 0.06 | 0.07 |
| {11} | 0.17 | 0.12 |
| {13} | 0.02 | −0.02 |
| {23} | 0.13 | 0.06 |

Fit of Δ over all 32 subsets: additive R² = 0.70 (N = 60), 0.83 (N = 100); with pairwise terms 0.98
both. Main effects at N = 100: 5: 0.13, 7: 0.04, 11: 0.05, 13: −0.01, 23: 0.02. The largest
interaction is 5 × 11 (−0.17, −0.10); 5 × 23 and 11 × 23 are −0.05/−0.03 and −0.05/−0.02.

- **H26 ⏸️.** 23 matters about as much as 7 (ρ(23) − ρ(7) = +0.07, −0.01): neither the chain
  reading (23 important) nor the partner-count reading (23 unimportant) is supported.
- **H27, H28 ⏸️ not evaluable**: every subset containing 5 together with another prime fails the
  cap rule at one N at least.
- **Ceiling confound.** ρ cannot go much above 1, so Δ ≤ about 0.3; Δ({5}) = 0.23 is already near
  the ceiling, so every interaction with 5 is subadditive whatever the mechanism. The negative
  5 × 11 term therefore says nothing about a chain unit.

**Reading.** 5 is necessary (removing it alone undoes most of the shortening); 7, 11, 23 have
smaller, similar effects; 13 none. Neither chain membership nor partner count explains the order.
The natural next question is sufficiency: does 5 together with the large primes restore the
shortening (run 8)?

## 14. Notes on SuperparticularGCD / LCM (exploratory, not pre-registered)

**Median.** gcd · lcm = product holds for two arguments only (min + max = sum). For three, in each
coordinate max + min − sum = −median, so

  SuperparticularLCM[a, b, c] · SuperparticularGCD[a, b, c] / (a b c) = 1 / med(a, b, c),
  med = ∏ (p/(p−1))^{median of e_p} = (a∧b) ∨ (b∧c) ∨ (c∧a) = (a∨b) ∧ (b∨c) ∧ (c∨a),

the median of the distributive lattice (verified on 300 random rational triples). Equivalently
lcm(a, b, c) = abc · gcd(a, b, c) / (gcd(a, b) gcd(b, c) gcd(c, a)), inclusion–exclusion, which holds for
GCD/LCM as well. The median of integers need not be an integer: med(2, 3, 5) = 2, med(7, 17, 31) = 24,
med(3, 5, 15) = 15/2 (coordinates of 2: 1, 2, 3; of 3: 1, 0, 1; of 5: 0, 1, 1).

**Jan's plot: Tally of SuperparticularGCD over pairs of primes.** Up to Prime[512], 15 of the 17
record minima of the count (count below that of every smaller value) are primes (exceptions 4 and
68). Lemma (checked for v = 3 … 109): for an odd prime v, sgcd(p, q) = v only if one of p, q is v
itself and v lies in the Pratt tree of the other; if neither is v, each tree reaches v through some
p' − 1 = v m with m even, which adds a 2, so sgcd ≥ 2v. Hence count(v) = #{q : v in the Pratt tree of q},
≈ π(X)/(v − 1) for large v (primes q ≡ 1 mod v; fitted slope −1.04 in log–log) and larger for small v
(deeper chains: 461 against 256 for v = 3). Composite values need a shared subtree on both sides,
cheap when smooth, so they sit higher; prime powers (mostly 2^k) sit well above the trend. The
count falls with the size of the largest prime factor of v (correlation −0.6 of the residual).
Expected once the lemma is seen; a picture of Pratt-tree incidence. Literature on Pratt trees
(I recall Ford–Konyagin–Luca, around 2010) not checked.

## 15. Pre-registered run 8: is 5 together with the large primes sufficient?

`scripts/run8.wl`: S = {p > 13} ∪ A for A ∈ {∅, {5}, {7}, {11}, {13}, {5, 7}, {5, 11}}, and the
full S = {p > 3} as control; N = 60 (R = 80), 100 (R = 40), 140 (R = 30, three kernels for memory).
N = 140 is added because {p > 13} alone has few levels (14, 26 at N = 60, 100) and fails the cap rule
(L0/levels ≤ 0.5). A comparison counts only at N where both variants are admissible.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H29 | 5 with the large primes suffices | ρ({5} ∪ L) ≤ 0.80 at every admissible N, with ≥ 2 admissible N | ρ({5} ∪ L) ≥ 0.90 at ≥ 2 admissible N | ⏸️ inconclusive (partial) |
| H30 | 5 is special: 7, 11 or 13 with the large primes do less | each of ρ({7} ∪ L), ρ({11} ∪ L), ρ({13} ∪ L) ≥ ρ({5} ∪ L) + 0.08 wherever both are admissible (≥ 2 N) | some of them ≤ ρ({5} ∪ L) + 0.02 at ≥ 2 such N | ⏸️ not evaluable (one admissible N) |

(L = {p > 13}.) Prior: run 7 makes 5 necessary; sufficiency is open. Run 5 had {p > N/8}: 0.93, 0.95
and run 3 {p ≤ 13}: 0.82, 0.77.

### Results (run 8)

Output `data/run8-output.txt`, evaluation `scripts/evaluate8.wl` → `data/run8-evaluation.txt`
(L = {p > 13}; n. a. = not admissible).

| S | ρ N = 60 | ρ N = 100 | ρ N = 140 |
|---|---|---|---|
| L | 0.92 (n. a.) | 0.95 (n. a.) | 0.95 (n. a.) |
| {5} ∪ L | 0.92 | 0.86 | 0.84 |
| {7} ∪ L | 0.87 (n. a.) | 0.91 (n. a.) | 0.87 |
| {11} ∪ L | 0.93 (n. a.) | 0.95 (n. a.) | 0.94 |
| {13} ∪ L | 0.93 (n. a.) | 0.95 (n. a.) | 0.94 (n. a.) |
| {5, 7} ∪ L | 0.81 | 0.80 | 0.86 |
| {5, 11} ∪ L | 0.80 | 0.80 | 0.86 |
| {p > 3} | 0.68 | 0.68 | 0.72 |

- **H29 ⏸️.** 5 with the large primes gives part of the shortening (0.84–0.92), not all of it.
- **H30 ⏸️ not evaluable** (7 and 11 admissible only at N = 140, where 7: 0.87, 11: 0.94 against 5: 0.84).
- Even {5, 7} ∪ L and {5, 11} ∪ L stay at 0.80–0.86, against 0.68–0.72 for all p > 3.

**Reading.** 5 is necessary (run 7) but not sufficient, even with one more small prime: the effect
is collective (scenario B2 of the plan). **Post-hoc dose–response (not pre-registered):** over all
admissible variants of runs 3, 6, 7, 8 (31 at N = 60, 36 at N = 100), ρ falls with the summed
within-class variance ΣV of the kept coordinates p ≥ 5 (V from section 16): Spearman −0.70 (N = 60),
−0.91 (N = 100); binned means at N = 100: ρ = 0.95, 0.84, 0.78, 0.70 from the lowest to the highest
quartile of ΣV. 2 and 3 are left out of ΣV by choice (they are known not to matter), so this needs an
out-of-sample test (run 9).

## 16. Pre-registered probe 3: within-class variability of the common coordinates

Null C permutes g only inside a denominator class, so only how g varies with k at fixed q can
matter; in the meet chart that part is exactly sgcd(k, q − k)/q. Probe: for each prime p, the
same-sign common coordinate c_p(k/q) of a and 1 − a (Jan's g); V_p = class-size weighted mean of
its variance within classes; W_p = V_p · log²(p/(p − 1)) (its weight in log g). N = 60, 100,
p ∈ {2, …, 23}; compared with the single-removal effects Δ of run 7 at N = 100
(5: 0.23, 11: 0.12, 7: 0.07, 23: 0.06, 13: −0.02) and with runs 3, 5 (removing 2 or 3: no effect).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H31 | Within-class variability ranks the primes as their effect | Spearman(V, Δ) ≥ 0.9 over {5, 7, 11, 13, 23} at N = 100 (primary; W secondary) | Spearman(V, Δ) ≤ 0.3 | ⏸️ inconclusive (0.8) |
| H32 | Variability alone explains it, also for 2 and 3 | V_2 < V_5 and V_3 < V_5 at both N | V_2 > V_5 or V_3 > V_5 at both N | ❌ |

Prior: I expect H32 to fail (the 2- and 3-coordinates vary a lot), which would mean variability
is necessary at most, not the explanation.

### Results (probe 3)

Output `data/probe3-output.txt`.

| p | 2 | 3 | 5 | 7 | 11 | 13 | 17 | 19 | 23 |
|---|---|---|---|---|---|---|---|---|---|
| V_p, N = 60 | 0.153 | 0.291 | 0.146 | 0.050 | 0.031 | 0.006 | 0 | 0 | 0.003 |
| V_p, N = 100 | 0.162 | 0.315 | 0.175 | 0.062 | 0.048 | 0.010 | 0 | 0 | 0.005 |

- **H31 ⏸️** (Spearman 0.8 for V and for W). Order by V: 5 > 7 > 11 > 13 > 23; by effect: 5 > 11 > 7 >
  23 > 13. 5 is first in both; 13 and 23, with almost no within-class variation, have small effects.
- **H32 ❌.** V_3 > V_5 at both N (and V_2 ≈ V_5): the 2- and 3-coordinates vary at least as much as
  the 5-coordinate inside the classes, yet removing them changes nothing. Variability is at most
  necessary, not the explanation.
- 17 and 19 have V = 0 for N ≤ 100: no prime p' ≡ 1 (mod 17 or 19) below 100, so their common
  coordinate is constant on classes (the argument of the section 11 lemma); 13 (partners 53, 79)
  and 23 (partner 47) vary very little.

**Reading.** Among p ≥ 5, a prime can matter only if its common coordinate varies inside classes,
which needs partners p' ≡ 1 (mod p) in range; 5 has the most variation and the largest effect.
Why 2 and 3, which vary as much, contribute nothing is the open point: their factors 2 and 3/2
(steps of log g by log 2, log 3/2) may line up with the lattice instead of breaking it (speculative).

## 17. Pre-registered run 9: out-of-sample test of the dose–response

`scripts/run9.wl`: N = 80 (not used in the post-hoc fit), R = 60; removed sets X: ∅, the whole pool
{5, 7, 11, 13, 17, 19, 23, 29, 31, 37} (primes 5 … N/2) and 24 random subsets (seed 20261126, fixed in
the script); S = {p > 3} \ X. Predictor ΣV = summed within-class variance of the kept coordinates
p ≥ 5, computed at N = 80 before the runs. Only admissible variants (L0/levels ≤ 0.5) count.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H33 | ρ falls with ΣV out of sample | Spearman(ρ, ΣV) ≤ −0.7 over ≥ 12 admissible variants | Spearman ≥ −0.3, or < 12 admissible | ✅ |
| H34 | ΣV is not a proxy for the level count (added while run 9 was running, before its results were read) | partial corr(ρ, ΣV \| log levels) ≤ −0.4 over the admissible variants | partial corr ≥ −0.1 | ⏸️ inconclusive (−0.16) |

Prior: the in-sample values were −0.70 (N = 60) and −0.91 (N = 100).
For H34, post hoc on runs 3, 6–8: ΣV and log levels correlate 0.85 / 0.82; partial corr(ρ, ΣV | log levels) = −0.09 (N = 60), −0.57 (N = 100); partial corr(ρ, log levels | ΣV) = −0.27, −0.19.

### Results (run 9)

Output `data/run9-output.txt`, evaluation `scripts/evaluate9.wl` → `data/run9-evaluation.txt`.
V at N = 80: 5: 0.164, 7: 0.056, 11: 0.039, 13: 0.012, 23: 0.004, 29: 0.002, 17, 19, 31, 37: 0.

- **H33 ✅.** Spearman(ρ, ΣV) = −0.91 over the 14 admissible variants (−0.91 over all 23).
- **H34 ⏸️.** Among the admissible variants ΣV and log levels correlate 0.96, so they cannot be
  separated (partial correlations −0.16 for ΣV, −0.30 for levels).
- Removing primes with V = 0 changes nothing: X = {17}, {37}: ρ = 0.64 against 0.65 for X = ∅.
  Keeping 5 alone of the pool (X = {7, …, 37}): ρ = 1.00.

**Reading.** The dose–response predicts out of sample, but removal cannot tell variability from
the number of levels: removing a coordinate lowers both. A coordinate shuffle (permute one prime's
common coordinate inside classes, keep the rest) keeps that coordinate's distribution and roughly
the level count and destroys only its arrangement in k — run 10.

## 18. Pre-registered run 10: shuffling single coordinates inside classes

`scripts/run10.wl`: for a set of primes P, permute the common coordinates (c_p)_{p ∈ P} among the
a < 1/2 of each denominator class (mirrored to 1 − a), keep all other coordinates: the multiset of each
shuffled coordinate per class is unchanged (checked), the level count stays close. ρ' = longest generic
line of the shuffled set / L0 of null C applied to that set, mean over 4 draws. P ∈ {∅, {2}, {3},
{2, 3}, {5}, {7}, {11}, all p ≥ 5}; N = 60 (R = 40 per draw), N = 100 (R = 20 per draw). ρ0 = ρ'(∅).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H35 | The arrangement of the 5-coordinate matters | ρ'({5}) − ρ0 ≥ 0.10 at both N | ≤ 0.03 at both N | ✅ |
| H36 | The arrangement of the 2- and 3-coordinates is neutral | \|ρ'({2, 3}) − ρ0\| ≤ 0.05 at both N | ≥ 0.10 at both N | ❌ |
| H37 | The whole effect lives in the arrangement of p ≥ 5 | ρ'(p ≥ 5) ≥ 0.90 at both N | ≤ 0.80 at both N | ⏸️ inconclusive (0.87, 0.86) |

Prior: all three likely after runs 3–9; a failure of H36 would mean removal and shuffling disagree
about 2 and 3.

### Results (run 10)

Output `data/run10-output.txt` (mean of 4 draws; levels stay within 10 % of the unshuffled set).

| shuffled P | ρ' N = 60 | ρ' N = 100 | V_p (N = 100) |
|---|---|---|---|
| ∅ | 0.69 | 0.70 | |
| {2} | 0.80 | 0.78 | 0.16 |
| {3} | 0.85 | 0.77 | 0.32 |
| {2, 3} | 0.88 | 0.81 | |
| {5} | 0.86 | 0.80 | 0.18 |
| {7} | 0.75 | 0.72 | 0.06 |
| {11} | 0.72 | 0.75 | 0.05 |
| all p ≥ 5 | 0.87 | 0.86 | |

- **H35 ✅** (+0.17, +0.10).
- **H36 ❌.** Shuffling 2 and 3 lengthens the lines as much as shuffling 5 (+0.19, +0.11), although
  removing them changes nothing (run 3). Removal and shuffling disagree about 2 and 3.
- **H37 ⏸️** (0.87, 0.86): shuffling all p ≥ 5 gives most, not all, of the null's behaviour.
- The increase from shuffling one coordinate grows with its within-class variance V_p.

**Reading (post-hoc).** Present-and-arranged-by-k (actual), absent (removal) and present-but-random
(shuffle) are three different states. For 2 and 3 the first two give the same ρ, the third a much
larger one: the 2- and 3-coordinates do not shorten the lines by themselves, but random ones mask
the shortening that the others produce, and arranged ones do not. A natural explanation: the
2-coordinate is fed by the same primes as the others (a partner p' ≡ 1 mod 5 also adds 2's through
p' − 1), so the arranged 2-part is largely a function of the p ≥ 5 structure, while a shuffled one is
independent noise. Testable by a conditional shuffle (run 11): permute (c_2, c_3) only among points of
a class with the same p ≥ 5 coordinates, against a size-matched random shuffle.

## 19. Pre-registered run 11: conditional shuffle of the 2- and 3-coordinates

`scripts/run11.wl`: P = {2, 3}. "conditional": permute (c_2, c_3) only among points of a class whose
other common coordinates (all p ≥ 5) are equal; "matched": permute inside random groups of the same
sizes; "uncond": as in run 10; "none": control. 6 draws, N = 60 (R = 40), N = 100 (R = 20).
Design check (before the run): 95 % (N = 60) and 96 % (N = 100) of the points lie in strata of size
≥ 2, and 90 %, 93 % in strata whose (c_2, c_3) differ, so the conditional shuffle moves most points.
Δ = ρ' − ρ'(none).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H38 | 2 and 3 matter only through their dependence on the p ≥ 5 structure | Δ(conditional) ≤ 0.5 Δ(matched) at both N | Δ(conditional) ≥ 0.8 Δ(matched) at both N | ❌ |

Caveat fixed in advance: if most points have no common coordinate p ≥ 5 at all, their strata are
large and the conditional shuffle is close to an unconditional one; the script prints that share,
and a failure of H38 is then read as "not testable this way" rather than as evidence against the
explanation.

### Results (run 11)

Output `data/run11-output.txt` (6 draws). Share of a < 1/2 with some common coordinate p ≥ 5: 0.86
(N = 60), 0.89 (N = 100), so the caveat does not apply.

| shuffle of (c_2, c_3) | ρ' N = 60 | Δ | ρ' N = 100 | Δ |
|---|---|---|---|---|
| none | 0.69 | | 0.71 | |
| unconditional | 0.87 | 0.18 | 0.78 | 0.07 |
| conditional (same p ≥ 5 coordinates) | 0.89 | 0.20 | 0.77 | 0.06 |
| size-matched random groups | 0.86 | 0.17 | 0.78 | 0.07 |

- **H38 ❌.** Keeping the p ≥ 5 coordinates fixed does not protect: the conditional shuffle lengthens
  the lines as much as the unconditional and the size-matched one.
- The conditional shuffle keeps every class's multiset of g values exactly (levels 152, 337 in every
  draw): swapping (c_2, c_3) between points with equal p ≥ 5 coordinates swaps their g. It is a
  restricted null C, permuting g only among points with the same p ≥ 5 part, and already behaves like
  the full null.

**Reading.** The explanation of run 10 ("2 and 3 matter only through their dependence on p ≥ 5") is
falsified. What survives every test so far is a property of the arrangement k ↦ g(k/q) itself:
any random reassignment inside classes, even one restricted to points with the same p ≥ 5 part,
lengthens the longest generic lines, by an amount growing with how much variation it moves. Removal
experiments measure something else (a removed coordinate collapses points onto common levels).
Candidate mechanism (speculative, testable): g depends on k through arithmetic data (valuations,
residues) that are far from affine along progressions of k, while a random assignment can be affine
on many points by chance; a null that keeps k mod m would then lose its advantage as m grows (run 12).

## 20. Pre-registered run 12: does the arrangement live in the residues of k?

`scripts/run12.wl`: null C_m permutes g only among a = k/q < 1/2 with equal q and equal k mod m
(C_1 = null C); its control permutes inside random groups of the same sizes ("matched"), because any
restriction makes the null closer to the identity. m ∈ {1, 2, 4, 6, 12, 30}; N = 60 (R = 80), 100
(R = 40); ρ(null) = longest actual / median longest under that null.

If the line avoidance comes from g depending on k through residues/valuations (far from affine
along progressions), a null that keeps k mod m keeps part of that structure and its lines should be
shorter than those of the size-matched null: ρ(C_m) > ρ(matched_m).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H39 | Residues of k carry the arrangement | ρ(C_m) − ρ(matched_m) ≥ 0.08 at both N for at least two of m = 4, 6, 12 | ≤ 0.02 at both N for all of m = 4, 6, 12 | ⏸️ by the letter (one cell +0.03); no effect in substance |

Prior: uncertain; Jan's local intuition (now about k, not about primes) predicts H39.

### Results (run 12)

Output `data/run12-output.txt`. ρ against the null that keeps k mod m (residue) and against
size-matched random groups (matched):

| m | N = 60 residue | matched | N = 100 residue | matched |
|---|---|---|---|---|
| 1 | 0.71 | 0.71 | 0.72 | 0.70 |
| 2 | 0.71 | 0.71 | 0.68 | 0.70 |
| 4 | 0.75 | 0.75 | 0.76 | 0.76 |
| 6 | 0.75 | 0.80 | 0.76 | 0.76 |
| 12 | 0.86 | 0.86 | 0.86 | 0.83 |
| 30 | 1.00 | 1.00 | 0.95 | 0.95 |

- **H39 ⏸️ by the letter** (residue − matched = +0.03 at m = 12, N = 100, just above the 0.02
  falsification bound), **no effect in substance**: the differences are 0 ± 0.05 in every cell. The
  rise of ρ with m is entirely the shrinking of the groups (the matched control rises the same way).

**Reading.** The line-avoiding arrangement is not carried by residues of k modulo small m. This
fits the earlier findings: the coordinates that matter (p ≥ 5) depend on k through divisibility by
partner primes p' ≡ 1 (mod p) of size 11 … N, i.e. through residues modulo large primes, which a
small-modulus null cannot keep without fixing g almost completely. The mechanism remains open.

## 21. Symbolic: the two charts as lattice polynomials, and a coprime-pair parametrisation

No new experiments; each statement below was checked once against data only to try to refute it
(`scripts/check-unification.wl`, `check-median-integrality.wl`, `check-coprime-parametrisation.wl`).
Notation: ∧, ∨ = SuperparticularGCD / LCM (coordinatewise min / max), med = SuperparticularMedian,
T = SuperparticularAddress, b = 1 − a, and for a = k/q also b = q − k as an integer.

**Theorem 1 (both charts are lattice polynomials in (a, 1 − a, 1)).** Jan's g(a) = med(a, 1 − a, 1) and the
meet m(a) = a ∧ (1 − a). For a = k/q, by homogeneity, g = med(k, q − k, q)/q and m = (k ∧ (q − k))/q =
sgcd(k, q − k)/q. Consequently m ≼ g (so m ≤ g).
*Proof.* The coordinates of 1 are 0, and median(u, v, 0) is the same-sign minimum of u and v (both
positive: min; both negative: max, i.e. the one nearer 0; mixed or zero: 0) — exactly Jan's rule.
Median of three ≥ min of two, coordinatewise. ∎ (Checked on F_120.)
This withdraws my objection 6 of the gcd discussion: Jan's g is a principled lattice operation, the
median of a, 1 − a and 1; the meet is the other natural choice.

**Integrality (refuted).** med(k, q − k, q) is not always an integer: first case (65, 93, 158), 19 of the
24338 coprime triples with q ≤ 400. Pairwise coprime triples without k + b = q fail at the same rate
(7 of 8753 below 60, e.g. med(3, 5, 31) = 15/2), so the additive relation does not enter. Hence
Den g | Den a fails from q = 158 (see section 2). The meet is always integral (section 11).

**Theorem 2 (coprime-pair parametrisation).** The map a ↦ (X, Y) = (T(a/m), T((1 − a)/m)), m = a ∧ (1 − a),
is a bijection from ℚ ∩ (0, 1) onto the coprime pairs of positive integers, with inverse
a = T⁻¹X / (T⁻¹X + T⁻¹Y), and m(a) = 1/(T⁻¹X + T⁻¹Y). Example: 3/7 ↔ (3, 2); 1/2 ↔ (1, 1).
*Proof.* x = a/m and y = b/m have coordinates e(a) − min(e(a), e(b)) and e(b) − min(e(a), e(b)): nonnegative,
and in each coordinate one of them is 0. So X = T(x), Y = T(y) are positive integers with disjoint prime
supports, coprime. Conversely, coprime X, Y give x = T⁻¹X, y = T⁻¹Y ≽ 1 with x ∧ y = T⁻¹(gcd(X, Y)) = 1;
put a = x/(x + y); by homogeneity a ∧ (1 − a) = (x ∧ y)/(x + y) = 1/(x + y), so a/m = x. ∎ (Round trips
checked on F_80 and on coprime X, Y ≤ 60.)
With T replaced by the identity this is the classical parametrisation a = X/(X + Y) with
gcd(a, 1 − a) = 1/(X + Y): **the meet chart is the classical coprime-pair picture read through T.**

**Theorem 3 (Jan's g over the meet).** g/m = med(x, y, x + y), and T(g/m) = gcd(numerator of T(x + y), X·Y).
*Proof.* Coordinatewise min(x_r, y_r) = 0, so median(x_r, y_r, (x + y)_r) clamps (x + y)_r to
[0, max(x_r, y_r)]; under T, max ↔ the exponent in XY (X, Y coprime), clamping below at 0 ↔ numerator. ∎
(Checked on F_80.) So Jan's g carries one extra, explicitly mixed term: how much of the Pratt
structure of the *sum* x + y = 1/m is shared with the *product* XY. The meet carries no sum at all.

**Collinearity, formalised.** In the (x, y) chart (projective, section 2) a line not through the
origin is αx + βy = 1. In the meet chart its points are the coprime pairs (X, Y) with

  α · T⁻¹(X) + β · T⁻¹(Y) = 1,

within the Farey range (Den a ≤ N). Structured lines: β = 0 (X fixed, any coprime Y), α = 0 (Y fixed),
α = β (T⁻¹X + T⁻¹Y fixed, i.e. m fixed). Generic lines: α, β ≠ 0, α ≠ β — a genuine linear equation in
the T⁻¹-images. Classically (T = id) a generic line αX + βY = 1 carries a whole arithmetic progression of
coprime solutions (Bézout), so its length grows like N. Here T⁻¹ is multiplicative and not additive,
and the observed shortening is the statement that α T⁻¹X + β T⁻¹Y = 1 has fewer solutions than the
same values permuted inside denominator classes. In Jan's chart the equation is
α T⁻¹(X)/μ + β T⁻¹(Y)/μ = 1 with μ = med(x, y, x + y), which already contains the sum.

**What this does and does not settle.** It removes all arbitrariness from the definitions (both
charts are lattice polynomials) and turns the collinearity question into a precise mixed
additive–multiplicative problem about coprime pairs: solutions of a fixed linear equation after
applying T⁻¹ to each coordinate. It does not explain the shortening; a proof would need some
control of how T⁻¹ moves arithmetic progressions, which I do not have. The S-unit analogy fails as
a tool: x, y range over all of {T⁻¹X}, which is not finitely generated, so no finiteness theorem applies.

## 22. What replaces Bézout: Dickson rays (symbolic) and pre-registered probe 4

**Reduction (proved).** f is injective, so on a line α f(X) + β f(Y) = 1 each X has at most one partner:
the line's length is the number of X in range for which T((1 − α f(X))/β) is an integer coprime to X.

**Proposition (Dickson rays, proved).** f is completely multiplicative, so f(X₀u) − f(X₀) = f(X₀)(f(u) − 1),
and for primes f(p) − 1 = 1/(p − 1). Hence for any coprime (X₀, Y₀) and rational r > 0 all points (X₀p, Y₀q)
with p, q prime, q − 1 = r(p − 1) (and coprimality) lie on one line through (f(X₀), f(Y₀)) in the (x, y)
chart: (x − x₀)/(y − y₀) = (x₀/y₀)(q − 1)/(p − 1). More generally (X₀u, Y₀v) with (f(u) − 1)/(f(v) − 1) fixed.
Classically (f = id) a line carries an arithmetic progression of solutions (Bézout), ~N points. Here the
moves along a line are prime constellations (p, r(p − 1) + 1): their infinitude is Dickson's conjecture
(open already for r = 2, i.e. p and 2p − 1), and the Hardy–Littlewood heuristic gives ~C N/log² N of
them in range, sublinear. Consistent (not decisive) with longest/N = 0.25, 0.20, 0.19, 0.19, 0.175, 0.18
for N = 40 … 140 (Jan's chart, run 2).

**Probe 4** (`scripts/probe4.wl`, one run). Meet chart, N = 100, the 20 longest generic lines (≥ 6 points).
A point (X_j, Y_j) of a line is a *Dickson descendant* if some other point (X_i, Y_i) of the same line has
X_j/X_i and Y_j/Y_i both prime.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H40 | The long lines are made of Dickson rays | ≥ 50 % of the points on the top-20 lines are Dickson descendants | < 20 % | ❌ |

### Results (probe 4)

Output `data/probe4-output.txt`. Only 7 % of the points on the 20 longest generic lines are Dickson
descendants (two mirror lines with 8 of 20, one pair with 4 of 18, the other 16 lines none).

- **H40 ❌**: the long lines are not, in general, prime rays.
- The longest line (20 points) does contain one: it passes through (X, Y) = (1, 1) (a = 1/2) and carries
  (7, 3), (13, 5), (19, 7), (31, 11), (37, 13), the prime pairs with p − 1 = 3(q − 1), i.e. the ray r = 1/3;
  the rest of it are composite solutions of the same equation 3 f(X) − f(Y) = 2, e.g. (3, 10), (5, 21).

**Reading.** The Bézout replacement exists and supplies the longest line, but most long lines carry
other, non-prime structure. Lines through (1, 1) are the equations c(f(X) − 1) = f(Y) − 1; on primes,
1/(f(p) − 1) = p − 1, so their prime solutions are exactly linear relations between p − 1 and q − 1.

## 23. The pencil through a = 1/2 (symbolic) and pre-registered probe 5: growth

**Pencil (proved).** In the meet chart the point a = 1/2 is (1/2, 1/2), i.e. (X, Y) = (1, 1). The line
through it and (k/q, m(k/q)) has slope

  s = (m − 1/2)/(a − 1/2) = (q − 2 sgcd(k, q − k)) / (q − 2k),

so the pencil is an integer problem: 2 sgcd(k, b) = (1 + s)k + (1 − s)b with b = q − k. For a < 1/2,
s > 0; for a > 1/2, s < 0: every generic line of the pencil lies in one half, and a ↦ 1 − a maps slope s to −s.
s = 1 is the forced line m = a (R(k) ⊆ R(q − k)). In (X, Y) the pencil is ψ(Y) = c ψ(X), ψ = f − 1
(for squarefree n, ψ(n) = (n − φ(n))/φ(n)); the prime rays are its solutions in primes. The longest line
of probe 4 (N = 100, 20 points, s = 2) belongs to this pencil.

**Probe 5** (`scripts/probe5.wl`): one pass over F_N, N ≤ 4000, counting the points per slope; Λ(N) =
longest generic pencil line (points including a = 1/2), snapshots N = 100, 250, 500, 1000, 2000, 4000.
Sanity: Λ(100) must be 20 (probe 4).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H41 | The longest pencil line grows sublinearly (constellations, not Bézout) | Λ(4000)/4000 ≤ 0.6 · Λ(250)/250 | Λ(4000)/4000 ≥ 0.9 · Λ(250)/250 | ⏸️ inconclusive (0.79) |

Prior: prime rays alone predict ≈ N/log² N, a factor ≈ 0.44 between N = 250 and 4000; composite
solutions could make it slower. This probe concerns the actual lines only, not the comparison with
the null.

### Results (probe 5)

Output `data/probe5-output.txt`, raw snapshots `data/probe5-pencil.m`. Sanity Λ(100) = 20 (slope 2) ✓.

| N | 100 | 250 | 500 | 1000 | 2000 | 4000 |
|---|---|---|---|---|---|---|
| Λ(N) | 20 | 35 | 65 | 122 | 222 | 442 |
| Λ/N | 0.200 | 0.140 | 0.130 | 0.122 | 0.111 | 0.1105 |
| winning slope | 2 | 2 | 2 | 2 | 3 | 3 |
| forced line s = 1 | 468 | 1737 | 4659 | 12405 | 32460 | 84056 |

- **H41 ⏸️** (ratio 0.79 between the thresholds 0.6 and 0.9; fitted exponent 0.91 over 250–4000).
- Post hoc: Λ/N barely moves from N = 2000 to 4000 (0.111 → 0.1105), while prime rays alone would give a
  factor ≈ 0.44 over the whole range. The data lean towards linear growth, i.e. some structure on the
  lines that is denser than prime constellations.
- Exploratory look (N ≤ 1500): on the lines s = 2 and s = 3 every X value occurs once; the points are
  not prime multiples of one base. On s = 3 the condition is sgcd(k, k + j) = k − j with j = q − 2k, and
  j varies (1, 3, 7, 9, 13, 19, …); e.g. j = 1 gives the primes p with (p + 1)/2 prime (then
  R(p − 1) ⊆ R(p + 1)), again a constellation, but many offsets j contribute.
- The forced line s = 1 (R(k) ⊆ R(q − k)) grows roughly quadratically: 84056 points at N = 4000.

## 24. Pre-registered probe 6: the pencil to N = 16000

`scripts/probe6.wl`: as probe 5, N = 16000 (≈ 39 million points), 4 kernels, snapshots N = 4000, 8000,
16000. Restriction fixed in advance (memory): only slopes s with numerator and denominator ≤ 30 are
counted; the winners so far were 2 and 3. Sanity: the restricted Λ(4000) must equal 442.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H42 | The longest pencil line grows linearly | Λ(16000)/16000 ≥ 0.9 · Λ(4000)/4000 | Λ(16000)/16000 ≤ 0.75 · Λ(4000)/4000 | ✅ (0.96) |

Prior: probe 5's last doubling kept Λ/N at 0.111 → 0.1105; prime rays alone predict a factor ≈ 0.69
from 4000 to 16000.

### Results (probe 6)

Output `data/probe6-output.txt` (307 s on 4 kernels). Sanity: restricted Λ(4000) = 442 ✓.

| N | 4000 | 8000 | 16000 |
|---|---|---|---|
| Λ(N) | 442 | 869 | 1705 |
| Λ/N | 0.1105 | 0.1086 | 0.1066 |

- **H42 ✅**: Λ(16000)/16000 = 0.96 · Λ(4000)/4000. Linear growth, or within 2 % per doubling of it;
  not N/log² N.
- The five longest lines at N = 16000 have slopes 3, 2, 5/3, 3/2, 7/5 (1704, 1579, 1369, 1286, 1283 points),
  i.e. c = (s + 1)/(s − 1) = 2, 3, 4, 5, 6: integer ratios in ψ(Y) = c ψ(X).

## 25. Symbolic: offset families and the Pratt-containment reduction

**Parametrisation (proved).** The pencil line with slope s is ψ(Y) = c ψ(X), c = (s + 1)/(s − 1), ψ = f − 1.
Its prime solutions are p − 1 = c(q − 1). With b = k + j (j = q − 2k > 0) the condition reads
sgcd(k, k + j) = k − (s − 1) j/2: the common Pratt part of two numbers at distance j falls short of k by
(s − 1)/2 times the distance. Exploratory (N ≤ 2000): the line s = 2 has 217 points over 92 offsets j
(largest j = 2 with 34), s = 3 has 221 points over 116 offsets (largest j = 1 with 21, the primes p with
(p + 1)/2 prime); about a quarter of the points have an offset of their own. The lines are unions of many
sparse families.

**Reduction (proved).** Write f(X) = A/B in lowest terms. On the line c, X has a partner iff
1 + c(A/B − 1) = (B + c(A − B))/B lies in the image of f, i.e. iff all its coordinates are ≥ 0:

  B ≼ B + c(A − B)   (the Pratt tree of B is contained in that of B + c(A − B)),

plus the coprimality of X with the partner Y = T((B + c(A − B))/B). For X = p prime: (p − 1) ≼ (p − 1 + c).
So the Bézout of this setting is an affine map n ↦ n + cΔ followed by Pratt containment; linear growth of
the line means that this containment holds for a positive proportion of the X in range.

**Open.** Why it does: general containment is not of positive density (the forced line s = 1, k ≼ q − k,
grows like N^1.4 — 1737, 4659, 12405, 32460, 84056 points for N = 250 … 4000 — so its share of the pairs falls),
so the containment B ≼ B + c(A − B) must be special, presumably because the two numbers are close in size
(A/B = f(X) is usually small). Not proved.

## 26. Correction, the defect/gap form of the pencil, and the empty diamonds

**Correction (my framing in sections 22–25).** Linear growth of the longest lines needs no special
explanation. There are ≈ (3/π²) N² Farey points, a line m = s a + t picks those with the integer
sgcd(k, q − k) equal to an affine target in k and q, and if that integer hit its target with
probability of order 1/N, every small-height line would carry of order N points. The null shows
the same: its longest line also grows linearly (L0 ≈ 0.26 N). The containment reduction of
section 25 stays true, but "positive density per X" is not required, because the candidate X are far
more numerous than N (X can be much larger than N, e.g. (63, 237820) at N = 100). What remains
unexplained is the constant: the actual lines reach ≈ 0.7 of the null's.

**Defect/gap form (proved).** For a = k/q < 1/2 let j = q − 2k = b − k (the gap) and
D = k − sgcd(k, b) ≥ 0 (the Pratt defect). The pencil line with c = (s + 1)/(s − 1) is

  (c − 1) · D = j,

so the pencil sorts the points by the ratio D/j, and the integer c are the lines D | j. A model in
which the target integer is hit with a probability that does not depend on c predicts lengths
∝ 1/(c − 1) (the divisibility (c − 1) | j). The data refute that (N = 16000: 1704, 1579, 1369, 1286, 1283
points for c = 2 … 6, not 1 : 1/2 : … : 1/5): small defects relative to the gap, i.e. near-maximal
Pratt overlap of k and q − k, are common.

**Ray grid (proved, a restatement of Theorem 2).** Every point of the meet chart is the intersection of
the ray from (0, 0) with slope 1/f(X) and the ray from (1, 0) with slope −1/f(Y), for its coprime pair (X, Y);
near a = 1/2, f(X) ≈ f(Y) and m ≈ 1/(2 f(X)).

**Empty diamonds** (figure `figures/pencil-meet-chart.png`; check `scripts/check-diamonds.wl`, N = 1000).
Truly empty intervals of m exist only right at the axis (|a − 1/2| < 0.002): lower ends m = 0.334, 0.368,
0.401, 0.430, 0.456, i.e. r/2 for r = 1/f(X) = 2/3, 48/65, 4/5, 6/7, 10/11 (X = 3, 65, 5, 7, 11). Values of
1/f are approached from above only through X with many prime factors (to get f(X) just below p/(p − 1)
one needs X free of all primes ≤ p, e.g. f(7·17) = 119/96 just below 5/4), which the Farey bound excludes,
so small N leaves a gap above each (p − 1)/p. Away from the axis (0.01 ≤ |a − 1/2| < 0.04) no gap wider than
0.01 remains: the diamonds of the figure are regions of low density, empty only near their tips. Since
products of factors 1 − 1/p over suitable primes approximate any number in (0, 1), the gaps should close as
N grows (not checked). Kept in view as an open thread.

## 27. The Pratt defect and pre-registered probe 7

**Defect (proved).** sgcd(k, b) = k/f(X) (x = a/m of Theorem 2), so D/k = 1 − 1/f(X): the relative defect
takes values in the countable set {1 − 1/f(X)} = {0, 1/2, 1/3, 1/5, 3/4, 2/3, 1/7, …} (X = 1, 2, 3, 5, 4, 6, 7, …).
On the pencil line c, (c − 1)D = j gives a = 1/(2 + (c − 1)(1 − 1/f(X))): each X yields at most one point on
each pencil line, which is why every X occurred once (section 23).

**Probe 7** (`scripts/probe7.wl`, N = 2000, exact, no sampling). For each pencil line c = 2 … 10 compare
the actual count with the exact expectation under null C (values of sgcd permuted among the k < q/2 of
each class): E = Σ_q Σ_k n_q(t(k))/n_q, t(k) = k − (q − 2k)/(c − 1), n_q(v) = #{k′ : sgcd(k′, q − k′) = v}.
Both counts include the vertex a = 1/2.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H43 | The shortening acts on the long lines themselves: they carry fewer points than the null expects on the same line | actual/E ≤ 0.85 for all of c = 2 … 6 | actual/E ≥ 0.95 for all of c = 2 … 6 | ❌ |

If H43 fails, the 0.7 of the longest lines is an extreme-value effect: the null's longest lines would be
other lines, made long by fluctuations over many lines. Prior: no preference.
Also reported: the distribution of D/k (shares of the values 1 − 1/f(X)).

### Results (probe 7)

Output `data/probe7-output.txt` (N = 2000).

| c | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|
| actual | 222 | 218 | 185 | 178 | 195 | 154 | 99 | 157 | 155 |
| null expectation | 231.7 | 196.8 | 121.2 | 108.6 | 99.0 | 80.6 | 67.0 | 69.9 | 60.8 |
| ratio | 0.96 | 1.11 | 1.53 | 1.64 | 1.97 | 1.91 | 1.48 | 2.25 | 2.55 |

- **H43 ❌**: the pencil lines carry as many or more points than the null expects on them (up to 2.5×).
  The 0.7 of the longest lines does not arise on these lines; the null's longest lines must be other lines.
- D/k shares: 0 (k ≼ q − k) 5.3 %, then 1/17 1.9 %, 1/5 1.8 %, 1/13 1.5 %, 1/7 1.5 %, 1/3 1.2 %, 3/11, 9/25,
  5/29, 1/11, 1/19, 5/9 (0.8–1.1 % each): a spread-out discrete distribution over values 1 − 1/f(X).

**Reading (post-hoc).** In the (x, y) chart the actual set is a product set A × A with A = f(ℕ) a
multiplicative monoid (Theorem 2); the null set is not. By the sum–product phenomenon (sets with
multiplicative structure have little additive structure; Erdős–Szemerédi, Elekes) a generic line
αx + βy = 1 should meet A × A in few points, |A ∩ (1 − αA)/β|, while lines through the identity (1, 1)
of the monoid, ψ(Y) = c ψ(X), are multiplicatively natural and carry more. Prediction for probe 8: on
the null's own longest lines the actual set falls below the null expectation.

## 28. Pre-registered probe 8: the null's longest lines

`scripts/probe8.wl`, meet chart, N = 140 (changed from 300 before any result: the pair table of 375 million pairs ran out of memory): draw one null C replicate, take its 20 longest generic lines,
and on each compare the actual count with the exact null expectation E (as in probe 7, for an arbitrary
line l₁a + l₂m + l₃ = 0: target sgcd = −(l₁k + l₃q)/l₂). For contrast the same for the actual's 20 longest.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H44 | Product-set rigidity: on the null's longest lines the actual set falls below the null expectation | median actual/E ≤ 0.8 | median actual/E ≥ 0.95 | ✅ (0.67) |

Prior: suggested by probe 7 and the sum–product heuristic; not yet a derivation.

### Results (probe 8)

Output `data/probe8-output.txt` (N = 140, one null replicate, seed 808).

- **H44 ✅.** On the null's 20 longest generic lines the actual set has median 0.67 (mean 0.66) of the
  exact null expectation; extreme lines down to 0.35 (11 against 31.3).
- On the actual's own 20 longest lines the ratio is 1.18 (median), up to 1.6: they are other lines,
  with lower null expectation, on which the actual set exceeds it.
- The null replicate's top lines have 37, 37, 33, 33, 32 points against expectations of about 23–31: the
  null's maximum is its highest expectation plus a fluctuation.

**Reading.** The 0.7 of the longest lines decomposes into (i) depletion: the lines with the highest null
expectation carry about 2/3 of it in the actual set (product-set rigidity of A × A, A = f(ℕ)), and
(ii) the null's fluctuation bonus on top of its expectation, which the deterministic actual set does not
get. The actual's longest lines are multiplicatively natural lines (the pencil through the identity
(1, 1) and others) with ratios above 1. Open: which lines have the highest null expectation, and whether
the depletion factor ≈ 2/3 is stable; one replicate and one N so far.

## 29. The duality, and pre-registered probe 9: singular series on the pencil

**Duality (proved; reformulation).** The pencil line c through the identity (1, 1) is the graph of
multiplication by c on Ψ = ψ(ℕ) = A − 1: its length is |Ψ ∩ cΨ| (within the Farey range), and Σ_c of the
squared lengths is the multiplicative energy of the shifted monoid A − 1. Generic lines αx + βy = 1 count
|A ∩ (1 − αA)/β|, an additive (λ-)energy of A. The group (ℚ>0, ·) acts on the lines by
(α, β) ↦ (α/f(u), β/f(v)) (X ↦ uX, Y ↦ vY), not preserving lengths. The two kinds of lines behave as the
sum–product picture suggests: pencil lines above the null expectation (probe 7), generic lines below (probe 8).

**Singular series.** The prime solutions of line c are the pairs (q, cq − (c − 1)). Hardy–Littlewood: their
count is ∝ S(c) ∫ dt/(log t · log ct) over q ≤ N/(2c) (the Farey bound), with
S(c) ∝ ∏ (ℓ − 1)/(ℓ − 2) over odd primes ℓ | c(c − 1). E.g. S(8)/8 is small (c(c − 1) = 56 has the single odd
prime 7), matching the weak line c = 8 of probe 7 (99 points against 154, 157 for c = 7, 9).

**Probe 9** (`scripts/probe9.wl`). Data: probe 6 (N = 16000, slopes of height ≤ 30, i.e. the c with
max(num, den) of (c + 1)/(c − 1) ≤ 30, c ≤ 60); only the five longest lines of these data had been looked at.
Computed: line lengths L_c; the exact number P_c of prime pairs on each line in the Farey range; the
heuristic weight w_c.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H45 | The pencil line lengths follow the local (singular-series) factors of the prime pairs, although prime pairs are a minority of the points | Spearman(L_c, P_c) ≥ 0.6 | Spearman(L_c, P_c) ≤ 0.2 | ✅ (0.88) |

Secondary: Spearman(L, w), Spearman(P, w) (the heuristic against the exact prime count), and the share
of prime pairs in the lines.

### Results (probe 9)

Output `data/probe9-output.txt` (43 lines c = 2 … 59).

- **H45 ✅.** Spearman(L_c, P_c) = 0.88, Spearman(L_c, w_c) = 0.88; the heuristic weight matches the exact
  prime-pair count (Spearman 0.98). Prime pairs are only 4.8 % of the points on these lines.
- Selected values (N = 16000): c = 7, 8, 9: L = 1159, 809, 1044 and P = 81, 28, 51 — the weak line c = 8 is weak
  for prime pairs and for the whole line.
- **Post-hoc trend check.** Both L and P fall with c through the size bound q ≤ N/(2c). After removing a
  common log–log trend in c, the residuals still correlate: Spearman 0.63 (residual L vs residual P, and
  residual L vs log S(c)). Largest positive residuals of L at c = 45, 15, 55, 21 (c(c − 1) rich in odd primes),
  largest negative at c = 16, 47, 59, 29; c = 16 (S moderate, L low) is the clear exception.

**Reading.** The pencil lines, governed by the multiplicative energy of A − 1, inherit the local factors of
the prime pairs although the prime pairs are a small minority: the composite solutions of
ψ(Y) = c ψ(X) seem to obey the same local conditions modulo the odd primes dividing c(c − 1). A derivation of
these local factors for the composite solutions is open.

## 30. Literature check and assessment (2026-11-26)

- **T on integers is OEIS A309243** (Rémy Sigrist, 2019): "completely multiplicative with a(p) = p·a(p − 1)";
  2, 6, 4, 20, 12, 84, … matches `SuperparticularAddress` on n ≥ 2 (T(33) = 2640). The OEIS entry lists
  a(n) ≥ n with equality iff n is a power of 2, n | a(n), φ(n) | a(n), and the same largest prime factor;
  it does not mention the basis {p/(p − 1)}, the automorphism of ℚ>0 or the lattice.
- **sgcd(n, n + 1)** (4, 4, 6, 4, 4, 4, 10, 8, 12, …, searched without the leading terms): not in OEIS.
- **Pratt trees** are a studied object: Pratt's primality certificates (1975); Ford, Konyagin and Luca,
  *Prime chains and Pratt trees* (arXiv:0904.0473: number of nodes and height of the tree); Ford,
  *Sieving very thin sets of primes, and Pratt trees with missing primes*; *The Lucas–Pratt primality tree*
  (distinct primes in the tree, ≫ (log p)^{1/2 − ε} for almost all p). Ionescu, *A natural partial order on
  the prime numbers* (arXiv:1407.6659) defines a partial order on primes from finite-field symmetries;
  whether it agrees with ≼ restricted to primes is not checked (abstract only).
- **The basis {p/(p − 1)} of ℚ>0**: one search found no statement of it (it follows from unitriangularity
  in the prime basis). Elliott's *Harmonic analysis on the positive rationals* (arXiv:1405.7130,
  1602.03263) studies groups generated by ratios (an + b)/(An + B), the nearest context found.
- Novelty beyond these: not established; the lattice, the two charts and the coprime-pair
  parametrisation were not found, after one round of searching.

**Assessment (adversarial).** Mostly a coherent reformulation: sgcd "sees primes" because a Pratt tree
contains the factorisation of p − 1, p′ − 1, … (Pratt's certificate), which costs more than a primality test,
so there is no computational lever for primality or factoring; the lattice is the ordinary gcd transported
by T; Theorem 2 is X/(X + Y) read through T; f is n/φ(n) on squarefree n; prime rays and the singular series
are Dickson and Hardy–Littlewood; the depletion fits the sum–product phenomenon. New is the interplay: the
duality of the two energies on one picture and the pencil lengths following S(c) although prime points are
5 %. Value: exposition; a source of precise questions for additive combinatorics; the inheritance of the
singular series by composite solutions of ψ(Y) = c ψ(X) as a research question. Both left for later sessions.

## 31. Adversarial review (2026-11-26)

Independent referee pass over `sgcd-notes.tex` and sections 1–30. Proofs were re-derived by hand, then attacked
with an independent implementation of the coordinates (not the paclet; the two agree on 400 random rationals).
Reviewer scripts are scratch files outside the repository (not archived). Nothing in the notes, scripts or data
was changed.

### 31.1 Proof audit

| Statement (notes) | Verdict | Hidden assumptions, gaps |
|---|---|---|
| Section 1: coordinates, T, f, A | ✅ re-derived | "Pratt tree" here counts prime factors of q − 1 **with multiplicity**; the tree of Ford–Konyagin–Luca uses distinct prime factors (e_2(31) = 4 here, three nodes labelled 2 there). Say so. |
| Prop. 2.1(i), (ii) | ✅ | hold for all positive rationals |
| Prop. 2.1(iii) | ✅ re-derived (full proof below); no failure for a ≤ b ≤ 400 | integrality uses only that a, b are integers; e ≥ 0 is used in the dichotomy only |
| Median identities, 2k + 1 arguments, metric characterisation | ✅ | coordinatewise facts about max, min, median; ℓ¹ betweenness |
| Thm 3.1 | ✅ | integer forms hold for any k/q, lowest terms not needed; "q·m = 1 only for k ∈ {1, q − 1}" needs lowest terms; first non-integer med(k, q − k, q) is (65, 158) ✓ |
| Thm 3.2 incl. T(g/m) = gcd(XY, num T(x + y)) | ✅ re-derived; F_70 and coprime X, Y ≤ 45 | none |
| Prop. 4.1(i) | ⚠️ imprecise | "X in range" is not a condition on X: the range is Den a ≤ N for the pair, X is unbounded |
| Prop. 4.1(ii) | ❌ as stated, ✅ for odd p | fails at N = 3, p = 2 (p + 1 = 3 is prime): e_2(1/3) = −1 ≠ 0. Needs "odd prime p > N/2" (or N ≥ 4). Needs lowest terms. |
| Prop. 4.2 | ✅ | coprimality = p ∤ Y₀, q ∤ X₀, p ≠ q; p \| X₀ is allowed |
| Prop. 4.3(i)–(iii) | ✅ F_150 | for a < 1/2 always s ≥ 1 and c = 1 + j/D ∈ (1, ∞]; s = 1 ⟺ D = 0 ⟺ X = 1 (forced line, c undefined); c = 1 is the vertex alone; c < 1 is the mirror half. The notes never say c > 1. |
| Prop. 4.3(iv) | ⚠️ true only if "partner" means any integer solution Y; **not** a criterion for a point | coprimality of X and Y is missing (README section 25 has it, the notes dropped it). Counterexample: c = 2, X = 2: 1 ≼ 3 holds, Y = T(3) = 6, gcd = 2, and a = 2/5 has pair (1, 3), not on the line. Of the X ≤ 3000 with B ≼ B + c(A − B) only 155 of 834 (c = 2), 180 of 1035 (c = 3), 87 of 778 (c = 8), 177 of 1225 (c = 15), 73 of 800 (c = 16) have a coprime partner. |
| Prop. 4.3(v) | ✅ for integer c ≥ 2 | for c = u/w the bound q ≲ N/(2c) is wrong (see corrected statement) |
| "Generic lines lie in one half; mirror" | ✅ | a ↦ 1 − a maps the line c to the line 1/c |
| Two energies | ❌ as stated | (a) the length of the pencil line c is **not** \|Ψ ∩ cΨ\|: that counts all solutions of ψ(Y) = cψ(X), coprime or not (factor ≈ 5–10 too many, row above); same for r(λ, μ) = \|A ∩ (λA + μ)\|. (b) 0 ∈ Ψ lies on every line, so the energy identity needs Ψ ∖ {0}. (c) Both identities are for finite product truncations U × V; the Farey range is not a product. |
| ν_ℓ, S(c), C_2, formula (4.2) | ✅ re-derived | integer c only; the general form is below |
| Prop. 5.1 | ✅ a ≤ 6000 | the step "factors 1 + 1/d with d ≤ a" needs: every prime with non-zero coordinate in (a + 1)/a is ≤ a + 1 |
| Remark after 5.1 (p ∧ q = v) | ✅ primes ≤ 1583 | the asymptotic "about π(x)/(v − 1)" is wrong for fixed v (see below) |

**Prop. 2.1(iii), written out.** Taking v_p of (1.1): v_p(r) = e_p(r) − Σ_{q>p} e_q(r) v_p(q − 1), and r is an
integer iff v_p(r) ≥ 0 for all p. For an integer n, e_p(n) ≥ 0 (induction: e(n) = Σ_{p^k ∥ n} k (δ_p + e(p − 1))).
Let a, b be positive integers, g = a ∧ b, m_q = min(e_q(a), e_q(b)), w_q = v_p(q − 1) ≥ 0.
1. *Integrality.* m_q w_q ≤ e_q(a) w_q since w_q ≥ 0 (no sign condition on e). Summing over q > p:
   Σ m_q w_q ≤ Σ e_q(a) w_q = e_p(a) − v_p(a) ≤ e_p(a), because v_p(a) ≥ 0. The same with b. So
   Σ_{q>p} m_q w_q ≤ min(e_p(a), e_p(b)) = m_p, i.e. v_p(g) ≥ 0 for every p, and g ∈ ℕ.
2. *Bound.* e(a/g) = e(a) − m ≥ 0, so a/g is a product of factors p/(p − 1) > 1: a/g ≥ 1, likewise b/g ≥ 1.
   Hence g ≤ min(a, b) (true for all positive rationals), with g = a iff a ≼ b.
3. *gcd divides.* Let d = gcd(a, b), a = d a′, b = d b′. By (ii) g = d (a′ ∧ b′), and a′ ∧ b′ ∈ ℕ by step 1. So d \| g.
4. *Dichotomy.* If a′ = 1 then e(a′) = 0 ≤ e(b′) (here e ≥ 0 on integers is used), so a′ ∧ b′ = 1 and g = d;
   likewise if b′ = 1. If a′, b′ ≥ 2: every n ≥ 2 has e_2(n) ≥ 1. Indeed e_2(n) = v_2(n) + Σ_{q>2} e_q(n) v_2(q − 1)
   with all terms ≥ 0; if n is even the first term is ≥ 1; if n is odd take an odd prime q \| n, then
   e_q(n) = v_q(n) + (terms ≥ 0) ≥ 1 and v_2(q − 1) ≥ 1. So h = a′ ∧ b′ has e_2(h) ≥ 1 and e(h) ≥ 0, hence
   h/2 ∈ A and h ≥ 2. Therefore g = d ⟺ a′ = 1 or b′ = 1 ⟺ a \| b or b \| a, and otherwise g = d h with an
   integer h ≥ 2, so g ≥ 2d. (g/d need not be even: 3 ∧ 7 = 3.) ∎

**Corrected statements (for the notes).**
- *Prop. 4.1(i).* "… the length of the line in F_N is the number of X for which Y = T((1 − αf(X))/β) is a positive
  integer coprime to X and Den(f(X)/(f(X) + f(Y))) ≤ N."
- *Prop. 4.1(ii).* "An odd prime p > N/2 has …".
- *Prop. 4.3.* "For a = k/q < 1/2 in lowest terms … c = 1 + j/D > 1 (D = 0 is the forced line X = 1). …
  (iv) X carries a point of the line c iff e_p(B_X) ≤ e_p(B_X + c(A_X − B_X)) for all p, with equality at every
  prime p \| X (the partner Y = T(1 + cψ(X)) must be coprime to X). (v) For integer c ≥ 2 … For c = u/w in lowest
  terms the prime points are (X, Y) = (1 + ut, 1 + wt), at a = wX/(wX + uY) with denominator u + w + 2uwt, so
  t ≤ (N − u − w)/(2uw). … a ↦ 1 − a maps the line c to the line 1/c."
- *Energies.* "With Ψ* = ψ(ℕ) ∖ {0} the pencil line c has at most \|Ψ* ∩ cΨ*\| + 1 points (the vertex and the
  coprime solutions); the non-coprime solutions of ψ(Y) = cψ(X) are the majority. For finite U, V ⊂ Ψ*:
  Σ_c \|V ∩ cU\|² = #{(u, v, u′, v′) ∈ U × V × U × V : u v′ = u′ v}."
- *Singular series for rational c = u/w.* ν_ℓ = 1 iff ℓ \| uw(u − w), so S(u/w) = ∏_{ℓ>2, ℓ \| uw(u−w)} (ℓ − 1)/(ℓ − 2).
- *Remark after Prop. 5.1.* "count(v) = #{q ≤ x : v ≼ q} ≥ π(x; v, 1)". Measured at x = 1583: 216 vs 120 (v = 3),
  36 vs 20 (v = 13), 8 vs 3 (v = 53), so "about π(x)/(v − 1)" is off by a factor ≈ 2 already there. For fixed v
  the count is π(x) − O(x^{1−c(v)}): the primes whose Pratt tree misses v are closed under q ↦ prime factors of
  q − 1, and Ford (arXiv:1212.3498, abstract) bounds such sets by O(x^{1−c}).
- *Join on integers.* "5 ∨ 7 = 35/4" is right in ℚ>0, but (ℕ, ≼) is still a lattice: the integer join a ⊔ b is the
  least e ≥ max(e(a), e(b)) with all v_p ≥ 0 (the set of such e is closed under min by step 1 above), computed top
  down by e′_p = max(E_p, Σ_{q>p} e′_q v_p(q − 1)); 5 ⊔ 7 = 35. Checked: least integer upper bound for a, b ≤ 24
  against all n ≤ 1200; equals OEIS A334231 on its first 74 terms. (ℕ, ≼) is not distributive:
  8 ∧ (3 ⊔ 5) = 8, (8 ∧ 3) ⊔ (8 ∧ 5) = 4.

**Further remarks on the notes.**
- "Lines are lines in both charts" (section 4) is about the (a, m) and (x, y) charts. Jan's chart (a, g) is not a
  product set (factor μ = med(x, y, x + y)); all of section 4's theory is for the meet chart, while the 0.7 is
  established in Jan's chart (H7, seven N) and only weakly in the meet chart (H18 inconclusive: 0.82, 0.71).
- Bullet "0.11 N on the pencil (N ≤ 16000), 0.26 N for the null" compares the meet-chart pencil at N = 16000 with
  the null of Jan's chart at N ≤ 140. At equal N = 100 in the meet chart: 20 against 28.
- "Spearman 0.88 over c = 2, …, 59": the 43 lines are all c ≤ 28 and odd c ≤ 59 (height restriction of probe 6).
- "Numerical claims were pre-registered before the runs that tested them" is too strong: the pencil ratios
  1–2.5, the detrended 0.63, the 5 %, "removing 5 undoes most" (H23 inconclusive) and the 0.11 N / 0.26 N are
  post-hoc readings.
- Vertex convention is inconsistent by 1: Λ(N), L_c of probe 9 and probe 7 count a = 1/2; "1704, 1579, 1369, 1286,
  1283" in sections 24, 26 do not.
- "For f = id a generic line carries an arithmetic progression of coprime solutions": the coprime ones are a
  positive-proportion subset of the progression, not a progression.

**Reviewer lemma (2-adic balance on the pencil).** ✅ PROVEN. For odd n put α(n) = Σ_{p^k ∥ n} k v_2(p − 1) = −v_2(f(n)).
If (X, Y) is a point of the line c with X, Y odd, X > 1, then α(X) = α(Y) + v_2(c). *Proof.* v_2(f(X)) < 0 = v_2(1),
so v_2(ψ(X)) = −α(X), likewise for Y; apply v_2 to ψ(Y) = cψ(X). ∎ For prime pairs this is automatic
(p − 1 = c(q − 1)), so the prime-pair singular series cannot see it; composite odd–odd points need α(X) ≥ 1 + v_2(c).

### 31.2 Pre-registration audit

Method: `git log` of the session folder; hypothesis rows tracked through every README version (no row's
"confirmed if / falsified if" text was ever changed; the only edit of pre-registered prose is probe 8's N);
script presence at the pre-registration commit; data mtimes against commit times (weak evidence; no data file
predates its pre-registration commit).

| Run / probe (hypotheses) | pre-reg commit | results commit | deviation |
|---|---|---|---|
| run 1 (H1–H5) | 6541e06 09:04:50 | f8aebd9 09:29:21 | seeds not applied on subkernels (`SeedRandom[1000 n + r]`, n local): valid, not reproducible (stated) |
| run 2 (H6–H8) | 59bb269 09:33:07 | 67e16d4 10:26:45 | H6 ✅ rests on N = 40 with u* = 0.25 exactly on the inclusive bound and at the floor k* = 3 (censored value) |
| probes (H9–H11) | db2ca64 10:03:36 | 01825f9 10:16:24 | none |
| probe 2 (H12) | 7bc6cc8 10:45:44 | f7772cf 10:52:57 | none |
| integer path (H13, H14) | cee7316 10:51:40 | f7772cf 10:52:57 | no output file archived (numbers only in the README) |
| run 3 (H15–H17) | cb54d5b 10:58:53 | 8c1de2b 11:31:36 | seed fix 4e3d33f 22 s after pre-registration, before the run |
| run 4 (H18, H19) | b9c9140 11:10:26 | 8c1de2b 11:31:36 | none |
| run 5 (H20–H22) | 352e550 12:01:02 | 546129a 12:13:36 | H22 ✅ only through its escape clause (stated) |
| run 6 (H23–H25) | cbd46a0 12:32:37 | 8ef8436 12:59:48 | H24 ❌ rests on ρ = 0.88 for the removal of 5 at N = 60, a cell outside the cap rule (L0/levels = 0.55 > 0.5); read strictly, ⏸️ |
| run 7 (H26–H28) | ac71286 13:09:53 | c082c59 14:38:17 | `evaluate7.wl` committed only in 228e6d9 (22:08), mtime 13:10 |
| run 8 (H29, H30) | f2231af 14:38:46 | ad2b126 16:04:17 | none |
| probe 3 (H31, H32) | 4fa53fc 15:04:49 | 7d589b3 15:05:35 | none |
| run 9 (H33) | 119798b 16:04:34 | d5bf6b0 17:37:35 | none |
| run 9 (H34) | 43171c3 16:09:42 | d5bf6b0 17:37:35 | added 5 min into the run; `run9.wl` prints and saves each variant as it finishes (≈ 3.5 min each), so at most the first one or two of 26 could have been visible; "before its results were read" cannot be verified |
| run 10 (H35–H37) | 9bb9687 17:38:19 | 64454df 18:21:36 | **H35 is not ✅ by the letter**: from `data/run10-shuffles.m` the differences are 0.166 (N = 60) and 0.0967 (N = 100) < 0.10; the README's "+0.10" is a rounded value. Correct status: ⏸️ inconclusive. H36 ❌ stands (0.188, 0.102). |
| run 11 (H38) | 33d6506 18:22:14 | a110f8e 18:54:16 | none |
| run 12 (H39) | 0377b93 18:54:49 | 5bdbad5 19:27:07 | none |
| probe 4 (H40) | eeac93a 20:00:00 | 4ef7c88 20:00:53 | none |
| probe 5 (H41) | 2f00b96 20:25:44 | 31a098e 20:27:49 | none |
| probe 6 (H42) | 52b7e03 20:30:31 | 592f44a 20:37:01 | none (height ≤ 30 restriction fixed in advance) |
| probe 7 (H43) | b0d9f52 20:55:40 | 1493200 20:57:09 | none |
| probe 8 (H44) | 1493200 20:57:09 | 36b5d46 20:58:55 | N changed 300 → 140 in 27182ef, 22 s after pre-registration (out of memory; no output of the N = 300 run exists); thresholds unchanged; one replicate; the "20 lines" are 10 mirror pairs |
| probe 9 (H45) | cd31e40 21:18:58 | 552739b 21:20:20 | `probe9.wl` extended after the pre-registration commit by the post-hoc detrending block (results commit); criterion met by the common trend alone (31.3) |

Run 10, reading: ρ′ is a ratio to the null of the *shuffled* set. At N = 100 shuffling {2} or {3} does not lengthen
the longest line (19, 20, 19, 19 and 18, 19, 17, 18 against 19 unshuffled); the ratio rises because L0 falls
(27 → 24.5–25 and 23–24) while the level count rises (337 → 353–365 and 373–381, i.e. up to +13 %, not "within
10 %"). "Shuffling 2 and 3 lengthens the lines as much as shuffling 5" holds at N = 60 only; at N = 100 only the
shuffles of 5 and of all p ≥ 5 lengthen them (19–21, 21–23).

General: for runs 1–9 the evaluation scripts (`evaluate*.wl`) were written after the raw data existed (mtimes
seconds to minutes after the data); the criteria were fixed in prose only. H45 was motivated by the weak line
c = 8 already seen in probe 7 (N = 2000), a subset of the probe 6 data it was tested on.

### 31.3 Weak spots

**Probe 8 (depletion ≈ 2/3).** 🤔 not established. The computation is what section 28 says (E is exact by
linearity; forced lines excluded). But:
- the 20 lines are 10 mirror pairs; ratios 0.35, 0.54, 0.56, 0.60, 0.64, 0.70, 0.75, 0.77, 0.78, 0.95;
- "the longest lines of the two sets are different lines" contradicts the output: 3 of the 10 pairs of the null's
  list are in the actual's top list too, among them the actual's longest line ({26, 27.3}, ratio 0.95);
- **support confound** (diagnostic on the same replicate, seed 808, no new replicates; post hoc): null C does not
  keep m ≤ min(a, 1 − a) (Prop. 2.1). 36 % of the null replicate's points lie outside that triangle, where the
  actual set has none. On the null's 20 longest lines a median 32 % of E comes from targets outside the triangle,
  and actual/E_in (E restricted to targets inside) has median 0.95 (0.47 … 1.62). E_in underestimates a
  support-respecting null, so the true depletion lies between "none" and 2/3; the measured 2/3 is of the size the
  forbidden region alone produces. The same confound applies to ρ in the meet chart (run 4).
- The null's top lines are two pencils: through (1/2, 0), i.e. f(X) − f(Y) = μ (μ = 4, 7/2, 2, 1, 1/2, 1/4), and through
  (−1, 0) / (2, 0), i.e. 2f(X) + f(Y) = μ and mirror. Against E_in the first family is mostly below 1 (0.47, 0.61, 0.73, 0.80, 0.85, 1.13), the
  second above (1.06 – 1.62).
Needed: a null that respects m ≤ min(a, 1 − a) (e.g. swaps restricted to pairs that keep value ≤ k), several
replicates and N, and the same check of impossible positions for Jan's chart before "product-set rigidity" is
written as the reading of the 0.7.

**Probe 9 (0.88 and 0.63).** Raw 0.88 is uninformative: Spearman(L, c) = −0.91 and Spearman(P, c) = −0.86, so H45's
criterion was met by the size trend. The detrended association is real and robust (post hoc, from
`data/probe6-pencil16000.m`): residual-L against log S(c) 0.63 (linear log–log), 0.61 (quadratic), 0.62 (cubic);
partial rank correlation given c 0.43; c ≤ 28 only 0.59; odd c 0.75, even c 0.47 (no parity confound); second
differences in c 0.59 (19 of 25 signs); permutation p < 10⁻⁴. The 234 non-integer c > 1 in the same file, with
S(u/w) as in 31.1 and a trend in log u, log w: 0.49 (0.40 – 0.80 within each w), prime pairs 2.6 % of their
points. But "follow (4.2)" overstates: log L = 7.82 − 0.53 log c + 0.29 log S (±0.06), against
log P = 5.06 − 0.86 log c + 1.04 log S (±0.05). 🔬 The lines feel S(c) with elasticity ≈ 0.3, not 1.

**c = 16.** 🤔 → partly explained. Reviewer hypothesis R1, written down before the run (not committed): in a
census at N = 6000 of all integer c ≤ 70 (new: even c ≥ 30), with log L ~ log c + log S fitted on v_2(c) ≤ 3,
the lines with v_2(c) ≥ 4 have residual ≤ −0.15 (≥ 3 of 4). Result: c = 16, 32, 48, 64 → −0.40, −0.15, −0.19,
−0.43 ✅ (c = 32 on the bound; mean residual by v_2(c) = 0, 1, 2, 3: +0.03, 0.00, −0.04, −0.17). By type: the
points with X, Y both odd carry the loss (c = 32: 9 against 58, 76 at c = 31, 33; c = 64: 9 against 39, 51;
c = 16: 38 against 167, 81), the points with Y even do not (residuals −0.16, +0.08, 0.00, −0.31); X even occurs only for
c ≤ 7. This is the 2-adic balance of 31.1: a local condition at ℓ = 2 that depends on v_2(c), invisible to the
prime pairs (ν_2 = 1 for every c). The odd–odd points scale like prime pairs (c-exponent −0.85, S-exponent 0.44),
the Y-even majority does not (−0.40, 0.23). One N, one census; the size of the loss is not derived.

**"Linear growth is generic."** Heuristic. Arithmetic of the heuristic is consistent (≈ (3/2π²)N² points with
a < 1/2, hit probability of order 1/N), but its uniformity assumption is the one section 26 itself refutes
(lengths are not ∝ 1/(c − 1)). Established: ✅ for null C the expected number of points on a fixed generic line
is at most the number of denominators per half (≤ N): t(k) is injective in k, so Σ_k n_q(t(k))/n_q ≤ 1 for each q.
🔬 pencil lines of height ≤ 30: Λ/N = 0.1105, 0.1086, 0.1066 at N = 4000, 8000, 16000 (−1.8 % per doubling;
N/(log N)^0.2 fits as well). Not established: a lower bound of order N for the null; anything for the actual
generic lines beyond N = 140; linear growth of the null beyond N = 140 (L0/N fell 0.30 → 0.26).

**Diamonds.** The supporting sentence is the wrong statement: one-dimensional density of {1/f(X)} does not give
points near a = 1/2, which need x ≈ y with coprime X, Y. The right statement is easy: ✅ split the primes into two
sets with divergent Σ 1/p; finite subproducts of p/(p − 1) over each are dense in [1, ∞), so {(f(X), f(Y)) :
gcd(X, Y) = 1} is dense in [1, ∞)², hence the meet chart over all of ℚ is dense in the triangle
m ≤ min(a, 1 − a), and every fixed open region contains points of F_N for N large. So each diamond closes in
that sense. Open: the rate (the needed X, Y have many prime factors, denominators of order XY), and whether the
regions stay under-dense relative to the ≈ N² points.

### 31.4 Literature

Read from the source text (PDF → text in `papers/`, OEIS internal format, StackExchange API) unless marked.

- **Math.StackExchange 3632156** (P. Kagey, April 2020; accepted answer 3640072 by E. Delanoy): the order on ℕ
  with covering relations n − n/p ⋖ n. The answer introduces λ_p = p/(p − 1), notes multiplicative independence,
  embeds ℕ as an induced subposet of the product order on the monoid generated by the λ_p (our A, our ≼ on
  integers), and concludes that the poset is a lattice. Its claim that the coordinatewise join of two integers is
  an integer is false (5, 7 ↦ 35/4); the lattice conclusion survives with the integer join of 31.1.
- **OEIS**: A334230 = meet in this lattice = `SuperparticularGCD` on integers (first 86 terms checked; formula
  T(n, k) = m T(n/m, k/m), m = gcd); A334231 = its join; A064097 = Σ_p e_p(n) (rank; "a(p) = 1 + a(p − 1)");
  A064415 = e_2(n) = (number of iterations of φ to reach 1) − [n odd], the completely additive function of
  Shapiro and Erdős–Granville–Pomerance–Spiro (checked n ≤ 20000; A309243 lists v_2(T(n)) = A064415(n));
  A329697 = Σ_{p odd} e_p(n); A333123, A332809 (chains, interval sizes); A309243 = T. So sgcd on integers was in
  OEIS; "n ∧ (n + 1) not in OEIS" concerns that diagonal only.
- **O. Leka**, *Exploring Pratt-Trees* (22 March 2026) and *Pratt-Internal Tropical Geometry on the Positive
  Rationals* (23 March 2026), PDFs on the author's site (found by web search): the counts m_p(n) = e_p(n) with
  multiplicity, the product formula n = ∏ (1 − 1/p)^{−m_p(n)}, the extension to ℚ>0, the integrality criterion
  v_q ≥ 0 in these coordinates, "the meet of two integers is an integer" with the proof of step 1, the Pratt order
  ≤_P, meet/join as coordinatewise min/max, (ℚ>0, ·, ≤_P) as a lattice-ordered group, (ac) ∧ (bc) = c(a ∧ b),
  a ∧ b ≤ min(a, b), gcd(a, b) ≤_P a + b. Not found there (text search): the median, T as an automorphism, the
  comparison with gcd (equality iff divisibility, else ≥ 2 gcd), a ∧ (1 − a), the coprime-pair parametrisation, lines.
- **Ford, Konyagin, Luca**, arXiv:0904.0473: a ≺ b iff b ≡ 1 (mod a); prime chains p₁ ≺ … ≺ p_k; Pratt tree with
  distinct prime factors; f(p) = number of nodes = number of chains ending at p, f(p) = 1 + Σ_{q \| p−1} f(q),
  f(p) ≤ 2 log p/log 2 − 1, f(p) ≥ 0.378 log p for almost all p (Thm 2); N(x; p) ≤ x exp(log x (log₃ x + O(1))/log₂ x)
  chains starting at p (Thm 1); height H(p) > c log₂ p for almost all p under a level-of-distribution hypothesis
  (Thm 3), H(p) ≤ (log p)^0.9503 for almost all p (Thm 4); conjecture H(p) ~ e log₂ p. Bearing on us: unweighted
  e_q(p) is the number of chains from q to p (ours weights by multiplicities); Thm 1 is an average bound for it.
  Nothing on ≼ between integers or on containments B ≼ B + cΔ.
- **Ford**, *Sieving by very thin sets of primes, and Pratt trees with missing primes*, arXiv:1212.3498
  (abstract only): a set of primes closed under q ↦ prime factors of q − 1 and not containing all primes has
  counting function O(x^{1−c}). (The notes omit "by" in the title.)
- **Ionescu**, arXiv:1407.6659: Def. 2.1 "q << p iff q divides p − 1", multiplicity disregarded; Prop. 2.1 calls
  (P, <<) a poset with least element 2 and says "chains of primes are paths in Pratt trees", so the order meant is
  the transitive closure: q below p iff q occurs in the Pratt tree of p. **This is ≼ restricted to primes.**
  ✅ Proof: if q is a node of the tree of p then the subtree at q is the tree of q, so e(q) ≤ e(p) (induction on
  e(p) = δ_p + Σ_{r^k ∥ p−1} k e(r)); conversely q ≼ p gives e_q(p) ≥ e_q(q) = 1. Multiplicity changes the counts,
  not the relation. Checked for all pairs of primes ≤ 3000. Read literally (one step, no closure) they differ:
  3 ≼ 29 but 3 ∤ 28. His question whether the poset of primes is a lattice has the answer no: {3, 5} has the
  incomparable minimal upper bounds 31 and 61. His tree t(p) with multiplicity (Remark 3.1) has e(p) as label
  count; his map τ(X_p) = Div(p − 1) gives e = (1 − τ)^{−1}. No basis {p/(p − 1)}, no order on composites.
- **Elliott and Kish** (two authors; the notes name Elliott alone): arXiv:1405.7130 is about mean values of
  multiplicative functions in residue classes, with the dual group of ℚ* as framework; arXiv:1602.03263
  determines ℚ*/Γ for Γ generated by (an + b)/(An + B) over all integers n. Neither contains the basis
  {p/(p − 1)} (n restricted to primes); as a "nearest context" only the second qualifies.
- Not read, from search results only: Bayless, *The Lucas–Pratt primality tree*, Math. Comp. 77 (2008) 495–502;
  Bal, arXiv:2308.00455 (completely additive heights, abstract).

**Already in print or online:** the basis {p/(p − 1)} and the coordinates (Delanoy 2020, Leka 2026); ≼ and the
meet on ℕ, its integrality, homogeneity, ≤ min, the lattice (Kagey/Delanoy, OEIS A334230/A334231, Leka); the
lattice-ordered group on ℚ>0 (Leka); T on ℕ (A309243); e_2 (A064415, EGPS); p ≼ q on primes (FKL chains, Ionescu).
**Not found in these sources** (6 web searches, 12 OEIS entries, 7 texts): Prop. 2.1(iii)'s comparison with gcd,
the median chart and Thm 3.1, Thm 3.2, sections 4–5. The sentence "the basis, the lattice and the charts were not
found" in the notes has to be replaced; only the charts stand.

## 32. Local structure of the pencil lines at every prime (symbolic), and pre-registered probe 10

Question: why do the composite solutions of ψ(Y) = cψ(X) feel the singular series S(c) of the prime pairs (sections 29, 31.3)?
Short answer of this section: the lines have an exact local structure at every prime (32.1–32.3, proved); in it the two
halves of S(c) behave differently. At primes ℓ | c − 1 the prime-pair mechanism survives on one stratum only and is cancelled
by strata that prime pairs do not have (32.4); at primes ℓ | c the line splits into two families of solutions, a mechanism
that is not Hardy–Littlewood's. The in-sample data (32.5) agree; the out-of-sample test is probe 10 (32.6).

Notation. For n ≥ 2 write ψ(n) = Δ_n/B_n in lowest terms and A_n = B_n + Δ_n, so f(n) = A_n/B_n and A_n, B_n, Δ_n are pairwise
coprime. φ*(n) = ∏_{p^k ∥ n} (p − 1)^k, so f(n) = n/φ*(n). For odd n, α(n) = Σ_{p^k ∥ n} k·v_2(p − 1) (section 31.1). c = u/w > 1 in
lowest terms, v_ℓ(c) = v_ℓ(u) − v_ℓ(w).

### 32.1 Normal form of a point: types (✅ proved)

**Lemma 32.1.** A_n | n and B_n | φ*(n). Hence (a) a prime ℓ | A_n divides n, and then ψ(n) ≥ 1/(ℓ − 1); (b) a prime ℓ | B_n divides
p − 1 for some prime p | n; (c) for odd n > 1, v_2(B_n) = α(n) ≥ 1.
*Proof.* A_n/B_n is the reduced form of n/φ*(n). (a) f(n) ≥ f(ℓ) = ℓ/(ℓ − 1). (c) n is odd and v_2(φ*(n)) = α(n). ∎

**Proposition 32.2 (denominator and type).** Let X, Y ≥ 2 be coprime, c = ψ(Y)/ψ(X) = u/w, G = gcd(B_X, B_Y), g = gcd(Δ_X, Δ_Y),
u₂ = B_X/G, w₂ = B_Y/G, w₁ = Δ_X/g, u₁ = Δ_Y/g. Then
1. u = u₁u₂ and w = w₁w₂, with u₂ = gcd(B_X, u), u₁ = gcd(Δ_Y, u), w₁ = gcd(Δ_X, w), w₂ = gcd(B_Y, w);
2. the Farey point of (X, Y) is k/q with k = w₂A_X, q − k = u₂A_Y, sgcd(k, q − k) = lcm(B_X, B_Y) = u₂w₂G, and
   q = lcm(B_X, B_Y)·(f(X) + f(Y)) = 2u₂w₂G + (u₁u₂ + w₁w₂)g;
3. for integer c: ψ(Y) = (c/u₂)Δ_X / (B_X/u₂) with u₂ = gcd(B_X, c), and q = 2B_X + (c + 1)Δ_X.

*Proof.* c = Δ_Y B_X/(Δ_X B_Y) = u₁u₂/(w₁w₂), and u₁u₂, w₁w₂ are coprime: gcd(u₁, w₁) = gcd(u₂, w₂) = 1 by construction,
gcd(u₁, w₂) | gcd(Δ_Y, B_Y) = 1, gcd(u₂, w₁) | gcd(B_X, Δ_X) = 1. So u = u₁u₂, w = w₁w₂. gcd(B_X, u) = u₂·gcd(G, u₁) and
gcd(G, u₁) | gcd(B_Y, Δ_Y) = 1; the other three likewise. For 2: k/(q − k) is f(X)/f(Y) = w₂A_X/(u₂A_Y) in lowest terms, because
gcd(A_X, A_Y) | gcd(X, Y) = 1 (Lemma 32.1), gcd(A_X, u₂) | gcd(A_X, B_X) = 1, gcd(w₂, A_Y) = 1, gcd(w₂, u₂) = 1; sgcd = k/f(X)
(section 27). 3 is the case w = 1. ∎

So Den(a) = lcm(B_X, B_Y)(f(X) + f(Y)) for every coprime pair, and every line c is the disjoint union of its *types*
(u₁, u₂; w₁, w₂): the part u₂/w₂ of c sits in the ratio of the denominators B_X/B_Y, the part u₁/w₁ in the ratio of the
numerators Δ_Y/Δ_X of ψ. The type is read off from X alone. The points of a type are the coprime pairs (G, g) for which
(u₂G + w₁g)/(u₂G) and (w₂G + u₁g)/(w₂G) both lie in f(ℕ), with coprime addresses, inside the triangle
2u₂w₂G + (u₁u₂ + w₁w₂)g ≤ N. Prime pairs are the type (1, u; 1, w) with g = 1.

### 32.2 Strata at a prime and the balance (✅ proved)

For a prime ℓ and n ≥ 2 exactly one holds: **S_∞(d)**: ℓ^d ∥ B_n (f(n) ≡ ∞); **S_1(d)**: ℓ^d ∥ Δ_n (f(n) ≡ 1); **S_0**: ℓ | A_n
(f(n) ≡ 0); **S_∗**: none (ψ(n) mod ℓ ∈ F_ℓ ∖ {0, −1}). Put λ_ℓ(n) = v_ℓ(ψ(n)): −d, d, 0, 0 respectively. For a prime n = p ≠ ℓ only
S_∞ (p ≡ 1) and S_∗ occur.

**Proposition 32.3.** On the line c: λ_ℓ(Y) = λ_ℓ(X) + v_ℓ(c). For odd ℓ the possible pairs (stratum of X, stratum of Y) are

| class of c at ℓ | pairs |
|---|---|
| ℓ ∤ uw(u − w) | (∞_d, ∞_d), (1_d, 1_d); (0, ∗) with ψ(Y) ≡ −c; (∗, 0) with ψ(X) ≡ −1/c; (∗, ∗) with ψ(Y) ≡ cψ(X), ℓ − 3 residue classes |
| ℓ \| u − w | (∞_d, ∞_d), (1_d, 1_d); (∗, ∗) with ψ(Y) ≡ ψ(X), ℓ − 2 residue classes; **S_0 does not occur on either side** |
| ℓ^γ ∥ u | (∞_d, ∞_{d−γ}) for d > γ; (∞_γ, 0 or ∗); (∞_d, 1_{γ−d}) for d < γ; (0 or ∗, 1_γ); (1_d, 1_{d+γ}) |
| ℓ^γ ∥ w | the mirror images (X and Y exchanged) |

and v_ℓ(u₂) = min(γ, d) if X ∈ S_∞(d), v_ℓ(u₂) = 0 otherwise (ℓ^γ ∥ u).
*Proof.* The balance is v_ℓ of ψ(Y) = cψ(X). If v_ℓ(c) = 0 the strata with λ ≠ 0 are matched with equal depth, and for λ = 0
reduction mod ℓ gives ψ(Y) ≡ cψ(X) in F_ℓ^×. S_0 is the class ψ ≡ −1. The pair (0, 0) is impossible on any line: ℓ | A_X and
ℓ | A_Y give ℓ | gcd(X, Y) (Lemma 32.1). If ℓ | u − w then c ≡ 1, so X ∈ S_0 ⟺ Y ∈ S_0, hence neither. If v_ℓ(c) = γ > 0 the cases
are λ(X) = −d < −γ, = −γ, ∈ (−γ, 0), = 0, > 0. The statement on u₂ is v_ℓ(u₂) − v_ℓ(w₂) = v_ℓ(B_X) − v_ℓ(B_Y). ∎

The lead "x ≡ 0 forces y ≡ 0 when ℓ | c − 1, so that stratum is forbidden" is the second row; precisely, forbidden is
v_ℓ(f(X)) > 0, not ℓ | X (ℓ | X with a prime p ≡ 1 (mod ℓ) dividing X is allowed, that X lies in S_∞ or S_∗).

### 32.3 The prime 2 (✅ proved)

At ℓ = 2 the stratum S_∗ is empty. **Lemma.** λ_2(n) ≥ 0 implies n even. (S_0: 2 | A_n | n. S_1: Δ_n even, so A_n, B_n odd and
v_2(f(n)) = 0, while odd n > 1 has v_2(f(n)) = −α(n) < 0.) For n = 2^k m, m odd: S_∞(α(m) − k) if k < α(m), S_0 if k > α(m), S_1 if
k = α(m).

**Proposition 32.4.** Let v = v_2(c). On the line c never λ_2(X) ≥ 0 and λ_2(Y) ≥ 0 together (both would be even), and:
- v = 0: X and Y are both in S_∞(d) with the same d ≥ 1, i.e. v_2(B_X) = v_2(B_Y) ≥ 1;
- v > 0: X ∈ S_∞(d) with d ≥ 1, and (i) d > v: Y ∈ S_∞(d − v); (ii) d = v: Y ∈ S_0, Y even, X odd, α(X) = v; (iii) d < v:
  Y ∈ S_1(v − d), Y = 2^k m with k = α(m), X odd, α(X) = d. In (i), (ii) 2^v ∥ u₂ and u₁ is odd; in (iii) 2^d ∥ u₂, 2^{v−d} ∥ u₁;
- v < 0: the mirror images.

*Proof.* Balance and the lemma; X odd in (ii), (iii) because Y is even. ∎

Corollaries. (a) The reviewer's lemma: odd X, Y have α(X) = α(Y) + v. (b) For even integer c, u₂ = B_X/B_Y is even: the 2-part of
c can move to the numerators (u₁) only through the thin family (iii), X odd with α(X) < v. (c) Odd–odd points on the line c
need α(X) ≥ v + 1, and their partner has Ω(Y) ≤ α(Y) = α(X) − v. (d) For odd c no point has an X or Y with λ_2 ≥ 0.

### 32.4 Heuristic local factors (🤔; assumptions stated)

**(a) ℓ | u − w against generic ℓ, odd ℓ.** Split a line into E (points with λ_ℓ ≠ 0: pairs (∞, ∞), (1, 1)) and the points
with λ_ℓ = 0. Assume
- (A1) *residue equidistribution*: in each population the stratum S_∗ is equidistributed over its ℓ − 2 residue classes, and
  the memberships of X and Y are independent given their classes. Then every admissible pair of classes of S_∗ carries the
  same expected number e of points; a pair with X ∈ S_0 carries τ_X e, with Y ∈ S_0: τ_Y e (τ = density of S_0 relative to one
  class of S_∗ on that side);
- (A2) E and e do not depend on the class of c in F_ℓ^× (for lines of comparable size).

By Proposition 32.3 a generic line has E + (ℓ − 3 + t)e points and a line with ℓ | u − w has E + (ℓ − 2)e, t = τ_X + τ_Y ∈ [0, 2]:

  R_ℓ = (E + (ℓ − 2)e) / (E + (ℓ − 3 + t)e).

- Prime pairs: S_0 and S_1 are empty and S_∞ has the weight of one class, so t = 0, E = e, R_ℓ = (ℓ − 1)/(ℓ − 2): the
  Hardy–Littlewood ratio (✅ as algebra; this is the unit–unit count x(cx − c + 1) ≢ 0 of the lead).
- Saturated population (all ℓ + 1 points of P¹(F_ℓ) equally dense): t = 2, E = 2e, R_ℓ = ℓ/(ℓ + 1) < 1.
- In general **R_ℓ > 1 iff t < 1**: the (c − 1)-half of S(c) is inherited only as far as the stratum S_0 (ℓ | A_n, which by
  Lemma 32.1 needs ℓ | n and ψ(n) ≥ 1/(ℓ − 1), impossible for primes n ≠ ℓ) is rarer than half a residue class per side. The
  special line gains one residue class of (∗, ∗) and loses the two classes (0, ∗), (∗, 0); coprimality forbids (0, 0).

**(b) ℓ^γ ∥ u (or w).** Not derived. The exact part is the last rows of Proposition 32.3: the line is the union of the
family with ℓ^γ in B_X/B_Y (X ∈ S_∞, contains all prime pairs) and the family with ℓ^γ in Δ_Y/Δ_X (Y ∈ S_1, y ≡ 1 (mod ℓ^γ),
impossible for prime Y), plus mixed ones for γ ≥ 2. Their relative weight needs the density of Ψ = ψ(ℕ) under B ↦ B/ℓ and
Δ ↦ ℓΔ, which I cannot derive. A crude independent-pool model (membership probability of Δ/B in Ψ = size law × stratum
weights, both measured on Ψ itself, 32.5) gives for ℓ ∥ c the log-factor ≈ 0.25, 0.40, 0.32 at ℓ = 3, 5, 7 (hand evaluation)
against 0.21, 0.27, 0.16 measured in sample: right sign and order, not a derivation; without the size law the same model
gives the wrong sign. A generic ℓ has neither family: this half of the dependence on c is a count of families, not a
coincidence of roots.

**(c) ℓ = 2.** By corollary (c) the odd–odd points of a line with v_2(c) = v are carried by the X with α(X) ≥ v + 1. Assume
(B1) the odd–odd points are thinned by exactly this admissibility, r_v = share of the odd X-population with α(X) ≥ v + 1,
and (B2) the other points are not affected. With s₀ the odd–odd share at v = 0:

  Φ_2(v) = 1 − s₀(1 − r_v),  odd–odd share at v: s₀ r_v/Φ_2(v).

**(d) Assembly.** L_{u/w}(N) ≈ 𝔄(u, w; N) · Φ_2(|v_2(c)|) · ∏_{odd ℓ | u−w} R_ℓ · ∏_{ℓ^γ ∥ uw, ℓ odd} T_ℓ(γ), with 𝔄 smooth in (u, w). Derived
(under A1, A2, B1, B2, with measured stratum densities): R_ℓ and Φ_2. Not derived: the archimedean factor 𝔄 (the growth
≈ N^0.97 and the trend c^−0.54) and T_ℓ (empirical: e^0.21, e^0.27, e^0.16 for ℓ = 3, 5, 7). Independence between primes is
assumed throughout. The X-population is not "integers up to a bound": the Farey bound is 2B_X + (c + 1)Δ_X ≤ N for integer c,
a condition on (B_X, Δ_X), and the stratum densities depend on the size of ψ (S_0 is absent for ψ < 1/(ℓ − 1)); they are
therefore measured on the line points or on Ψ, not derived.

**(e) Tautology check.** The formula for R_ℓ is the count of points of P¹(F_ℓ) for any two independent sets with the same
stratum densities; the ratio (ℓ − 2)/(ℓ − 3) of the (∗, ∗) classes is not specific to f. Specific are (i) the forbidden pair
(0, 0) (a random pair of sets with the same marginals would keep it and get E + (ℓ − 2 + τ_Xτ_Y)e), and (ii) the values of t,
which decide the sign. Nothing here explains *why* t is near 1.

### 32.5 Calibration (exploratory, in sample)

`scripts/probe10-calibration.wl`, output `data/probe10-calibration-output.txt`: the pool Ψ (the 84055 pairs B ≼ A with
A + B ≤ 4000, i.e. the forced line) and the 7902 points of the 43 integer-c lines of section 29 at N = 4000; no non-integer c.

- 🔬 Proposition 32.2 holds on all 7902 points. Prime c at N = 4000, (points with u₂ = 1, points with u₂ = c): c = 3: (112, 321),
  5: (188, 164), 7: (221, 92), 11: (157, 45), 13: (167, 39), 17: (153, 14), 31: (91, 12), 47: (92, 3), 59: (73, 2). The family with c in
  B_X/B_Y (which contains the prime pairs) decays fast, the family Δ_Y = cΔ_X, B_Y = B_X decays slowly; the trend c^−0.54 of the
  whole line is their mixture.
- Stratum pairs, generic lines against lines with ℓ | c − 1: ratio of (∗, ∗)/E = 1.42, 1.28, 1.10, 1.10 for ℓ = 5, 7, 11, 13
  (P¹ count (ℓ − 2)/(ℓ − 3) = 1.5, 1.25, 1.125, 1.1); t = 0.68, 0.99, 1.27, 1.32, 1.55 for ℓ = 3, 5, 7, 11, 13; hence
  R_ℓ = 1.058, 0.973, 0.979, 0.952, 0.958 (S(c) with elasticity 0.29 would give 1.22, 1.09, 1.05, 1.03, 1.03).
- Integer lines at N = 16000, log L on {1, log c, [3 | c], [3 | c − 1], [5 | c], [5 | c − 1], [7 | c], [7 | c − 1], min(v_2(c), 4)}:
  0.21, 0.10, 0.27, 0.03, 0.16, −0.01 (each ± 0.03), −0.04 ± 0.01 per level; R² = 0.979 against 0.924 for {1, log c, log S(c)}.
  So in sample the association with S(c) is carried by the primes dividing c, and its size does not fall with ℓ as log S does.
- Pool: density of Ψ in dyadic boxes 8 ≤ B, Δ < 1024 ≈ 0.85·B^−0.99·Δ^0.24 (R² = 0.98; flattens for Δ ≪ B, not a power law
  there). Stratum densities relative to Haar measure on P¹(ℤ_ℓ): (∞, 1, ∗, 0) = (1.71, 0.82, 0.82, 0.65), (1.47, 0.95, 0.95, 0.71),
  (0.84, 1.04, 1.04, 0.94) for ℓ = 3, 5, 7; on the side of small ψ (3Δ < B, all 1588 elements odd) S_0 is absent at ℓ = 3 and
  has density 0.34, 0.44 at ℓ = 5, 7. The product of pool marginals overestimates the pairs (0, ∗), (∗, 0) on the lines by
  about 1.5 (it predicts R_ℓ ≈ 0.91, 0.93, 0.89): the X–Y independence of an unconditioned pool model fails there, which is
  why t is taken from line points.
- 2-adic: odd–odd share by v_2(c) = 0, …, 4: 0.399, 0.395, 0.287, 0.194, 0.202. Small side of the pool: r_v = 0.90, 0.74, 0.52, 0.33,
  0.19, 0.08 for v = 1, …, 6, so with s₀ = 0.40: log Φ_2 = −0.04, −0.11, −0.21, −0.31, −0.39, −0.46 and predicted odd–odd shares
  0.38, 0.33, 0.26, 0.18. The reviewer's residuals (31.3, N = 6000): +0.03, 0.00, −0.04, −0.17 for v = 0, …, 3 (differences to
  v = 0: −0.03, −0.07, −0.20) and −0.40, −0.19 (v = 4), −0.15 (v = 5), −0.43 (v = 6). Same order; c = 32 is off.

### 32.6 Pre-registration of probe 10

**Out of sample.** The 234 non-integer lines of `data/probe6-pencil16000.m` were so far used only for one aggregate Spearman
(0.49 against S(u/w), section 31.3). Disclosures: the head of that file (counts up to N = 4000 for about 85 slopes) was
displayed while reading its format, not analysed; the primary script was dry-run with the outcome replaced by random numbers
(seen: 234 lines, all with L ≥ 30; class sizes); the census script was dry-run at N = 400, where one outcome line was displayed
by mistake (odd–odd share for v ≥ 3: 0.312 on 80 points). The thresholds below were in the scripts before and were not changed.

**Primary test** (`scripts/probe10.wl`, no new computation). L = length without the vertex, lines with L ≥ 30. OLS

  log L = β₀ + β₁ log u + β₂ log w + Σ_{ℓ=3,5,7} (a_ℓ[ℓ | u] + b_ℓ[ℓ | w] + d_ℓ[ℓ | u − w]) + κ₊ log Φ_2(v_2(u)) + κ₋ log Φ_2(v_2(w)),

with Φ_2 = 1, 0.96, 0.896, 0.808, 0.732 for v = 0, 1, 2, 3, ≥ 4 (32.5; fixed). The trend {1, log u, log w} is the only thing fitted
that is not a measurement of a predicted quantity. S(c) alone predicts a_ℓ = b_ℓ = d_ℓ (= 0.29 log((ℓ − 1)/(ℓ − 2)) = 0.20, 0.083,
0.053 with the in-sample elasticity) and κ = 0.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H46 | Primes dividing u lengthen the line, primes dividing u − w do not: A = mean_ℓ(a_ℓ − d_ℓ) > 0 (expected ≈ 0.17) | A ≥ 0.08 | A ≤ 0.03 | ✅ (0.161 ± 0.016) |
| H47 | The same for the denominator, a class never observed: Bm = mean_ℓ(b_ℓ − d_ℓ) > 0 (by the mirror symmetry of 32.3; size not derived) | Bm ≥ 0.08 | Bm ≤ 0.03 | ✅ (0.147 ± 0.018) |
| H48 | The factor at ℓ \| u − w is R_ℓ of 32.4 with the in-sample t: d_3 ≈ 0.055, (d_5 + d_7)/2 ≈ −0.025 | d_3 ∈ [−0.05, 0.13] and (d_5 + d_7)/2 ∈ [−0.10, 0.035] | d_3 ≥ 0.17 or (d_5 + d_7)/2 ≥ 0.06 | ✅ (0.047 ± 0.021; −0.007 ± 0.017) |
| H49 | The 2-adic loss has the size Φ_2 derived from the pool: κ₊ ≈ 1 (κ₋ reported only; no derivation for the denominator) | κ₊ ∈ [0.5, 1.5] | κ₊ ≤ 0.2 or κ₊ ≥ 2 | ⏸️ inconclusive (0.25 ± 0.13) |
| H61 | Fully specified predictors, trend refitted to each: M_T = Σ_ℓ (a⁰_ℓ([ℓ \| u] + [ℓ \| w]) + d⁰_ℓ[ℓ \| u − w]) + log Φ_2(v_2(u)) + log Φ_2(v_2(w)), a⁰ = (0.21, 0.27, 0.16), d⁰ = (0.055, −0.03, −0.02), against M_S = 0.29 log S(u/w) | RSS_T ≤ 0.90 RSS_S | RSS_T ≥ RSS_S | ✅ (0.65) |

**Census** (`scripts/probe10b.wl`, one new computation: N = 6000, slopes of height ≤ 30, per point ψ(X), ψ(Y) and parities;
raw data `data/probe10-census6000.m`). First the proved statements are checked on every point (Propositions 32.2–32.4,
Lemma 32.1(a)); a failure there would be an error in a proof. Hypotheses, on the non-integer lines, counts pooled over lines:

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H62 | Unit strata follow the P¹ count (A1, A2): ρ_ℓ = [(∗, ∗)/E on lines with ℓ \| u − w] / [(∗, ∗)/E on generic lines] = (ℓ − 2)/(ℓ − 3) | ρ_5 ∈ [1.3, 1.7] and ρ_7 ∈ [1.12, 1.40] | ρ_5 ∉ [1.2, 1.8] or ρ_7 ∉ [1.05, 1.5] | ✅ (1.54, 1.24) |
| H63 | The gain is cancelled by the S_0 classes: R_ℓ = (1 + (∗,∗)/E special) / (1 + (∗,∗)/E + cross/E generic) ≈ 0.97, 0.98 (ℓ = 5, 7), ≈ 1.06 (ℓ = 3) | R_5, R_7 ∈ [0.92, 1.03] and R_3 ∈ [1.00, 1.12] | R_5 ≥ 1.06 or R_7 ≥ 1.05 or R_3 ≥ 1.15 or R_3 < 0.95 | ✅ (0.975, 0.933, 1.021) |
| H64 | Odd–odd depletion on lines with even u (w odd), size from the pool: shares 0.38, 0.33, 0.26, 0.18 for v_2(u) = 1, …, 4 against 0.40 at 0 | share(v ≥ 3) ≤ 0.30 and share(0) − share(v ≥ 3) ≥ 0.08 | share(v ≥ 3) ≥ share(0) − 0.03 | ⏸️ inconclusive (0.317; difference 0.124) |

Numbering: H50–H53 of the first pre-registration commit (3f26c44) were renamed H61–H64 before any run, because
`lines-null-and-diamonds.md` uses H50–H60; labels only, no text or threshold changed. Between the thresholds a hypothesis
is inconclusive. The integer lines of the census are printed for comparison only (in sample).

### Results (probe 10)

Pre-registration 3f26c44, renumbering 3bc6dcb; both runs waited for a licence seat, nothing else happened in between.
Outputs `data/probe10-output.txt` (primary, 234 lines, none excluded), `data/probe10b-output.txt` (census: 33561 points on
277 lines at N = 6000, 265 s), raw `data/probe10-census6000.m`.

**Verification.** 🔬 Propositions 32.2, 32.3 (ℓ = 3, 5, 7, 11, 13), 32.4 and Lemma 32.1(a) hold on all 33561 census points
(integer and non-integer lines).

**Primary test** (non-integer lines, N = 16000; R² = 0.962, residual sd 0.11):

| ℓ | a_ℓ (ℓ \| u) | b_ℓ (ℓ \| w) | d_ℓ (ℓ \| u − w) | S(c) alone, elasticity 0.29 |
|---|---|---|---|---|
| 3 | 0.128 ± 0.021 | 0.091 ± 0.020 | 0.047 ± 0.021 | 0.20 |
| 5 | 0.239 ± 0.021 | 0.200 ± 0.021 | 0.009 ± 0.021 | 0.083 |
| 7 | 0.147 ± 0.023 | 0.183 ± 0.022 | −0.024 ± 0.024 | 0.053 |

κ₊ = 0.25 ± 0.13, κ₋ = 1.02 ± 0.19; trend log u: −0.457 ± 0.015, log w: −0.549 ± 0.012.

- **H46 ✅** A = 0.161 ± 0.016 and **H47 ✅** Bm = 0.147 ± 0.018: primes dividing the numerator or the denominator of c lengthen
  the line, primes dividing u − w do not. S(c) alone predicts 0 for both.
- **H48 ✅** d_3 = 0.047 ± 0.021, (d_5 + d_7)/2 = −0.007 ± 0.017, as R_ℓ of 32.4 predicts (0.055, −0.025) and 7 and 4 standard errors
  below the values of S(c) with elasticity 0.29.
- **H49 ⏸️** κ₊ = 0.25 ± 0.13, between the thresholds and close to the falsification bound 0.2: the derived size Φ_2 is not
  confirmed for even numerators. Trend-only residuals by v_2(u) = 0, …, 4: +0.02, +0.13, +0.11, +0.01, −0.15: no loss up to v = 3.
  For even denominators (no prediction made) −0.03, −0.15, −0.23 for v_2(w) = 1, 2, 3.
- **H61 ✅** RSS after the trend: 7.72 (nothing), 6.12 (S(c) alone), 3.98 (types and strata); ratio 0.65. Detrended variance
  explained 21 % against 49 %; Spearman 0.50 against 0.76. No coefficient of M_T was fitted on these lines.

**Census** (non-integer lines, N = 6000):

| ℓ | (∗, ∗)/E special | (∗, ∗)/E generic | cross/E generic | ρ_ℓ | P¹ count | t | R_ℓ |
|---|---|---|---|---|---|---|---|
| 3 | 0.192 | 0 | 0.168 | – | – | 0.87 | 1.021 |
| 5 | 1.271 | 0.827 | 0.503 | 1.537 | 1.5 | 1.22 | 0.975 |
| 7 | 3.353 | 2.706 | 0.958 | 1.239 | 1.25 | 1.42 | 0.933 |
| 11 | 6.174 | 5.867 | 1.131 | 1.052 | 1.125 | 1.54 | 0.897 |
| 13 | 10.72 | 9.047 | 1.483 | 1.185 | 1.1 | 1.64 | 1.016 |

- **H62 ✅** ρ_5 = 1.54, ρ_7 = 1.24: on the unit strata the lines with ℓ | u − w have one residue class more, with the same density
  per class (the prime-pair mechanism). ℓ = 11, 13 (not part of the criterion) scatter around the count: E is small there
  (≈ 240 and 125 points on the special lines), so ρ and R carry errors of 6–9 %.
- **H63 ✅** R_5 = 0.975, R_7 = 0.933, R_3 = 1.021: the gained class is cancelled by the two lost S_0 classes; t ≥ 0.87 everywhere
  and t grows with ℓ (0.87, 1.22, 1.42, 1.54, 1.64), towards the saturated value 2.
- **H64 ⏸️** odd–odd share 0.441, 0.417, 0.373, 0.362, 0.264 for v_2(u) = 0, …, 4 (w odd); v ≥ 3: 0.317 (above the 0.30 required),
  difference to v = 0: 0.124. The depletion exists and is weaker than derived (0.38, 0.33, 0.26, 0.18).

## 33. Reading of probe 10 (2026-11-27)

**What is established.** The dependence of the pencil lengths on the arithmetic of c is not the singular series of the
prime pairs. 🔬 (234 out-of-sample lines, N = 16000; 43 integer lines in sample) It is carried by the primes dividing u·w, with
log-factors 0.13–0.24 that do not fall with ℓ as log((ℓ − 1)/(ℓ − 2)) does, and it is absent at the primes dividing u − w
(ℓ = 5, 7) or small (ℓ = 3: 0.05). The correlation with S(c) (sections 29, 31.3: Spearman 0.6, "elasticity 0.3") is the
projection of this on log S(c): both grow with the number of small primes in uw(u − w). So the question "why do composite
solutions inherit S(c)" has the answer: they do not, except on one stratum.
- At ℓ | u − w (✅ structure, 🔬 sizes): the Hardy–Littlewood gain is present exactly where the lead located it, on the pairs
  with f(X), f(Y) both ℓ-adic units: one more residue class at the same density (H62). Prime pairs live only there and on
  (∞, ∞). Composite points also use the stratum S_0 (ℓ | A_n), which a line with ℓ | u − w cannot use at all (Proposition 32.3),
  and the two effects cancel (H63, H48) because S_0 is about as dense as half a residue class per side or denser (t ≈ 1 … 1.6).
- At ℓ | u or ℓ | w (✅ structure, 🔬 sizes, 🤔 no derivation of the sizes): the line is a union of families according to where
  the ℓ-part of c sits, in B_X/B_Y or in Δ_Y/Δ_X (Proposition 32.2); a generic prime offers one family. Post hoc
  (`scripts/probe10-posthoc.wl`, `data/probe10-posthoc-output.txt`): the share of the B-family on lines with ℓ ∥ u is 0.68, 0.41,
  0.24, 0.20, 0.12 for ℓ = 3, 5, 7, 11, 13, and on lines with ℓ ∥ w the mirrored family has 0.70, 0.41, 0.25, 0.22, 0.13; numerator
  and denominator behave alike. Prime pairs lie in the B-family only.

**What failed or stays open.**
- The size of the 2-adic loss is not derived. Proposition 32.4 (exact, verified) says where it sits: for even u the 2-part
  must go to B_X/B_Y and odd–odd points need α(X) ≥ v + 1. But assumption (B2) of 32.4(c) is wrong: post hoc (all census lines), the share of points
  with Y even in S_∞ rises with v (0.53, 0.56, 0.63, 0.67, 0.64 for v = 0, …, 4) while the odd–odd share falls (0.42, 0.40, 0.33,
  0.29, 0.24), and up to v = 3 the lines are not shorter (H49). The families (ii), (iii) of Proposition 32.4 are small (≤ 6 %
  each at v = 4). For even w the points with Y even thin out (0.41, 0.31, 0.16 for v = −1, −2, −3; Y must be even and 2-adically
  deeper than X) and X-even points appear (0.09, 0.15, 0.40); that κ₋ ≈ 1 is a coincidence of shape, not a confirmed derivation.
- c = 16 (and c = 8, which section 29 attributed to S(8)): qualitatively, 16 = 2⁴ has no odd prime (no second family) and the
  2-part cannot move to the numerators; the size −0.3 … −0.4 is not derived.
- The archimedean factor (growth ≈ N^0.97, trend ≈ u^−0.46 w^−0.55) and the sizes a_ℓ, b_ℓ, t are measured, not derived. The
  crude independent-pool model of 32.4(b) has the right sign only.
- Parity types (31.3: odd–odd points scale like prime pairs): consistent with the families (the B-family contains the prime
  pairs and decays fast in c, 32.5), not tested separately.
- One N for the census, one for the lengths; integer and non-integer lines agree (t = 0.63, 0.95, 1.28 against 0.87, 1.22, 1.42:
  the same order, larger on the non-integer lines).

**Open directions** (each passed the gate: parameter dependence, why not known, channel).
- *Family weights at ℓ | uw.* The share of the B-family, 0.68, 0.41, 0.24, 0.20, 0.12, is 2.7 to 1.7 times the Haar mass 1/(ℓ + 1) of
  S_∞. It is a statement about the density of Ψ = ψ(ℕ) under B ↦ B/ℓ against Δ ↦ ℓΔ, i.e. about P(B ≼ B + Δ), measured on
  the pool as ≈ 0.85·Δ^0.24/B. Speculative: needs the pool law at larger N and by v_ℓ(B) before any attempt at a proof.
- *t(ℓ) → 2.* If S_0 becomes as dense as a residue class for large ℓ, R_ℓ tends to ℓ/(ℓ + 1) from below 1: lines with a large
  prime in u − w would be slightly *shorter*. Measurable only through strata (the effect is ≤ 1/ℓ); needs larger N for ℓ ≥ 11.

**Considered and rejected.**
- Pool marginals with X–Y independence as a model of the cross strata: overestimates (0, ∗), (∗, 0) by about 1.5 (32.5).
- Φ_2 from thinning the stock of odd X (B1, B2): B2 fails (above).
- Reading the residual association with S(c) as a local factor of composite solutions (sections 29, 31.3): replaced by the
  families at ℓ | uw.

## 34. Follow-up of 2026-11-26/27: summary, withdrawn readings, open directions

Three independent passes: an adversarial review (section 31), the local structure of the pencil lines (sections 32–33,
probe 10) and the lines against the null with the diamonds (`lines-null-and-diamonds.md`, probes 11, 11a, 11c, 12).
Hypotheses H46–H49 and H61–H64 are in section 32, H50–H60 and H65 in `lines-null-and-diamonds.md`; every test was
pre-registered in its own commit (3f26c44, 1fb75d2, 2ceb6a6), deviations are listed where they occurred.

**Withdrawn or corrected readings of sections 21–30.**

| Where | Earlier statement | Now |
|---|---|---|
| 30, notes | basis {p/(p − 1)}, lattice not found in the literature | known: Kagey–Delanoy 2020 (Math.SE 3632156), OEIS A334230/A334231, Leka 2026 (31.4). Not found: comparison with gcd, the charts, the coprime-pair parametrisation, the lines |
| 25, notes Prop. 4.3(iv) | X has a partner on line c iff B ≼ B + c(A − B) | plus equality of e_p at every p \| X (coprimality); most integer solutions are not coprime (31.1) |
| 29 (duality) | length of the pencil line c = \|Ψ ∩ cΨ\| | false (coprimality; 31.1); the energy inequality max r ≤ E^{1/2} is empty (`lines-null-and-diamonds.md` 1.5) |
| 29, H45 | pencil lengths follow the singular series S(c); composite solutions inherit its local factors | ❌ as a mechanism (probe 10): no dependence on the primes of u − w (net factor 1.02, 0.975, 0.93 at ℓ = 3, 5, 7), dependence on the primes of u·w through a different mechanism (two families of solutions, 32.2, 33). The correlation with S(c) is a projection |
| 29 | c = 8 is weak because S(8) is small | same phenomenon as c = 16: a pure power of 2 has no odd prime and so no second family; size not derived (33) |
| 27, 28 | 0.7 = depletion (product-set rigidity, sum–product) + the null's fluctuation bonus; the longest lines of the two sets are different lines | the sum–product channel does not match (truncations of A have near-maximal doubling and near-minimal multiplicative energy); the longest actual line at N = 140 is among the null's top lines; no mechanism is established (`lines-null-and-diamonds.md` 1.2, 7) |
| 28, 31.3 | depletion ≈ 2/3, possibly a support artefact | replicated: 0.66–0.73 against null C in both charts (N = 100–140, 20 replicates), 0.74–0.80 against a null respecting m ≤ a; on fixed lines 0.55–0.61 at N = 1600, no fading. The support confound does not explain it; the split by line family of 31.3 was an artefact (H56 ❌) |
| 26 | diamonds: lower ends r/2; X = 65; "approached only through X with many prime factors" | the gaps end at the first points above the tips (96/287, …); the second diamond belongs to X₀ = 49; the first point above (1/2, (p − 1)/(2p)) is at height ≍ 1/N, within a factor 1.6 of the bound (p − 1)/(2pN) (probe 12) |
| 21 | no finiteness theorem applies | Beukers–Schlickewei applies to the P-smooth part with a constant 2^{16π(P)+16}, useless here |
| 18 (H35) | ✅ | ⏸️ by the letter (0.097 < 0.10 at N = 100; 31.2) |

**New statements** (proofs at the places cited).
- ✅ Normal form (32.1): with ψ(n) = Δ_n/B_n in lowest terms, the Farey point of a coprime pair (X, Y) has
  sgcd(k, q − k) = lcm(B_X, B_Y) and q = lcm(B_X, B_Y)(f(X) + f(Y)); on the line c = u/w every point has a type
  u = u₁u₂, w = w₁w₂ with B_X/B_Y = u₂/w₂, Δ_Y/Δ_X = u₁/w₁; prime pairs are the type u₁ = w₁ = 1.
- ✅ Local balance and strata (32.2, 32.3): v_ℓ(ψ(Y)) = v_ℓ(ψ(X)) + v_ℓ(c); the pair "ℓ divides the numerators of f(X) and
  f(Y)" never occurs; for ℓ | u − w neither numerator is divisible by ℓ; the prime 2 for all parities (contains the
  reviewer's lemma α(X) = α(Y) + v_2(c)).
- ✅ Rigidity (`lines-null-and-diamonds.md` L4): inside a denominator class the actual arrangement is the only
  permutation of the values with m ≼ a and m ≼ 1 − a. Every comparison with a shuffle measures how far the shuffle
  leaves the lattice support; the ratios rise to exactly 1 along the nulls C → S → R → X.
- ✅ Ray bound (L3), E^×({1..M}) = Σ c_m ⌊M/m⌋² ~ (12/π²) M² log M (1.2), the diamond bound (D5).
- ✅ Ionescu's order is ≼ on primes; the primes are not a lattice under it ({3, 5} ↦ 31, 61); (ℕ, ≼) is a
  non-distributive lattice with the integer join of 31.1.

**Open directions** (gated; details in section 33 and `lines-null-and-diamonds.md` 7).
- *Is 0.7 a constant?* Measure ρ beyond N = 140 by enumerating lines of bounded height (the known top lines have
  coefficients ≤ 59) instead of the pair table. Answerable with the existing tools.
- *Family weights at ℓ | uw* (speculative): the share of the B-family, 0.68, 0.41, 0.24, 0.20, 0.12 for ℓ = 3, …, 13, needs the
  law of P(B ≼ B + Δ) on the pool at larger N before any attempt at a derivation.
- *One question in three places* (speculative, no technique known): the density of Pratt containments between
  integers in an affine relation — pencil lines (B ≼ B + cΔ), fixed generic lines (≈ 0.6 of the shuffle
  expectation), the tip gap ((p − 1)t ≼ pt − 1). Would need a joint model of the Pratt coordinates of n and n + j.

**Considered and rejected:** sum–product rigidity, S-unit bounds, incidence bounds, pair bookkeeping, the support
confound and the ray count as explanations of the depletion; a special closing rate of the diamonds or a link to the
distribution of φ(n)/n; S(c) as a local factor of composite solutions; the size of the v_2(c) loss from thinning of
odd X alone (H49, H64 ⏸️). Reasons at the cited places.

## 35. Jan's shot: the side g = 1 − a of the median triangle (2026-11-27, exploratory, not pre-registered)

Jan: `Select[FareySequence@101, SuperparticularMedian[#, 1 - #, 1] == 1 - # &]`, and the ratios of the running products
of the selected fractions, `Table[Times @@ Select[FareySequence@k, …], {k, 1, 22}] // Log // Differences // Exp` =
1/2, 1/3, 1, 3/25, 1, 1/7, 1, 5/9, 1, 126/14641, 1, 35/2197, 1, 1, 1, 9/289, 1, 77/6859, 1, 11/21, 7/22.
Checks: `scripts/check-median-side.wl`, `check-median-side-2.wl` (each statement checked once to try to refute it).

**The predicate (✅ proved; F_120).** For a = k/q in lowest terms, b = q − k, t = a/(1 − a) = k/b, the following are equivalent:
1. g(a) = 1 − a, i.e. med(k, b, q) = b (Theorem 1 of section 21);
2. b lies between k and q in the lattice: every e_p(b) is between e_p(k) and e_p(q);
3. d(k, q) = d(k, b) + d(b, q) for the distance d = number of Signed factors: a shortest path from k to the sum q
   passes through the other summand;
4. e_p(t) · e_p(t + 1) ≤ 0 for all p (section 2), i.e. med(t, t + 1, 1) = 1: Jan's same-sign gcd of t and t + 1 is 1;
5. T(t) and T(t + 1) have coprime numerators and coprime denominators.
*Proof.* 1 ⟺ 2 ⟺ 3 are the definition of the median and its metric characterisation. Dividing by b, 2 says that 1 is
between t and t + 1, which is 4; 5 is 4 read through T. ∎
In Jan's chart this is the forced line g = 1 − a. The three sides g = a, g = 1 − a, g = 1 (median ≡ k, ≡ b, ≡ q at every
prime) have 342, 342 and 96 points in F_200 (of 12231).

**Corollary (✅).** 1/q satisfies the predicate iff q is prime: then b = q − 1 must lie between 1 and q, i.e. q − 1 ≼ q
(Proposition 5.1 of the notes). So this is the Pratt recursion again, not a new primality criterion.

**The ratios.** The k-th ratio is r(q) = ∏_{k ∈ K_q} k/q with K_q = {k coprime to q : q − k between k and q}: the product of
the new fractions of denominator q. r(q) = 1 iff K_q = ∅. For a prime p, 1 ∈ K_p, so r(p) ≠ 1 with denominator p^{|K_p|}
(126/14641 = 1·3·6·7/11⁴). It is not a prime indicator: 9, 21, 22, 25, 26, 33, … have K_q ≠ ∅, and the share of such
composite q is 🔬 0.39, 0.42, 0.45, 0.46 in the ranges 2–100, 101–200, 201–400, 401–800. The mean of |K_p| grows (3.8, 6.4, 7.5,
9.4 in the same ranges); K_p = {1} only for p = 2, 3, 7 up to 400. |S_N| = 57, 137, 342, 828, 2046 for N = 50, …, 800 (local
exponents 1.27–1.32), a falling share of F_N. Of the 828 points with q ≤ 400, 88 have b = k ∧ q and 491 have a < 1/2.

**Lemma (✅ proved; odd primes ≤ 1000).** (p + 1)/2 ∈ K_p ⟺ e_2(p + 1) ≤ e_2(p − 1) (e_2 = OEIS A064415); true for 76 % of
the primes ≤ 1000. *Proof.* b = (p − 1)/2, k = (p + 1)/2: e(b) = e(p − 1) − e(2) and e(p) = e(p − 1) + δ_p, so b is between
k and p at every prime other than 2 trivially, and at 2 the condition is e_2(k) ≤ e_2(b) = e_2(p − 1) − 1. ∎

**Theorem 2 of section 21 is T itself (✅; F_120).** X/Y = T(a/(1 − a)) in lowest terms: t = x/y = f(X)/f(Y) = f(X/Y) and
f = T⁻¹ is multiplicative. So the coprime-pair parametrisation is the automorphism T applied to t = a/(1 − a), written in
lowest terms, together with m = 1/(f(X) + f(Y)). This removes it from the list of statements "not found in the literature"
as a separate result.

**Reading and plan.** Every object of this session is the Pratt lattice read on an additive triple (k, b, k + b):
the meet chart is the minimum of k and b, Jan's chart the median of the triple, the lines are affine relations, the
path is subtraction, this predicate is "the median is b everywhere". The classical counterpart is
gcd(k, b) = gcd(k, k + b); here neither it nor the weaker k ∧ b ≼ k + b holds (3 ∧ 7 = 3 ⋠ 10). Plan, agreed with Jan:
lines parked; (1) a control with the twin basis {(p + 1)/p} to separate what is generic for unitriangular automorphisms
from what is specific to p − 1; (2) symbolic: types of additive triples, K_p from the tree of p − 1; (3) Leka's texts read
in full for what they say about addition; (4) one pre-registered count only if (2) produces a number.
Considered and rejected: r(q) as a primality test (tautology, corollary above); a link to abc (radicals against a
recursion through p − 1: different channels); proving densities (as hard as independence of the factorisations of k and
k + b).

## 36. Additive triples in the lattice: tripod form, the two charts as sections, the size of the meet (2026-11-27, symbolic)

Not pre-registered; each statement checked once to try to refute it (`scripts/check-triple-tripod.wl`,
`data/check-triple-tripod-output.txt`). k, b coprime, q = k + b, t = k/b, μ = med(k, b, q), F = e_2 (OEIS A064415).

**Tripod form (✅; F_120; a general fact about medians, nothing specific to this basis).** Put (α, β, γ) = (k, b, q)/μ. Then
α + β = γ and med(α, β, γ) = 1, i.e. at every prime at most one of the three has a positive and at most one a negative
coordinate (T α, T β, T γ have pairwise coprime numerators and pairwise coprime denominators). Conversely a pair of
positive rationals (α, β) with med(α, β, α + β) = 1 comes from exactly one a = α/(α + β). So

  **Jan's chart is the chart of median-primitive triples: a = α/γ, g = 1/γ, and (a/g, (1 − a)/g) = (α, β).**

Its forced lines are α, β or γ fixed, its sides g = a, g = 1 − a, g = 1 are α = 1, β = 1, γ = 1 (section 35 is β = 1). Both
charts are sections of the rays of ℚ>0²: t ↦ (t, 1)/λ(t) with λ homogeneous of degree 1, λ = gcd (classical coprime
pairs), λ = t ∧ 1 (meet chart, section 21), λ = med(t, 1, t + 1) (Jan's chart). The d-distances from μ to k, b, q are the legs
of the tripod; d(k, b) = d(k, μ) + d(μ, b). 🔬 Mean legs over a < 1/2 in F_200: 3.3, 2.4, 2.9.
*Proof.* Homogeneity of the median, and "median of three numbers is 0" ⟺ no two of them have the same strict sign. ∎

**The side β = 1 as non-cancellation (✅).** b is between k and q iff T(q/k) = T(q/b) · T(b/k) without cancellation
(section 35, form 5). Classically (T = id) this happens only for b = 1.

**K_p, the divisor family (✅; odd p ≤ 541).** For a prime p and d | p − 1, d > 1: b = (p − 1)/d belongs to K_p iff
e_r(p − b) ≤ e_r(b) at every prime r with e_r(d) > 0 (d = 2 is the lemma of section 35). *Proof.* e(b) = e(p − 1) − e(d) and
e(p) = e(p − 1) + δ_p; where e_r(d) = 0 the middle value equals the upper one. ∎ 🔬 Of the 667 elements of K_p for p ≤ 541,
173 have b | p − 1 and 523 have b ≼ p − 1.

**The meet of two integers is large (✅ proved; coprime 2 ≤ k < b ≤ 300, n ≤ 20000).**
1. F(n) ≥ log₃ n for all n ≥ 1. *Proof.* F is completely additive with F(2) = 1, F(p) = F(p − 1) = 1 + F((p − 1)/2) for odd p;
   by induction F(p) ≥ 1 + log₃((p − 1)/2) = log₃(3(p − 1)/2) ≥ log₃ p. ∎ (Erdős–Granville–Pomerance–Spiro 1990, eq. (1.1), attribute ⌈log n/log 3⌉ ≤ k(n) to Pillai 1929, k = number of
   iterations of φ, F = k for even n and k − 1 for odd n; for odd n the bound here is slightly stronger than (1.1) read directly.)
2. k ∧ b ≥ 2^{min(F(k), F(b))} ≥ min(k, b)^{log 2/log 3} (exponent 0.6309…), with equality for (3, 4) and for k = 3^i against
   suitable powers of 2. *Proof.* e_2(k ∧ b) = min(F(k), F(b)), and an element of A is at least 2^{e_2}. ∎
3. Hence k ∧ b = v forces min(k, b) ≤ v^{log 3/log 2}: a fixed value of the superparticular gcd has a bounded smaller
   argument (cf. the tally of section 14), and in the meet chart q·m(a) ≥ (q·min(a, 1 − a))^{0.63}. The same bound holds for
   μ = q·g(a), since e_2(μ) is the median of F(k), F(b), F(q).
🔬 Typical size: log(k ∧ b)/log k has quartiles 0.85, 0.91, 0.97 (k ≥ 100, b ≤ 300), log μ/log q has mean 0.89 (F_200);
F(n)/log n has mean 1.21 for 1000 ≤ n ≤ 20000, so the 2-part 2^{F(n)} of n is about n^{0.84}.

**Reading.** In these coordinates an integer is mostly its 2-coordinate, and the superparticular gcd of two integers is,
to first order, 2^{min(F(k), F(b))}: nearly as large as the smaller number, where the ordinary gcd of a coprime pair is 1.
So the first-order question behind "addition against the lattice" is the joint behaviour of the completely additive
function F on k, b and k + b (F(p) = F(p − 1); the function of Shapiro and Erdős–Granville–Pomerance–Spiro). The side
condition at the prime 2 is "F(b) between F(k) and F(k + b)", and the lemma on (p + 1)/2 uses F alone. What the odd
coordinates add on top of F is the second-order question. Status of both: open; literature on F(n), F(n + 1) to be read
before anything is claimed.

## 37. Control with other bases and second literature pass: what is generic, what is Pratt, what was known (2026-11-27)

Details, proofs and the pre-registered runs (H66–H82; pre-registration e3ecf1c, results 50a653d) are in `twin-control.md`.
Systems: **P** = {p/(p − 1)}; **W** = the twin {(p + 1)/p}; **R** = a random triangular basis {p/n_p}, n_p uniform in
[⌈p/2⌉, p − 1], one seed. Properties: G0 any basis; G1 generators > 1; G2 "prime over integer" (equivalently the numerator
of f(n) divides n); G3 superparticular generators. P is the only basis with G2 and G3; W has G3 and the mirror of G2
(the denominator of f(n) divides n).

**Generic (✅ by proof, G0 or G1).** The lattice, T, both charts and the parametrisation, the tripod form (section 36), the
side predicate in all five forms (section 35), rigidity (L4), the types and the local balance (32.1, 32.2), m ≤ min(a, 1 − a).
**Generic for G2 (✅).** Integers in the positive cone, integrality of the meet, gcd | a ∧ b, the dichotomy
a ∧ b = gcd ⟺ divisibility, (ℕ, ≼) a lattice, sgcd(k, q − k) = lcm(B_X, B_Y). In W these fail for the meet and hold in mirrored
form for the join (2 ∧′ 5 = 5/3, 2 ∨′ 5 = 6). General form: k ∧ b = lcm(B_X, B_Y)/gcd(A_X, A_Y) in any basis.
**Specific to P (mirrored in W, absent in R).** (i) n ≼ n + 1 ⟺ n + 1 prime, with the corollary of section 35 and K_p (in W:
n ≼′ n + 1 ⟺ n prime or n = 1; in R only when n_p = p − 1); (ii) ψ(p) = 1/(p − 1), hence prime pairs as linear relations;
(iii) the forced factor 2 of p − 1: F(n) ≥ log₃ n and the bound k ∧ b ≥ min(k, b)^{0.63} of section 36 (R: only k ∧ b ≥ 2; W: no
lower bound, 2 ∧′ 5^j = 2(5/6)^j → 0).

**Numerical verdicts (🔬 N = 100, 140 for lines, N ≤ 2000 for the pencil; one seed of R; "generic" = also in R and/or W).**

| Finding | P | R | W (join chart) | Verdict |
|---|---|---|---|---|
| longest generic line / null C, meet chart | 0.71, 0.69 | 0.63, 0.59 | 0.87, 0.83 | **generic** (H66–H69 ✅; W ⏸️) |
| per-line depletion T1 against null C | 0.69, 0.66 | 0.63, 0.61 | 0.73, 0.71 | **generic** |
| longest pencil line Λ/N at N = 2000 | 0.111 | 0.089 | 0.161 | linear growth generic for integral charts (H74 ✅) |
| pencil lines / shuffle expectation, c = 4 … 10 | 1.87 | 1.08 | 2.38 | **specific to superparticular bases** (H78 ❌) |
| weak line c = 8 (relative to neighbours) | 0.64 | 0.60 | 0.70 | **generic** (H77 ❌) |
| \|S_N\| local exponents (side g = 1 − a) | 1.27–1.32 | 1.34–1.54 | 1.19–1.31 | generic |
| log(k ∧ b)/log k, median | 0.91 | 0.78 | 0.96 | large in all three (H82 ⏸️) |

In the twin *meet* chart (not integral: 88–91 % of the values are non-integral) lines are provably finite
(`twin-control.md`, Proposition 1: B_X | u₁, B_Y | u₂ on u₁x + u₂y = w) and the longest has 5 points: integrality is what makes
long lines possible.

**Consequences for earlier sections.**
- The 0.7 and the per-line depletion are not a property of the Pratt basis: a random triangular basis shows them more
  strongly. With rigidity (L4, generic) they are a statement about shuffling values of *any* integral lattice chart inside
  denominator classes. The search for a Pratt mechanism of the 0.7 (sections 5–20, 27–28) is closed on that ground.
- Sections 33, 34: the reading of the short lines c = 8, 16 ("a pure power of 2 has no second family; the 2-part cannot
  move to the numerators") is **withdrawn**: the same dip appears in R, where 2 is not special and the 2-adic statements
  of 32.3 fail; part of it is already in the shuffle expectation. The dependence on the primes of u·w (probe 10) was not
  retested in the controls; the profile over c = 2 … 10 has rank correlation 0.87, 0.78 with P's.
- What remains specific in the numbers is the excess of the pencil lines over the shuffle (about 2 in P and W, 1.08 in R),
  carried by composite points too (1.3–2.3 without the prime pairs).

**Literature, second pass (sources read by the agent as stated in its report; Leka's long text by keyword only).**
- **Erdős, Granville, Pomerance, Spiro**, *On the normal behavior of the iterates of some arithmetic functions* (1990),
  pp. 181–183: F_q for every prime q is e_q; (2.30) F_p(n) = v_p(n) + Σ_q v_p(q − 1) F_q(n); (2.31) log n = Σ_p F_p(n) log(p/(p − 1));
  (2.34) F_p(n) ≤ log n/log p. **So the coordinates and the basis identity on integers date from 1990**, before Delanoy 2020
  and Leka 2026; section 31.4 is corrected by this. Conditionally (Elliott–Halberstam-type hypotheses) F has normal order
  α log n with α not evaluated; our 0.84 = α log 2 with α ≈ 1.21 empirically. Nothing found there on F(n) against F(n + 1).
- **Leka**, third text (*Sequence of Graphs and the Riemann Hypothesis*, 26 March 2026), missed in 31.4: m_2(n) ≥ 1 and
  2 ≤_P b (Lemma 5.2, Prop. 5.3), the cover theorem a ≺_P b ⟺ b/a = q/(q − 1) (Thm 5.8), the distance
  d(a, b) = Σ |m_p(a) − m_p(b)| with a hypercube embedding (Thm 5.12, Cor. 5.14), p − 1 ≺_P p (Prop. 8.1). His Lemma 4.3
  "gcd(a, b) ≤_P a + b" (tropical text) concerns the ordinary gcd; his Remark 16: "there is no comparably simple rule
  involving the ordinary sum a + b".
- **Ionescu's question** (arXiv:1407.6659 §2.2: "whether it is a lattice"; journal version NNTDM 21 (2015) 1–9 per a search
  result): no published answer found (citing papers are his own; three searches). The counterexample {3, 5} ↦ 31, 61 stands.
- **OEIS:** no entries for |K_p|, the denominators with K_q ≠ ∅, or n ∧ (n + 1) = 1, 2, 2, 4, 4, 6, 4, 4, 4, 10, 8, 12 (5 queries).

**Not found in the literature after both passes:** the dichotomy a ∧ b = gcd ⟺ divisibility (else ≥ 2 gcd); non-distributivity
of (ℕ, ≼) and the integer join; the converse half of "n ≼ n + 1 ⟺ n + 1 prime" as a stated result; the median, the two charts
and T(k/b) = X/Y; betweenness and the tripod form on additive triples; the failure of k ∧ b ≼ k + b; the bound
k ∧ b ≥ min(k, b)^{log 2/log 3}; anything on the coordinates of n and n + 1 jointly; an answer to Ionescu's question. Novelty of
the control statements (G0–G3 classification, twin Proposition 1) was not checked.

**Open directions** (gated).
- *F on additive triples* (first-order form of "addition against the lattice", section 36): the joint behaviour of the
  completely additive F on k, b, k + b. Channel: F is the EGPS function, its one-variable theory is conditional on
  Elliott–Halberstam; a two-variable statement is out of reach as a theorem. Speculative; a falsifiable heuristic
  (independence of F(n) and F(n + 1) after centring) would need a pre-registered test.
- *Why superparticular pencils exceed the shuffle by a factor ≈ 2* (P and W, not R): the one numerical feature that
  survived the control. Would need the family weights of section 33 in all three systems first.
**Considered and rejected:** a Pratt mechanism for the 0.7 (generic); the 2-adic reading of c = 8, 16 (generic dip);
measuring "is 0.7 a constant" beyond N = 140 as a question about this basis (it is a question about integral lattice charts).

## 38. F on consecutive integers: exact layer, a branching heuristic, pre-registered probe 13 (2026-11-27)

Jan: "nejzajímavější směr je 3. společné chování F na k, b, k+b nebo nějaká jednodušší související varianta";
theory first, nothing published outside the repository. F = e_2: completely additive, F(2) = 1, F(p) = F(p − 1).

**Gate.**
- *Where does addition enter at all?* e(n) = v(n)·M with M the matrix of rows e(r), r prime, and for a coprime triple the
  valuation vectors v(k), v(b), v(k + b) have disjoint supports. So the lattice read on an additive triple is the classical
  factorisation of the triple pushed through M; the only place where addition enters M is its own recursion
  e(r) = δ_r + e(r − 1), i.e. the triples (1, r − 1, r) with r prime. The question therefore splits into (i) the one-variable
  law of F on shifted primes (the EGPS problem, conditional there), and (ii) independence of the factorisations of
  n and n + 1 (classical heuristics; theorems only for small additive functions). Neither is specific to triples.
- *Simplest variant that still contains everything:* the pair (n, n + 1), i.e. D(n) = F(n + 1) − F(n) = e_2((n + 1)/n), the
  2-coordinate of the superparticular ratio itself. D(p − 1) = 0 for every prime p is the Pratt-specific atom.
- *Why not known?* EGPS treat the mean and normal order of F; nothing on F(n) against F(n + 1) was found in their text
  (OCR search only), nor a statement on the size of the fluctuations. Not checked beyond that; no novelty claimed.
- *Channel.* Statistics of F are probabilistic number theory; exact statements are available only for the algebraic
  layer below. A theorem on the joint law is out of reach; what can be done is an explicit heuristic with numbers
  that can fail.

**Exact layer (✅ proved; checked in `scripts/probe13-F-consecutive.py` for n ≤ 20000).** Let φ*(n) = ∏_{p^a ∥ n} (p − 1)^a.
1. *Orbit formula.* e(n) = Σ_{j ≥ 0} v(φ*^j(n)) and T(n) = ∏_{j ≥ 0} φ*^j(n): the coordinates are the valuations summed along
   the orbit n → φ*(n) → … → 1, the address is the product of the orbit. In particular F(n) = Σ_j v_2(φ*^j(n)).
   *Proof.* e(n) = v(n) + e(φ*(n)) because e(p) = δ_p + e(p − 1) and both sides are completely additive. ∎
   (This is the recursion (2.30) of EGPS unrolled; f(n) = n/φ*(n).)
2. *Exponent and mantissa.* n = 2^{F(n)} · ω(n) with ω(n) = ∏_{r odd} (r/(r − 1))^{e_r(n)} ≥ 1 completely multiplicative,
   ω(2) = 1, ω(p) = ω(p − 1) · p/(p − 1); 2^{F(n)} ≤ n ≤ 3^{F(n)}, with equality exactly at powers of 2 and of 3.
3. *Sum.* For k ≤ b: log₃(2^{F(k)} + 2^{F(b)}) ≤ F(k + b) ≤ log₂(3^{F(k)} + 3^{F(b)}), hence
   (log 2/log 3) · F(b) ≤ F(k + b) ≤ (log 3/log 2) · F(b) + 1. Equality would need k, b powers of 2 and k + b a power of 3
   (or conversely), so by Mihăilescu-type finiteness the constants are not attained beyond small cases (1 + 2 = 3, 1 + 8 = 9,
   1 + 3 = 4, 3 + … ); the true extremal behaviour is open.
4. *Consecutive integers.* D(n) = F(n + 1) − F(n) = log₂(1 + 1/n) − log₂(ω(n + 1)/ω(n)); D(p − 1) = 0 for p prime;
   F(p + 1) − F(p − 1) = D((p − 1)/2) for odd p (so the lemma of section 35 concerns D at m with 2m + 1 prime).

**Heuristic (🤔; not a derivation of constants).** Write h(n) = F(n) − α log n. For a prime p, h(p) = h(p − 1) + O(1/p), and
h(p − 1) is the sum of h over the prime factors of p − 1. If the factorisation of p − 1 is that of a random even integer
with the usual local densities, then (a) the mean is self-consistent for one value of α only (the EGPS constant), and
(b) a variance proportional to log n is self-consistent: Var h(n) = Σ_i c · log P_i = c · log n over the prime factors P_i of n.
The innovation at each node of the tree is the random multiplicity of the small primes in p − 1 (each with its fixed
h(2) ≈ 0.16, h(3) ≈ −0.33, h(7) ≈ −0.35, …), and the tree has of order log n nodes. Prediction: **the fluctuations of F
are of order √(log n), not √(log log n)** as for ω(n) or any additive function with bounded values on primes; and
D(n), a difference of two nearly independent such fluctuations, has ties with probability of order 1/√(log n) apart
from the atom of the primes (1/log n), so most ties are eventually accidental.

**Probe 13** (`scripts/probe13-F-consecutive.py`, sieve to 2·10⁷; one dry run at 2·10⁵ with all statistics suppressed,
to test the code). Windows W_j = [10^j, 2·10^j), j = 3, …, 7; residuals from a least-squares line in log n inside each window.
Seen before this pre-registration: mean F(n)/log n = 1.21 for 10³ ≤ n ≤ 2·10⁴ and P(F(p + 1) ≤ F(p − 1)) = 0.76 for p ≤ 1000
(section 35, 36); nothing else about D or the variance.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H83 | Var of the residual of F grows linearly in log n | R = (V_7 − V_6)/(V_4 − V_3) ≥ 0.8 (linear gives 1) | R ≤ 0.65 (log log gives 0.535, bounded gives ≈ 0) | ✅ (1.03) |
| H85 | F(n) and F(n + 1) are nearly independent beyond parity | \|corr\| of parity-centred residuals at n, n + 1 in W_7 ≤ 0.1 | ≥ 0.2 | ✅ (+0.009) |
| H86 | Away from primes the ties are those of a lattice Gaussian | in W_7, for n even and for n odd, n + 1 composite: observed P(D = 0) / [exp(−Δ²/2σ²)/(σ√(2π))] ∈ [0.8, 1.25] (Δ, σ = mean, sd of D in the class) | either ratio outside [0.67, 1.5] | ✅ (1.01, 1.02) |
| H87 | F(p + 1) − F(p − 1) is symmetric about 0, so the 76 % of section 35 is (1 + P(tie))/2 | primes in [10⁶, 2·10⁷): \|P(≤ 0) − (1 + P(= 0))/2\| ≤ 0.01 | ≥ 0.03 | ✅ (+0.004) |

(H84 is not used.) Priors: H83 linear (the heuristic); H85 slightly negative correlation (the Kubilius covariance of
"p | n" and "p | n + 1"); H86 holds; H87 holds (p − 1 and p + 1 are exchanged by p ↦ −p in every residue ring).
Readouts without criterion: slopes (estimates of α), V_j and V_j/log, P(D = 0) and sd(D) per window, the share of ties
with n + 1 prime, the distribution of D in W_7.

### Results (probe 13)

Output `data/probe13-output.txt` (14 s). Exact layer: orbit formula and 2^F ≤ n ≤ 3^F hold for n ≤ 20000.

| window [10^j, 2·10^j) | j = 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|
| slope of F in log n | 1.154 | 1.210 | 1.2185 | 1.2198 | 1.2200 |
| V_j (variance of the residual) | 0.399 | 0.509 | 0.621 | 0.733 | 0.845 |
| sd of D(n) | 0.93 | 1.03 | 1.13 | 1.23 | 1.31 |
| P(D = 0) | 0.466 | 0.435 | 0.399 | 0.367 | 0.341 |
| P(n + 1 prime) | 0.135 | 0.103 | 0.084 | 0.070 | 0.061 |
| primes: P(F(p + 1) ≤ F(p − 1)), P(=) | 0.756, 0.467 | 0.725, 0.394 | 0.690, 0.368 | 0.681, 0.346 | 0.666, 0.324 |

- **H83 ✅.** The increments of the variance per decade are 0.1097, 0.1118, 0.1120, 0.1125: R = 1.03. The variance of F grows
  linearly in log n, by 0.0487 per unit of log n (post hoc: V ≈ 0.0487 · log n + 0.04).
- **H85 ✅.** Correlation of the parity-centred residuals at n and n + 1: +0.009 (the prior expected a small negative value).
- **H86 ✅.** With n + 1 composite, D has mean −0.35, sd 1.31 for even n and +0.31, 1.32 for odd n; the ties are 0.297 and 0.300
  against 0.294 and 0.295 from the lattice Gaussian.
- **H87 ✅.** P(F(p + 1) ≤ F(p − 1)) = 0.6689 against (1 + 0.3302)/2 = 0.6651 for 10⁶ ≤ p < 2·10⁷.
- Readouts: in W_7 the distribution of D is −4: 0.003, −3: 0.024, −2: 0.094, −1: 0.208, 0: 0.341, 1: 0.207, 2: 0.094, 3: 0.024, 4: 0.004;
  17.8 % of the ties have n + 1 prime.

**Reading (🔬 one range, n ≤ 2·10⁷; constants measured, not derived).** To the accuracy seen,

  F(n) = α log n + (fluctuation of variance c log n),  α ≈ 1.220, c ≈ 0.049,

with fluctuations at n and n + 1 uncorrelated and D(n) a lattice Gaussian of variance ≈ 2c log n away from the primes.
Consequences, each a prediction for larger n rather than a result:
- ties F(n) = F(n + 1) have probability ≈ 1/√(4πc log n) ≈ 1.28/√(log n) for n + 1 composite, against 1/log n for the forced
  ties at primes; the share of forced ties is ≈ 0.78/√(log n) (0.19 predicted, 0.178 seen at 10⁷) and tends to 0;
- the share of primes with (p + 1)/2 ∈ K_p (lemma of section 35) is (1 + P(tie))/2 and tends to 1/2, slowly: 0.76 at 10³,
  0.67 at 10⁷;
- the 2-part of n is n^{α log 2} = n^{0.846} up to a factor 2^{O(√log n)}; the exponent 0.84 of section 36 is α log 2.
Self-adversarial notes. (i) A variance linear in log n is a fixed point of the recursion for any c, so the heuristic
predicted the growth law, not the constant; neither α nor c is derived, and EGPS state that α is only "effectively
computable". (ii) The mechanism (branching through the rows e(r) = δ_r + e(r − 1)) uses only that the row of a prime is
the coordinate vector of an integer of the same size; it should hold for any "prime over integer" basis with n_p ≍ p,
so the √(log n) law is presumably *not* specific to p − 1 — untested. Specific to p − 1 is the atom D(p − 1) = 0.
(iii) Whether the size of the fluctuations of F is in the literature was not checked beyond the OCR search of EGPS.
(iv) For a coprime triple the same model gives F(k), F(b), F(k + b) independent around α log of each; this was not
tested on triples, only on pairs (n, n + 1).

**Open directions** (gated).
- *Derive c (and α) from the small primes.* The quantities m(L)/L and W(L)/L are conserved by the continuum recursion, so
  they are fixed where it fails, at small primes. A convergent expression in terms of F(2), F(3), F(5), … would be a
  result; EGPS did not evaluate α. Speculative: needs the exact recursion for the mean and variance over shifted primes
  with its error terms, i.e. the same level-of-distribution input as EGPS.
- *The other coordinates.* e_3, e_5, … on (n, n + 1) and the full vector E(n) = e((n + 1)/n): is the lattice type of a pair
  or triple asymptotically that of independent Gaussian vectors with the covariance structure of the rows of M?
  Would give the density of the sides (section 35) and of the meet's size. Needs the covariance of (e_2, e_3) first.
**Considered and rejected:** extremal constants in the sum inequality 3 (S-unit equations, different channel);
runs of equal F (follow from the tie probability, no structure expected).

## 39. The other coordinates on (n, n + 1) and the meet of consecutive integers: pre-registered probe 14 (2026-11-27)

**Exact layer (✅ proved; checked for n ≤ 1000 in `scripts/probe14-coordinates.py`).** Taking v_2 of the product formula:
1. F(n) = v_2(n) + Σ_{r odd} e_r(n) · v_2(r − 1): the 2-coordinate counts the odd nodes of the tree, each with the 2-power of
   r − 1. In particular F(n) ≥ v_2(n) + Σ_{r odd} e_r(n), with equality iff every odd prime of the tree is ≡ 3 (mod 4).
2. log n = v_2(n) log 2 + Σ_{r odd} e_r(n) · log(r/odd(r − 1)), odd(m) the odd part of m: the identity of the odd tree.
3. So each odd node r contributes log(r/odd(r − 1)) to log n and v_2(r − 1) to F: a "2-efficiency"
   v_2(r − 1) log 2 / log(r/odd(r − 1)) < 1, equal to 0.631 for r = 3 (the minimum, log 2/log 3), 0.861 for 5, 0.818 for 7, 0.979 for 17,
   and → 1 for large r; a direct factor 2 has efficiency 1. α log 2 = 1 − Σ_{r odd} α_r log(r/(r − 1)) is the mean
   efficiency (0.846 by probe 13), and the bounds log₃ n ≤ F(n) ≤ log₂ n are the extreme node types.
Consequence for the fluctuations (🤔): at fixed size, more 3-nodes means fewer 2s, since 3 is the least efficient node.
The residuals of e_2 and e_3 should be negatively correlated, and all covariances should grow linearly in log n by the
branching argument of section 38.

**Meet of consecutive integers.** log(n ∧ (n + 1)) = Σ_r log(r/(r − 1)) · min(e_r(n), e_r(n + 1)). If the coordinate vectors of
n and n + 1 are independent given the class of n mod 6 (the forced part: parity and divisibility by 3), then for
each coordinate E min(e_r(n), e_r(n + 1)) = Σ_{t ≥ 1} P(e_r(n) ≥ t) · P(e_r(n + 1) ≥ t), computed from the marginals alone. Pairs with
n + 1 prime are excluded (there n ∧ (n + 1) = n).

**Probe 14** (`scripts/probe14-coordinates.py`; part A: e_2, e_3, e_5, e_7 to 2·10⁷, windows W_j as in probe 13; part B: all
coordinates e_r, r ≤ 1000, to 2·10⁶, window [10⁶, 2·10⁶); one dry run at 2·10⁵ / 2·10⁴ with statistics suppressed). Seen before:
the results of probe 13 (e_2 only) and the F_200 statistics of section 36 (mean log μ/log q = 0.89, log(k ∧ b)/log k ≈ 0.9 for
k ≥ 100, b ≤ 300); nothing about e_3, e_5, their covariances, or n ∧ (n + 1) beyond n ≤ 12.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H88 | Var of the residual of e_3 grows linearly in log n | R = (V_7 − V_6)/(V_4 − V_3) ≥ 0.8 | R ≤ 0.65 | ✅ (0.99) |
| H89 | e_2 and e_3 fluctuate against each other | corr of their residuals in W_7 ≤ −0.3 | ≥ −0.1 | ✅ (−0.917) |
| H90 | e_3(n) and e_3(n + 1) are nearly independent beyond n mod 6 | \|corr\| of the residuals centred by n mod 6, in W_7, ≤ 0.1 | ≥ 0.2 | ✅ (+0.045) |
| H91 | The meet of consecutive integers is that of independent marginals | deficit ratio Δ_obs/Δ_pred ∈ [0.9, 1.1], Δ = mean log n − mean log(n ∧ (n + 1)), n + 1 composite, classes n mod 6 | outside [0.8, 1.25] | ✅ (0.994) |

Priors: H88 linear; H89 between −0.5 and −0.9; H90 holds; H91 ratio between 1.00 and 1.08 (divisibility of n and n + 1 by a
prime ≥ 5 is exclusive, which lowers the minimum a little). Readouts without criterion: slopes α_r and Σ α_r log(r/(r − 1))
over r ≤ 7, the covariance matrix per unit log n, R for e_5, the same correlation for e_2 centred by n mod 6, the mean of
log(n ∧ (n + 1))/log n and its shares by coordinate.

### Results (probe 14)

Output `data/probe14-output.txt` (62 s). Exact identities 1 and 2 hold for n ≤ 1000.

| window [10^j, 2·10^j) | j = 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|
| slopes α_2, α_3, α_5, α_7 | 1.154, 0.404, 0.095, 0.046 | 1.210, 0.305, 0.110, 0.021 | 1.2185, 0.282, 0.109, 0.053 | 1.2198, 0.272, 0.120, 0.052 | 1.2200, 0.273, 0.118, 0.054 |
| variance of the residual of e_2, e_3, e_5, e_7 | 0.399, 1.496, 0.703, 0.381 | 0.509, 1.931, 0.931, 0.495 | 0.621, 2.360, 1.140, 0.605 | 0.733, 2.790, 1.351, 0.715 | 0.845, 3.221, 1.560, 0.826 |
| corr(e_2, e_3) | −0.9171 | −0.9172 | −0.9170 | −0.9171 | −0.9170 |

- **H88 ✅.** Increments of Var e_3 per decade: 0.4348, 0.4289, 0.4306, 0.4302 (R = 0.99); for e_5: 0.228, 0.208, 0.211, 0.210 (R = 0.92).
- **H89 ✅.** corr(e_2, e_3) = −0.917, the same to three digits in every window.
- **H90 ✅.** Residuals of e_3 at n and n + 1, centred by n mod 6: +0.045 (e_2: +0.048). Small and positive; not explained.
- **H91 ✅.** For 10⁶ ≤ n < 2·10⁶ with n + 1 composite: mean log n = 14.202, mean log(n ∧ (n + 1)) = 13.159 observed against 13.152
  from independent marginals; deficits 1.043 and 1.050, ratio 0.994.
- Readouts. Covariance of the residuals of (e_2, e_3, e_5, e_7) per unit of log n in W_7:
  [[0.051, −0.092, 0.014, −0.016], [−0.092, 0.195, −0.071, 0.021], [0.014, −0.071, 0.095, −0.019], [−0.016, 0.021, −0.019, 0.050]];
  correlations (2,3) −0.92, (3,5) −0.52, (2,7) −0.31, (5,7) −0.28, (3,7) +0.22, (2,5) +0.20. Σ α_r log(r/(r − 1)) over r = 2, 3, 5, 7 is
  0.8457 + 0.1107 + 0.0262 + 0.0083 = 0.991 (the identity of EGPS gives 1 over all r). Mean of log(n ∧ (n + 1))/log n: 0.9265 with
  n + 1 composite, 0.9317 over all pairs; the coordinate 2 carries 88.4 % of the log-meet, 3: 9.2 %, 5: 1.8 %, r ≥ 7: 0.65 %.

**Reading (🔬 n ≤ 2·10⁷ for the coordinates, one window at 10⁶ for the meet; constants measured).**
- The coordinate vector behaves as e(n) ≈ α log n + (Gaussian vector of covariance C log n), with C singular along
  w = (log(r/(r − 1))) by the product formula (post hoc check on the 4 × 4 block: C w = −0.001, +0.003, …), independent at n
  and n + 1 up to the class of n mod 6. The correlation −0.917 of e_2 and e_3 is the efficiency argument: 3-nodes are the
  cheapest way to spend size without producing 2s.
- **The superparticular gcd of consecutive integers is n^{1 − o(1)}.** The deficit log n − log(n ∧ (n + 1)) is ≈ 1.04 at n ≈ 10⁶,
  i.e. n ∧ (n + 1) ≈ n/2.8 in geometric mean, and under the model it grows like κ√(log n) (each coordinate contributes
  log(r/(r − 1)) · E|difference|/2 with differences of order √(log n)). So the exponent "0.9" of section 36 is not a constant: it
  is 1 − κ/√(log n) with κ ≈ 0.28. The ordinary gcd of the same pair is 1.
- Self-adversarial: one window for the meet; the √(log n) growth of the deficit is a model consequence, not measured over
  a range; the +0.05 residual correlation is unexplained; nothing here is tested on general triples (k, b, k + b), where
  the sizes of k and b differ and the comparison of means, not the fluctuations, decides the minimum.

## 40. A formula for the covariance: squared innovations over the nodes; pre-registered probe 15 (2026-11-27)

**Exact (✅; from identities 1, 2 of section 39).** Put c_r = log(r/odd(r − 1)) for an odd prime r (the size a node consumes) and
ξ²_r = v_2(r − 1) − α_2 c_r, ξ³_r = δ_{r3} − α_3 c_r (the *innovations* of the node for the coordinates 2 and 3). Then for every n

  e_2(n) − α_2 log n = Σ_{r odd} e_r(n) ξ²_r + v_2(n)(1 − α_2 log 2),  e_3(n) − α_3 log n = Σ_{r odd} e_r(n) ξ³_r − α_3 v_2(n) log 2,

and Σ_r α_r ξ_r = 0 for each coordinate: the fluctuation of a coordinate is the sum of the innovations over the odd nodes.

**Model (🤔).** If the nodes of the tree are, to second order, an i.i.d. sequence of types that stops when the size log n is
used up (a renewal process with reward), the fluctuation has variance (number of nodes) × (mean squared innovation):

  C_ab = Σ_{r odd} α_r ξ^a_r ξ^b_r,  i.e. the slope in log n of the additive function n ↦ Σ_{r odd} e_r(n) ξ^a_r ξ^b_r.

This expresses the second-order constants (c = C_22 of section 38, C_33, C_23) through first moments of node statistics only:
C_22 = S[v²] − 2α_2 S[vc] + α_2² S[c²], C_33 = α_3 − 2α_3² log 3 + α_3² S[c²], C_23 = α_3 − α_3 S[vc] − α_2 α_3 log 3 + α_2 α_3 S[c²], where
S[g] is the slope of Σ_{r odd} e_r(n) g(r) and v = v_2(r − 1). Known weakness: multiplicities of a small prime in an integer
are geometric, not Bernoulli (3-nodes cluster), and node types depend on depth; so deviations of 10–20 % would not
surprise.

**Probe 15** (`scripts/probe15-variance-formula.py`, sieve to 2·10⁶; slopes between the windows W_4 and W_6; measured C from
the residual variances in the same windows; one dry run at 2·10⁴ with statistics suppressed). Seen before: the measured
C of probe 14 (0.0487, 0.187, −0.087 per unit log n), and my rough hand evaluation of the formula with guessed α_r for
r ≥ 11: C_22 ≈ 0.045, C_33 ≈ 0.22.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H92 | The covariance of (e_2, e_3) is the sum of squared innovations over the nodes | predicted/measured ∈ [0.9, 1.1] for each of C_22, C_33, C_23 | any ratio outside [0.75, 1.33] | ❌ (1.42, 1.20, 1.32) |

Prior: C_22 near the lower edge of the band, C_33 above it (inconclusive overall). Readouts: the node rate A, the node means of
v, c, v², vc, c², the implied correlation.

### Results (probe 15)

Output `data/probe15-output.txt`. The odd-tree identity holds to 2·10⁻¹⁵ for n ≤ 5000. Between W_4 and W_6: α_2 = 1.2200,
α_3 = 0.2734; node rate A = 0.798 odd nodes per unit of log n; per node: mean c = 1.254, mean c² = 1.930, mean v² = 3.206,
mean vc = 2.456.

| | measured | sum of squared innovations | ratio |
|---|---|---|---|
| C_22 | 0.0486 | 0.0691 | 1.42 |
| C_33 | 0.1866 | 0.2243 | 1.20 |
| C_23 | −0.0873 | −0.1151 | 1.32 |

- **H92 ❌.** The i.i.d.-node formula overestimates all three second moments, C_22 by 42 %. The implied correlation, −0.924,
  is close to the measured −0.917: the direction of the fluctuation is right, its size is not.
- **Diagnosis (post hoc, 🤔).** The innovations do not have mean zero level by level: a large node has ξ² ≈ 0.154 · v_2(r − 1) > 0
  (mean +0.31), the small nodes at the bottom are negative (ξ²_3 = −0.34), and every chain of the tree runs from large
  nodes to small ones. The positive innovations at the top are therefore compensated *deterministically* further down
  (h(p) has mean ≈ 0 at every scale, so the subtree below a prime cancels its innovation on average). The i.i.d. model
  counts these compensating means as variance. A correct accounting has to use increments centred given the size of
  the node; in the continuum form of section 38 it reads c · 2 log 2 = Var(ξ_p) + d, with Var(ξ_p) = (1 − α log 2)² · Var v_2(p − 1) = 0.048
  for large p and d the constant term of the variance of h over the odd parts of p − 1 (implied d ≈ 0.020), which again
  depends on the small scales. So c is not a first-moment quantity; H92's formula is an upper bound in all three cases
  here, not an identity.
- What survives: the exact decomposition into node innovations, the node statistics (0.80 odd nodes per unit log, of
  mean size 1.25), and the sign and approximate direction of the covariance.

## 41. Where the theory stands after probes 13–15 (2026-11-27)

**Established numerically (pre-registered, n ≤ 2·10⁷):** e(n) = α log n + fluctuation with covariance C log n, C singular along
log(r/(r − 1)); α = (1.220, 0.273, 0.118, 0.054, …), C_22 = 0.049, C_33 = 0.187, corr(e_2, e_3) = −0.917; vectors at n and n + 1
independent up to n mod 6; the meet of consecutive integers equals that of independent marginals (0.6 %), so
n ∧ (n + 1) = n^{1 − o(1)}. **Exact:** orbit formula, node identities and efficiencies, decomposition into innovations.
**Falsified:** the i.i.d.-node (renewal) formula for C. **Not derived:** α and C; the size of the meet for pairs of
different size; anything on triples (k, b, k + b) with k ≪ b.

**Open directions** (gated).
- *The meet for pairs of different size.* For b ≫ k the comparison of means decides min(e_r(k), e_r(b)) at the dense
  coordinates, so k ∧ b should be k up to the sparse coordinates of k (odd primes of its tree missing from the tree of b):
  the Pratt defect D = k − k ∧ b of section 27 would then be a sum over "private" primes of k. A prediction for the law of
  D/k (the values 1 − 1/f(X), section 27) from the model — a test that connects back to the meet chart. Doable with the
  existing sieve.
- *Centred innovations.* Whether a size-conditioned version of the innovation sum reproduces C; needs the mean profile
  of ξ by node size first. Speculative.
- *Control basis for the √(log n) law* (random triangular basis): presumably the same law with other constants; cheap.
**Considered and rejected:** deriving c from first moments of node statistics (H92 ❌); extremal constants in the sum
inequality (S-unit channel).

## 42. diff[n] = n − n ∧ (n + 1), and the Pratt defect for k ≪ b: pre-registered probe 16 (2026-11-27)

Jan: "dává smysl koukat na tohle? `diff[n_] := n - SuperparticularGCD[n, n + 1]`", then the law of D = k − k ∧ b for b ≫ k.

**diff is the Pratt defect at gap 1 (✅ proved; to be checked for n ≤ 3000 by the script).** With D(k, b) = k − k ∧ b (section 27),
diff[n] = D(n, n + 1), so diff[n]/n = 1 − 1/f(X_n) with X_n = T(n)/gcd(T(n), T(n + 1)) the part of the address of n that n + 1 lacks.
1. diff[n] = 0 ⟺ n + 1 is prime (Proposition 5.1 of the notes).
2. For a prime p that does not occur in the tree of b: D(p, b) = 1 + D(p − 1, b), since e(p) = δ_p + e(p − 1). Hence for an odd
   prime p, by homogeneity, **diff[p] = 1 + 2 · diff[(p − 1)/2]**.
3. diff[n] = 1 ⟺ n is an odd prime and (n + 1)/2 is prime (from 1 and 2: the primes of section 23).
4. In the pencil of section 26, (c − 1) · D = j: the points a = n/(2n + 1) next to the vertex have gap j = 1, so diff[n] = D says that
   n/(2n + 1) lies on the pencil line c = 1 + 1/D. The level sets of diff are the j = 1 slices of the pencil lines.
So it makes sense to look at it, as the simplest slice of the defect; by section 39 its size is n(1 − e^{−deficit}) with a
deficit of order √(log n), i.e. diff[n] is a positive proportion of n for most n, and 0 exactly at n = p − 1.

**The defect for k ≪ b: what the model says (🤔).** D/k = 1 − 1/f(X), X = ∏_r r^{(e_r(k) − e_r(b))⁺} the *private part* of k. For
independent k and b the pair is independent by construction, so the content is in the one-variable laws:
- *dense coordinates are dominated*: e_r(b) − e_r(k) has mean α_r log(b/k) and variance C_rr (log k + log b) + O(1); for
  k ≈ 10³, b ≈ 10⁶ the coordinate 2 is 8 standard deviations away (never private), the coordinate 3 only about one:
  P(e_3(k) > e_3(b)) ≈ Φ(−(1.886 + 0.5)/2.07) = 0.124 with the constants of probes 13–14 (α_3 = 0.273, C_33 = 0.187, offset 0.14);
- *sparse coordinates*: a prime r of the tree of k is shared iff it occurs in the tree of b; for large r this is a rare
  event counted over the ≈ 0.8 log b nodes of b, so e_r(b) should be nearly Poisson;
- *k ≼ b* (D = 0) needs every coordinate of k dominated; if the coordinates of b acted independently, P(k ≼ b) would be the
  mean over k of ∏_r P(e_r(b) ≥ e_r(k)). The coordinates of b are not independent (corr(e_2, e_3) = −0.92, and a large tree
  favours all sparse coordinates at once), so this is the assumption most likely to fail.

**Probe 16** (`scripts/probe16-defect.py`, exact arithmetic; k uniform in [10³, 2·10³), b uniform in [10⁶, 2·10⁶), independent,
200000 pairs, seed 16; one dry run at k ≈ 10², b ≈ 10⁴ with statistics suppressed). Seen before: section 27's shares of D/k
over F_2000 (0: 5.3 %, then X = 17, 5, 13, 7, 3) and probes 13–15.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H93 | Domination is independent across the coordinates of b | observed P(k ≼ b) / mean_k ∏_r P(e_r(b) ≥ e_r(k)) ∈ [0.8, 1.25] | outside [0.5, 2] | ✅ (1.18) |
| H94 | Sparse coordinates of b are Poisson | mean over primes 20 < r < 100 of −log P(e_r(b) = 0)/E e_r(b) ∈ [0.9, 1.1] | outside [0.8, 1.25] | ✅ (1.009) |
| H95 | The Gaussian model with the constants of probes 13–14 gives the privacy of the coordinate 3 | P(e_3(k) > e_3(b)) ∈ [0.10, 0.15] (model: 0.124) | outside [0.08, 0.19] | ✅ (0.122) |

Priors: H93 ratio above 1 (positive association), possibly outside the band; H94 a little below 1 (random number of
nodes: over-dispersion); H95 holds. Readouts: the most frequent private parts X and defects D, the mean of log(k/(k ∧ b))
with its shares by coordinate, P(e_2(k) > e_2(b)), r · E e_r(b)/log b for r = 23, 47, 97, and diff[1..40].

### Results (probe 16)

Output `data/probe16-output.txt` (7 s). Deviation: the readout of the defects D was wrong in the first run (f(X) was taken
as 1 when X exceeded the sieve); the script was fixed and rerun, all other lines are identical in both runs.

- Exact facts 1–3 hold for n ≤ 3000. diff[1..40] = 0, 0, 1, 0, 1, 0, 3, 4, 5, 0, 3, 0, 1, 2, 7, 0, 9, 0, 11, 12, 13, 0, 7, 8, 9, 14, 15, 0, 5, 0, 15, 16, 17, 18,
  11, 0, 1, 2, 23, 0; most frequent values for n ≤ 3000: 0 (431 times), 1 (44), 2 (32), 3 (20), 5 (15).
- **H93 ✅.** P(k ≼ b) = 0.0420 against 0.0356 for independent coordinates of b: ratio 1.18 (a positive association, as expected,
  inside the band).
- **H94 ✅.** −log P(e_r(b) = 0)/E e_r(b) = 1.009 on average over the primes 20 < r < 100: Poisson.
- **H95 ✅.** P(e_3(k) > e_3(b)) = 0.1221 against 0.124 from the Gaussian model with the constants of probes 13–14;
  P(e_2(k) > e_2(b)) = 0 in 200000 pairs.
- Readouts. Mean of log(k/(k ∧ b)) = 0.2145 (k ∧ b ≈ k/1.24 in geometric mean), carried by the coordinate 3 (36 %), 5 (24 %) and
  r ≥ 7 (40 %), none by 2. Most frequent private parts X: 1 (4.2 %), 17 (1.36 %), 13 (1.21 %), 7 (1.08 %), 19 (0.99 %), 5 (0.91 %), 37, 31,
  41, 11, 689 = 13 · 53, 73, 97, 203 = 7 · 29, 61, 253 = 11 · 23. Most frequent defects: 0 (4.2 %), 3, 1, 2 (≈ 1.0 % each), 4, 6, 7, 10, 8.
  r · E e_r(b)/log b = 0.32, 0.20, 0.19 for r = 23, 47, 97.

**The law of the defect for k ≪ b (reading).**
- ✅ *Structure.* The primes of the tree of k that do not occur in the tree of b form an **upper set** of the tree of k: if
  q occurs in the tree of b, so does every prime of the tree of q. So, at the level of presence, the private part X is
  generated from the top of the tree of k, and D = k(1 − 1/f(X)).
- 🔬 *Which X.* The frequent private parts are single primes r with r − 1 composed of 2 and 3 (17, 13, 7, 19, 5, 37, 73, 97:
  r = 2^a 3^b + 1), then of 2, 3, 5 (31, 41, 11, 61), and two-step chains 53 → 13, 29 → 7, 23 → 11: a top prime of k that b
  lacks, standing on a subtree that b dominates because its coordinates are dense. This is the pattern of section 27
  (X = 17, 5, 13, 7, 3 in F_2000), now with its reason.
- 🔬 *Sizes.* Dense coordinates follow the Gaussian model of section 39 (H95: the coordinate 3 is private in 12 % of the
  pairs at this size ratio, the coordinate 2 never); sparse coordinates are Poisson (H94) with mean ≈ 0.9 log b/(r log r)
  (post hoc: r log r · α_r = 0.90, 0.95, 0.72, 1.0, 0.79, 0.86 for r = 3, 5, 7, 23, 47, 97), i.e. about one node of size > r per
  log r of size, each divisible by r with probability 1/r; domination across coordinates is close to independent (H93).
- So for b ≫ k the defect is governed by the top primes of the tree of k: D/k ≈ Σ 1/r over the private top primes, and
  k ≼ b needs all of them inside the tree of b, which for a top prime r costs a factor ≈ log b/(r log r).
Self-adversarial: one size pair (10³, 10⁶); independent k and b, not coprime pairs of the Farey range; the description
of the frequent X and the law α_r ≈ 0.9/(r log r) are post hoc readings of one run.

## 43. The forced line m = a against the model: pre-registered probe 17 (2026-11-27)

The forced line of the meet chart is Φ(N) = #{1 ≤ k < b, gcd(k, b) = 1, k + b ≤ N, k ≼ b} (section 23: 1737, 4659, 12405, 32460, 84056
points for N = 250, …, 4000 including the vertex; growth ≈ N^{1.4}, unexplained in section 25).

**Model prediction.** By section 42 the event k ≼ b is "every coordinate of k is dominated", close to independent across
the coordinates of b. So

  Φ_pred(N) = Σ_{k < b, gcd = 1, k + b ≤ N} ∏_{r : e_r(k) > 0} P(e_r(b′) ≥ e_r(k)),

where b′ is a random integer of the same binary size as b (⌊log₂ b′⌋ = ⌊log₂ b⌋), and for a prime r dividing k the
probability is conditioned on r ∤ b′ (coprimality: then r has to come from deeper in the tree of b). Only one-coordinate
marginals of single integers enter; no parameter is fitted. The exponent of Φ is then whatever this sum produces.

**Probe 17** (`scripts/probe17-forced-line.py`, exact coordinates for all primes ≤ 8000, N = 62, 125, 250, …, 16000; one dry run
at N ≤ 500 with statistics suppressed). Seen before: the counts up to N = 4000 (above), the ratio 1.18 of H93 at
(10³, 10⁶); not the counts at 8000 and 16000, and no value of Φ_pred.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H96 | The product model gives the size of the forced line | Φ/Φ_pred ∈ [0.8, 1.35] at each of N = 1000, 2000, 4000, 8000, 16000 | any outside [0.6, 1.7] | ✅ (1.13 – 1.19, drifting up) |
| H97 | It gives the growth exponent | local exponents of Φ and Φ_pred between N = 4000 and 16000 differ by ≤ 0.05 | by ≥ 0.12 | ✅ (1.355 against 1.337) |

Priors: Φ/Φ_pred between 1.05 and 1.3 (the positive association of H93), exponents equal within 0.03; observed exponent
≈ 1.37 from the earlier doublings. Sanity: the observed counts must reproduce 1736, 4658, 12404, 32459, 84055. Readout: shares of
Φ at N = 16000 by kind of k (1, powers of 2, 2^a 3^b, primes, others) with their own ratios.

### Results (probe 17)

Output `data/probe17-output.txt` (14 s). Sanity: the observed counts reproduce 1736, 4658, 12404, 32459, 84055 ✓.

| N | 62 | 125 | 250 | 500 | 1000 | 2000 | 4000 | 8000 | 16000 |
|---|---|---|---|---|---|---|---|---|---|
| Φ observed | 228 | 643 | 1736 | 4658 | 12404 | 32459 | 84055 | 216004 | 550182 |
| Φ predicted | 214 | 587 | 1577 | 4189 | 10981 | 28355 | 72554 | 184198 | 463379 |
| observed/predicted | 1.067 | 1.094 | 1.101 | 1.112 | 1.130 | 1.145 | 1.159 | 1.173 | 1.187 |
| local exponent per doubling, observed / predicted | | 1.50 / 1.46 | 1.43 / 1.43 | 1.42 / 1.41 | 1.41 / 1.39 | 1.39 / 1.37 | 1.37 / 1.36 | 1.36 / 1.34 | 1.35 / 1.33 |

- **H96 ✅.** The product of one-coordinate domination probabilities gives the forced line within 13–19 % at N = 1000 … 16000.
- **H97 ✅.** Exponent between N = 4000 and 16000: 1.355 observed, 1.337 predicted.
- Not a clean fit: the ratio rises by about 0.014 per doubling over the whole range (1.07 → 1.19), so the model
  under-predicts more and more; at this rate it would leave the band [0.8, 1.35] around N ≈ 10⁸.
- By kind of k at N = 16000 (share of Φ; observed/predicted): k = 1: 2.9 %, 1.000; k = 2^a: 14.5 %, 0.996; k = 2^a 3^b: 20.7 %, 1.06;
  primes: 5.3 %, 1.39; other k ≤ 100: 14.9 %, 1.17; other k > 100: 41.8 %, 1.36. The model is exact for one coordinate and loses with
  every further coordinate of k: a b with a large tree dominates all coordinates at once (the positive association
  of H93), and this grows with size.

**Reading (post hoc, 🤔).** Φ(N)/N is, up to the coprimality and size conditions, the mean number of integers k ≼ b below a
random b: the size of the integer lower set of b in the lattice, at most the number of divisors of T(b), ∏_r (e_r(b) + 1).
With e_r(b) ≈ 0.9 log b/(r log r) this product is exp(O(log b/(log log b)²)), i.e. b to a power that tends to 0. So the
"exponent 1.4" of sections 23–25 is not an exponent: the local exponent falls steadily (1.50, 1.43, 1.42, 1.41, 1.39, 1.37, 1.36,
1.35) and the model reproduces the fall; the expected form is N^{1 + O(1/(log log N)²)}, not a power law. The powers of 2 alone
give ≈ 0.42 N log₂ N (k = 2^a ≼ b ⟺ F(b) ≥ a). Section 25's open question ("why is this containment of positive
density / what is the exponent") is answered to this extent: the forced line counts lower sets, and its growth is that
of the divisor function of the address.
Self-adversarial: the marginals are taken from the same integers b ≤ 16000 (one-coordinate statistics only, but in
sample); the asymptotic form is a heuristic consequence, not measured; the drift of the ratio shows that independence
across coordinates is an approximation that degrades, and a model of the association (through the number of nodes of
b) is missing.

**Open directions** (gated).
- *Association through the tree size.* Condition the domination probabilities on the number of odd nodes G(b) (or on
  F(b)): if the coordinates are independent given the size of the tree, the ratio 1.19 and its drift should disappear.
  One more one-variable statistic, same sieve. The natural next test.
- *The exact count of the lower set.* #{k ∈ ℕ : k ≼ b} as a function of e(b): which divisors of T(b) are addresses of
  integers (the cone condition v_p ≥ 0 of section 31.1). Symbolic; would turn the reading above into a formula.

## 44. Symbolic repair of the model: the domination lemma; pre-registered probe 18 (2026-11-27)

Jan: "zkusíš opravit model symbolickou alternativou, nebo ji něco blokuje?" Nothing blocks it; the symbolic side
shows where the product model of section 43 multiplies in conditions that are already implied.

**Domination lemma (✅ proved; to be checked on every pair of probe 18).** For positive integers k, b:

  k ≼ b ⟺ e_q(b) ≥ e_q(k) for every prime q dividing k.

*Proof.* ⟹ is the definition. ⟸: by downward induction on the prime r, e_r(b) ≥ e_r(k) for all r. For r above the
largest prime of k both sides of the claim are trivial (e_r(k) = 0). If the claim holds for all primes q > r, then
e_r(b) = v_r(b) + Σ_{q>r} e_q(b) v_r(q − 1) ≥ Σ_{q>r} e_q(k) v_r(q − 1), which is e_r(k) when r ∤ k (then v_r(k) = 0); when r | k the
inequality is the hypothesis. Only v_r(b) ≥ 0 is used. ∎

**Corollaries (✅).**
1. For a prime q: q ≼ b ⟺ q occurs in the tree of b ⟺ b has a prime factor p with q ≼ p. So ↑q is the set of multiples of the
   primes above q, and "q is absent from the tree of b" is a completely multiplicative property of b.
2. If the prime factors of k are pairwise incomparable (none in the tree of another): k ≼ b ⟺ e_q(b) ≥ v_q(k) for all q | k.
3. ↑k = {b : k ≼ b} is closed under multiplication by integers: a set of multiples.
4. (Restating Theorem 2 of section 21 on the line X = 1.) The coprime pairs with k ≼ b are exactly (B_Y, A_Y), Y ∈ ℕ, where
   f(Y) = Y/φ*(Y) = A_Y/B_Y in lowest terms. Hence **Φ(N) + 1 = #{Y ≥ 1 : A_Y + B_Y ≤ N}: the number of elements of the monoid
   A = ⟨p/(p − 1)⟩ of height (numerator + denominator) at most N.** The forced line is the counting function of the
   monoid by height.

**What was wrong in model A (section 43).** It multiplied a domination probability for every coordinate of k. By the
lemma only the prime divisors of k count; the coordinates below them are dominated automatically (a q-node of the tree
of b brings its whole subtree). For a prime k = q model A used P(e_q ≥ 1) · P(e_2 ≥ e_2(q)) · P(e_3 ≥ e_3(q)) ⋯ where the first factor is
the whole event: the ratio 1.39 for primes. **Model B:** Φ_pred = Σ_{pairs} ∏_{q | k} P(e_q(b′) ≥ e_q(k) | q ∤ b′), b′ of the binary size of b.
Still an independence assumption, now only between the different prime divisors of k.

**Probe 18** (`scripts/probe18-forced-line-lemma.py`: probe 17 with model B added and the lemma checked on all pairs; one dry
run at N ≤ 500 with statistics suppressed). Seen before: all of probe 17 (model A ratios 1.13 – 1.19, by kind of k).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H98 | Model B gives the forced line | Φ/Φ_B ∈ [0.93, 1.12] at N = 1000, …, 16000 and closer to 1 than model A at all five | any ratio outside [0.85, 1.25], or closer at fewer than four | ✅ (1.052 … 1.034) |
| H99 | and removes most of the drift | \|ratio(16000) − ratio(1000)\| ≤ 0.03 (model A: +0.058) | ≥ 0.05 | ✅ (−0.017) |

Priors: ratios between 1.02 and 1.10 (a positive association between the thresholds at different prime divisors
remains, e.g. between e_2 and the presence of an odd q whose node brings its own 2s); drift about +0.02. The lemma must
hold on every pair, otherwise the proof is wrong.

### Results (probe 18)

Output `data/probe18-output.txt` (16 s). **The lemma holds on every pair** k < b, k + b ≤ 16000 (coprime or not).

| N | 62 | 250 | 1000 | 2000 | 4000 | 8000 | 16000 |
|---|---|---|---|---|---|---|---|
| Φ observed | 228 | 1736 | 12404 | 32459 | 84055 | 216004 | 550182 |
| model A (all coordinates) | 214 | 1577 | 10981 | 28355 | 72554 | 184198 | 463379 |
| model B (prime divisors of k) | 217 | 1644 | 11796 | 30959 | 80469 | 207727 | 531875 |
| observed/A | 1.067 | 1.101 | 1.130 | 1.145 | 1.159 | 1.173 | 1.187 |
| observed/B | 1.049 | 1.056 | 1.052 | 1.048 | 1.045 | 1.040 | 1.034 |

- **H98 ✅.** Model B is within 3.4 – 5.2 % for N = 1000 … 16000 and closer than model A at all five N.
- **H99 ✅.** The ratio of model B moves by −0.017 from N = 1000 to 16000, towards 1 (model A: +0.058, away from 1).
- Local exponent between 4000 and 16000: observed 1.355, model A 1.337, model B 1.362.
- By kind of k at N = 16000 (observed/A, observed/B): primes 1.39 → 0.999; other k > 100: 1.36 → 1.03; other k ≤ 100: 1.17 → 1.06; k = 2^a 3^b:
  1.06 → 1.06 (unchanged: both coordinates are prime divisors); k = 2^a: 0.996; k = 1: 1.

**Reading.** The excess of section 43 was not an association in the data but a redundancy in the model: by the lemma the
coordinates below the prime divisors of k carry no extra condition. What is left, 3 – 6 %, is the dependence between the
thresholds at different prime divisors of the same k (largest for k = 2^a 3^b and small k, where the two dense coordinates
2 and 3 are both tested), and it shrinks with N in this range. Self-adversarial: marginals in sample, one range; the
remaining error is not modelled; novelty of the lemma not checked (it is elementary, and Leka's integrality criterion
is the same induction).

**Open directions** (gated).
- *The joint tail of (e_2, e_3).* Replace the product of the two dense thresholds by their joint tail P(e_2 ≥ s, e_3 ≥ t) (a
  two-dimensional table per size): should remove the 6 % at k = 2^a 3^b. Cheap; closes the model for the forced line.
- *Counting the monoid by height* (corollary 4): Φ(N) + 1 = #{x ∈ A : height(x) ≤ N}. A direct count needs the distribution
  of the cancellation gcd(Y, φ*(Y)); with the model this is now a sum over k of products over q | k of presence
  probabilities, i.e. over sets of multiples (corollary 3). An asymptotic statement would need the density of the sets
  of multiples of the primes above q — Ford's thin-set theorem is the relevant tool. Speculative.

## 45. The lines of slope one in the plot of diff, and the joint tail of (e_2, e_3): pre-registered probe 19 (2026-11-27)

Jan: "body diff@n … tvoří na grafu mnohé přímky se směrnicí jedna.. jak to souvisí s právě odvozeným výsledkem?"

**The lines are the level sets of the meet (✅ proved; `scripts/check-diff-lines.py`, n ≤ 20000).** diff[n] = n − c with
c = n ∧ (n + 1), so the points with the same meet c lie on the line of slope one with intercept −c. For the line c:
1. it is a finite segment: c ≤ n ≤ c^{log 3/log 2} (section 36), and it starts on the axis (n = c, diff = 0) iff c + 1 is prime;
2. n lies on it iff n and n + 1 both lie in ↑c and nothing larger divides both in the lattice; by the domination lemma
   (section 44) membership in ↑c is tested at the prime divisors of c only, and ↑c is a set of multiples; for c = 2^j the line
   is {n : min(F(n), F(n + 1)) = j, no common odd coordinate};
3. its points are the solutions of **f(Y) − f(X) = 1/c in the monoid A with coprime X, Y** (n = c f(X), n + 1 = c f(Y)): in the
   (x, y) chart it is the part with gap 1 of the line y − x = 1/c, a member of the family x − y = μ of
   `lines-null-and-diamonds.md` (the lines of highest null expectation). The horizontal lines diff = D of the same
   plot are the pencil lines c′ = 1 + 1/D (section 42).
🔬 n ≤ 20000: 2771 lines, 2143 of them with a single point. The longest: c = 4608 (781 points), 5760 (773), 3840 (630), 2304 (604),
3072 (563), 6912, 1536, 2880, 7680, 1920 — all of the form 2^a 3^b 5^c with coordinates in the typical proportion (4608 = 2¹¹ (3/2)²,
5760 = 2¹¹ (3/2)² (5/4)); the meet is a power of 2 for 4.1 % of the n, of the form 2^a 3^b for 29 %. Most small integers are never
a meet of consecutive integers (3, 5, 7, 9, 11, 13, 14, 15, 17, …).
**Why these lines are long (model).** By sections 39 and 42 the dense coordinates of n and n + 1 are shared up to their
minimum and the sparse ones are private, so the meet is c = 2^s (3/2)^t (5/4)^u ⋯ with (s, t, u) the coordinatewise minimum of two
independent Gaussian vectors around α log n. Many n have the same minimum, and the frequent values are the vectors
(s, t, u) along α = (1.22, 0.27, 0.12): the visible lines are the elements of the monoid on its typical ray, each occupied
while log n ≈ s/α_2. This is the same statement as the repaired model of section 44 read on the pair (n, n + 1): what two
integers share is decided by a few dense thresholds.

**Probe 19: model C** (`scripts/probe19-forced-line-joint.py`). Model B (section 44) with one change: when 6 | k the two factors
for q = 2 and q = 3 are replaced by the joint tail P(e_2(b′) ≥ e_2(k), e_3(b′) ≥ e_3(k) | gcd(b′, 6) = 1) of the same binary size. For
k = 2^a 3^b this is the exact event (lemma), so that class is exact by construction up to the size bins — a consistency
check, not a test. The test is what remains overall.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H100 | With the joint tail of the two dense coordinates the forced line is reproduced | Φ/Φ_C ∈ [0.98, 1.035] at N = 1000, …, 16000 and closer to 1 than model B at all five | any ratio outside [0.96, 1.06], or closer at fewer than four | ✅ (1.025 … 1.008), with compensating errors |

Prior: ratios 1.01 – 1.03; the remainder in k = 2^a · (odd), where the node of an odd q brings its own 2s (the threshold on e_2
and the presence of q are positively associated). Seen before: probes 17, 18.

### Results (probe 19)

Output `data/probe19-output.txt` (15 s).

| N | 1000 | 2000 | 4000 | 8000 | 16000 |
|---|---|---|---|---|---|
| observed/A | 1.130 | 1.145 | 1.159 | 1.173 | 1.187 |
| observed/B | 1.052 | 1.048 | 1.045 | 1.040 | 1.034 |
| observed/C | 1.025 | 1.022 | 1.017 | 1.014 | 1.008 |

- **H100 ✅ by the letter.** Model C is within 0.8 – 2.5 % and closer than B at all five N; local exponent 1.355 observed, 1.361 model C.
- **But the agreement is partly a cancellation** (readout at N = 16000, observed/C by kind of k): k = 2^a 3^b 0.999 (exact by
  construction), primes 0.999, k = 2^a 0.996, odd composite k ≤ 100: 0.997; even k not divisible by 3: 1.08; k divisible by 6
  (not 2^a 3^b): 1.10 – 1.12; **odd composite k > 100: 0.63** (4.9 % of Φ). The independence between different prime divisors
  fails in both directions: the threshold on e_2 and the presence of an odd q are positively associated (the q-node
  brings its 2s), while two large odd primes compete for room in a b ≤ N (each needs its own prime factor p ≡ 1 mod q), a
  negative association at these sizes. The total is within 1 % at N = 16000 because the two nearly cancel there.
- So the model is exact where the lemma reduces the event to one coordinate or one joint table, and wrong by +8 … +12 %
  and −37 % in the two mixed classes. A further repair would have to model pairs (2, q) and (q, q′); not attempted.

## 46. The growth of the forced line: Φ(N) = N^{1+o(1)} (2026-11-27, symbolic; the speculative direction, gated)

**Gate.** Channel: Φ(N) + 1 counts the elements of the monoid A by height (section 44); an asymptotic law needs the joint
presence of several primes in one tree, which the model does not have right (section 45). What *can* be proved is an
upper bound, by the domination lemma and a count of smooth numbers. The range N ≤ 16000 cannot distinguish slowly
varying forms, so nothing here is tested numerically.

**Proposition (✅ proved, given the cited estimate for smooth numbers — quoted from memory, not checked).**
N − 1 ≤ Φ(N) ≤ N^{1 + C log log log N / log log N} for an absolute constant C and large N. In particular Φ(N) = N^{1+o(1)}: the forced
line has no exponent larger than 1.
*Proof.* Lower bound: k = 1. Upper bound: Φ(N) ≤ Σ_{b ≤ N} L(b), L(b) = #{k ≤ b : k ≼ b}. If k ≼ b then every prime divisor q of k
occurs in the tree of b (lemma: e_q(b) ≥ e_q(k) ≥ 1), and k ≤ b. The tree of b has at most log₂ b + 1 distinct primes, because
the number of odd nodes is Σ_{r odd} e_r(b) ≤ F(b) ≤ log₂ b (identity 1 of section 39). So L(b) is at most the number of integers
≤ b composed of some fixed set of m ≤ log₂ b + 1 primes, which is largest for the first m primes: L(b) ≤ Ψ(b, p_m) with
p_m = O(log b · log log b). For y of this size, log Ψ(x, y) = O(log x · log log log x / log log x) (de Bruijn; the formula
log Ψ(x, y) ≈ (log x/log y) log(1 + y/log x) + (y/log y) log(1 + log x/y)). ∎
This turns the reading of section 43 into a statement: the local exponents 1.50, …, 1.35 of sections 23–25 and 43 are
effective exponents of a function of the form N^{1+o(1)}.

**Heuristic for the true order (🤔).** With presence probabilities ≈ min(1, 0.9 log N/(q log q)) for a prime q and about
α_q log N admissible exponents at the dense primes, the Euler product for Σ_k ∏_{q | k} P(q-condition) has logarithm
≈ 0.9 log N/log log N from the sparse primes, plus one log log N for each dense prime: Φ(N) ≈ N · exp(c log N/log log N) · (log N)^{O(1)}.
The product ignores the competition for room seen in probe 19 (odd composite k: 0.63), so it over-counts; the
measured log(Φ/N)/(log N/log log N) = 0.45, 0.60, 0.71, 0.78, 0.83 for N = 62, 250, 1000, 4000, 16000 is still rising. Whether the
true order is exp(c log N/log log N) with a smaller c, or smaller, is open.

**Open directions** (gated).
- *A lower bound of the same shape.* Φ(N) ≥ N exp(c′ log N/log log N)? Would need many k below a positive proportion of b,
  e.g. k = products of distinct tree primes of b in disjoint subtrees (antichains of the tree). Symbolic; plausible.
- *The association terms* ((2, q) positive, (q, q′) negative): a model through "which prime factor of b carries q".
  Needed before any quantitative use of the product model beyond the forced line.
**Considered and rejected:** fitting an asymptotic form to N ≤ 16000 (the ratio above has not settled); bounding L(b)
by the divisor function of T(b) (exp(O(log² b/log log b)), useless).

## 47. The lower bound for the forced line: antichains of the tree; pre-registered probe 20 (2026-11-27)

The remaining gap of section 46: Φ(N) ≥ N − 1 against Φ(N) ≤ N^{1 + C log log log N/log log N}. The upper bound came from
"k ≼ b uses only the tree primes of b"; a lower bound needs many k below a typical b.

**Construction (✅ proved; to be checked in probe 20).** Call primes q, r of the tree of b *incomparable* if neither
q ≼ r nor r ≼ q. For a set S of pairwise incomparable tree primes of b with ∏_{q ∈ S} q ≤ b, the product k = ∏ q satisfies k ≼ b.
*Proof.* By the domination lemma (section 44) it suffices that e_q(b) ≥ e_q(k) for every q | k. For q ∈ S, e_q(k) = 1 + Σ_{r ∈ S, r ≠ q} e_q(r) = 1,
since incomparability gives e_q(r) = 0; and e_q(b) ≥ 1 because q is a tree prime of b. ∎
Distinct S give distinct k (squarefree, distinct supports), so **L(b) = #{k ≤ b : k ≼ b} ≥ A(b)**, the number of such sets.

**What A(b) is worth (🤔).** The tree of b has ω_T(b) distinct primes, and Σ_{r odd} e_r(b) ≤ F(b) ≈ 1.22 log b, so ω_T(b) ≤ F(b) + 1
(claim 2 of the probe). Most tree primes are small (the sparse law α_r ≈ 0.9 log b/(r log r) of section 42 makes the
primes up to log b present with probability ≈ 1), and a prime q is comparable with r only if q occurs in the tree of r, which
for two random tree primes is rare. So A(b) should be close to the number of subsets of the tree primes with product ≤ b —
an "incomparable subset-sum" count. If the tree primes were the first m = ω_T(b) primes, products ≤ b would already give
exp(c log b/log log b) subsets, matching the shape of the upper bound. Whether the actual tree primes are spread enough
for this is the question.

**Probe 20** (`scripts/probe20-antichain-bound.py`, exact; L(b) and A(b) for 300 random b in each decade up to 2·10⁴; one dry run
at NMAX = 2000 with statistics suppressed). Seen before: Φ itself (sections 43–46), never L(b) or A(b) for individual b.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H101 | The antichain construction captures a constant share of the lower set | mean A(b)/L(b) ≥ 0.25 in each decade [10^J, 2·10^J), J = 1 … 4, and not falling by more than 0.1 between J = 1 and J = 4 | mean ratio ≤ 0.10 in any decade, or a fall of ≥ 0.25 | ❌ (0.063; fall 0.28) |
| H102 | The lower set grows in the shape of the upper bound | mean of log L(b)/(log b/log log b) in [10⁴, 2·10⁴) ≥ 0.5 | ≤ 0.2 | ✅ (1.19) |

Priors: H101 ratio 0.3 – 0.6, slowly falling (non-squarefree k are missed); H102 the quantity is still rising with b, so the
measured value says little about the limit — this is a readout with a threshold, not a decisive test. Both claims of the
construction must hold on every tested b, otherwise the proof is wrong.

### Results (probe 20)

Output `data/probe20-output.txt` (3 s). Both claims of the construction hold on every tested b.

| b in | [10, 20) | [10², 2·10²) | [10³, 2·10³) | [10⁴, 2·10⁴) |
|---|---|---|---|---|
| mean L(b) | 8.2 | 26.0 | 71.8 | 166.7 |
| mean antichain count A(b) | 2.8 | 4.6 | 7.3 | 10.2 |
| mean A(b)/L(b) | 0.343 | 0.179 | 0.104 | 0.063 |
| mean number of distinct tree primes | 2.6 | 3.8 | 4.9 | 5.8 |
| mean log L(b)/(log b/log log b) | 0.77 | 1.04 | 1.14 | 1.19 |

- **H101 ❌**, twice over: the ratio is 0.063 in the last decade and falls by 0.28 across the range. Squarefree products of
  incomparable tree primes are a vanishing share of the lower set; the typical k ≼ b is not squarefree (the dense
  coordinates carry multiplicities). A(b) grows roughly like 2^{ω_T(b)/2} while L(b) grows faster.
- **H102 ✅.** log L(b)/(log b/log log b) = 1.19 and still rising: the lower set does grow in the shape of the upper bound of
  section 46, so that bound is of the right type, not merely an artefact of the smooth-number estimate.

**Sharpening: a pointwise lower bound of that shape is impossible (✅).** For b = 2^a the tree has the single prime 2, so by the
domination lemma k ≼ b forces k = 2^j with j ≤ a, i.e. L(2^a) = a + 1 ≈ log₂ b. In general L(b) ≥ F(b) + 1 ≥ log₃ b (the powers
of 2 are always below b), and this is attained. So exp(c log b/log log b) can only hold *on average* over b — which is all
that Φ(N) = Σ_b L(b) needs. The right statement to aim at is therefore:

  🤔 **Σ_{b ≤ N} L(b) = N · exp((c + o(1)) log N/log log N)** for some c > 0,

with the upper bound of section 46 giving c ≤ C and probe 20 showing the mean of log L already at 1.19 log b/log log b.
What a proof needs is a lower bound for the number of tree primes of a typical b together with their spread — i.e. the
statistics of Ford–Konyagin–Luca (the number of distinct primes in a Pratt tree is ≫ (log p)^{1/2 − ε} for almost all
primes p, section 31.4) applied to composite b. Not attempted; the channel (almost-all statements about Pratt trees)
matches, the tool is in the literature.

**Open directions** (gated).
- *The average lower bound.* Combine "almost every b has ≫ (log b)^{1/2 − ε} distinct tree primes" (Ford's theorem, for
  primes; needs an extension to composites, which is easy since the tree of b contains the tree of its largest prime
  factor) with a subset-sum count to get Σ_b L(b) ≥ N exp(c log N/log log N)^{1/2 − ε}-type bounds. Weaker than the upper bound
  but of the same type; the gap is then in the exponent of log.
**Considered and rejected:** antichains as the main construction (H101 ❌); a pointwise lower bound (b = 2^a).

## 48. What the statistics can and cannot solve: the system diff[n] = diff[n + d] = 0 (2026-11-27)

Jan asked whether the statistics, without factorisation, could approximately solve
`Solve[{n - SuperparticularGCD[n, n+1] == 0, n+d - SuperparticularGCD[n+d, n+d+1] == 0}, {n, d}]` for a given n.

**The system is a prime-pair question (✅, section 42).** diff[m] = 0 ⟺ m ≼ m + 1 ⟺ m + 1 is prime. So the two equations say
exactly: n + 1 prime and n + d + 1 prime. For a given n the system is unsolvable unless n + 1 is prime, and then its
solution set is {d = q − n − 1 : q prime}, i.e. the prime gaps above n + 1. With n free it is the Polignac/Hardy–Littlewood
problem for the pair (m, m + d).

**Consequences for the model.**
- *No factorisation is needed, but statistics are not what replaces it.* diff[m] = 0 is a primality condition, and primality
  is decidable in polynomial time (and the Pratt tree of m itself is not needed). So this particular system is "solvable
  without factorisation" — by a primality test, not by the coordinate statistics.
- *What the statistics do give is the density, never a solution.* The model of sections 38–42 can say that the fraction of
  admissible m near x is 1/log x, and with the singular series of section 29 (ν_ℓ for the pair) how the count of d in a
  range depends on d; it cannot produce one d, because for a single m it gives a probability, not a truth value.
- *Where the model would have content is D ≠ 0.* diff[m] = D is the statement that m/(2m + 1) lies on the pencil line
  c = 1 + 1/D (section 42), a condition on the whole coordinate vector; there the Gaussian–Poisson description is the
  informative one, and the primality shortcut does not apply.
🔬 Illustration (`scripts/check-diff-zero-system.py`): for n = 1299708 (n + 1 the 100000th prime) the first solutions are
d = 12, 34, 54, 82, 102, 108, …; the number of solutions d ≤ 10000 is 705 against the prediction 10000/log n = 710.3; over the 1472
admissible n in [10⁶, 10⁶ + 2·10⁴) the smallest solution has mean 13.59 against log n = 13.82 and maximum 80. The statistics
match the counts to within a per cent and say nothing about which d.

**General rule for this session's objects.** An equation in the lattice is cheap exactly when the domination lemma
collapses it to one coordinate (then it is a primality or divisibility statement), and expensive when it involves the
whole vector; the statistics describe the second kind in distribution only. This is section 30's assessment in sharper
form: there is no computational lever, because where the objects are cheap they are already classical.

## 49. The smallest d: what an approximate solution looks like (2026-11-27)

Jan: the question was aimed at primality — can the system of section 48 be solved *another* way, approximately and
under assumptions, e.g. that d is the smallest possible? Checked in `scripts/check-smallest-gap.py`
(primes in [10⁶, 4·10⁶), 203·10³ gaps).

**What an approximate solution can mean here.** With n + 1 = p prime, d_min = (next prime after p) − p − ... i.e. the gap.
Three things are available without factoring and without testing every candidate:
1. *A ranking of the candidates.* d must be even, and the Hardy–Littlewood weight of the pair (m, m + d) is
   S(d) = ∏_{ℓ odd, ℓ | d} (ℓ − 1)/(ℓ − 2) — the same singular series as on the pencil lines (section 29), here with c = d.
   🔬 Counts of pairs (m, m + d) both prime against 2C₂S(d)x/log²x: ratio 1.024, 1.013, 1.009, 1.010, 1.011, 1.011, 1.010, 1.011 for
   d = 2, 4, 6, 8, 10, 12, 30, 210. So the ranking by S(d) is accurate to about 1 % in this range: d = 6, 12, 18, 30 are a factor 2
   likelier than d = 2, 4, 8, 16, and d = 30, 60, 90 (S = 8/3) are the best candidates of all.
2. *The distribution of the smallest d.* 🔬 Observed frequencies of consecutive-prime gaps: d = 6 (15.3 %), 12 (10.0 %), 2 (9.1 %),
   4 (9.0 %), 10 (8.3 %), 18 (6.6 %), 8 (6.5 %), 14 (5.3 %), 24 (4.1 %), 16 (3.8 %); mean gap 14.66 against log x = 14.73. The most frequent
   value is 6, not 2: the singular-series bias survives the "no prime in between" correction (this is the classical
   *jumping champion*; 6 holds until about 1.7·10³⁵, then 30 — from memory, not checked). Over 20000 primes above 10⁶ the
   mean smallest d is 13.92 and the champion is 6 (16 %), then 12, 2, 4.
3. *The model's shape.* Under Hardy–Littlewood the gaps are asymptotically Poisson with intensity 1/log x (Gallagher;
   from memory, not checked), so P(d_min > t log x) ≈ e^{−t}: the smallest d is log x on average, has no useful upper bound
   (prime gaps), and no modulus-free formula.
**So the approximate answer under "d smallest" is: test the candidates in the order of S(d) — first d ≡ 0 (mod 30), then
(mod 6), …, and expect to succeed after about log x/⟨savings⟩ candidates; the expected answer is 6.** The savings are the
classical wheel: sieving the interval by the primes up to y leaves a share ∏_{p ≤ y}(1 − 1/p) ≈ 2e^{−γ}/log y of the candidates,
after which each survivor still needs one primality test.

**What this does not become.** The ranking is statistical: it changes the order of the tests, not their necessity, and
gives no certificate. Nothing in the lattice improves on it, because every coordinate e_q(m) is more expensive than the
primality test it would be filtering (section 48). The session's own contribution here is the identification: the weight
that orders the candidates is the same S(c) that was measured on the pencil lines — there with c = (s + 1)/(s − 1), here with
c = d.


## 50. Primality tests and the lattice: Lucas, Pocklington, and why the coordinates are no lever (2026-11-27)

Jan, continuing after section 49: could the superparticular coordinates help with primality after all (the previous
session ended at the Hardy–Littlewood singular series), and does `SuperparticularGCD[# - 1, #] &` have a connection with
Pocklington's primality test? Notation: g(N) = (N − 1) ∧ N, so diff[N − 1] = N − 1 − g(N).

**What the three classical statements are** (for a reader without the references).
- *Lucas (1876/1891).* N is prime iff some a has order N − 1 modulo N; checkable with the complete factorisation of
  N − 1: a^{N−1} ≡ 1 and a^{(N−1)/q} ≢ 1 (mod N) for every prime q | N − 1.
- *Pratt (1975).* Lucas applied recursively, to certify also that the q are prime: a tree with root N whose nodes are the
  primes q | N − 1, then the primes of q − 1, … This is the Pratt tree; e_r(N) = number of nodes labelled r.
- *Pocklington (1914).* Only a factored part is needed: N − 1 = F·R, gcd(F, R) = 1, F completely factored. If for every prime
  q | F some a_q satisfies a_q^{N−1} ≡ 1 (mod N) and gcd(a_q^{(N−1)/q} − 1, N) = 1, then every prime p | N is ≡ 1 (mod F). Hence
  F > √N proves N prime. Lucas is the case F = N − 1.

**(1) The equality case is Lucas–Pratt (✅, sections 30, 42).** g(N) = N − 1 ⟺ N − 1 ≼ N ⟺ N prime. For a prime N the vector
e(N) = δ_N + e(N − 1) is the label count of its Pratt certificate. So `SuperparticularGCD[# - 1, #] &` returns N − 1 exactly when
Lucas' test would succeed; it is the *shape* of the Lucas–Pratt certificate with the witnesses a removed.

**(2) Pocklington inside the lattice (✅ proved; to be checked for N ≤ 10⁶ by probe 21).** Put
γ(N) = gcd of p − 1 over the primes p | N,  φ*(N) = ∏ (p − 1)^{v_p(N)},  β(N) = gcd(N − 1, φ*(N)).
- (a) *γ is what a Pocklington certificate certifies.* For q^a ‖ N − 1 a witness a_q exists iff q^a | γ(N). (⟹: the order of a_q
  modulo p divides N − 1 and not (N − 1)/q, so q^a | ord_p(a_q) | p − 1. ⟸: N is odd, each (ℤ/p^k)^× is cyclic of order divisible
  by q^a; take a_q of order q^a modulo every p^k ‖ N.) So the certifiable F are the unitary divisors of N − 1 that divide γ(N), and
  Pocklington's theorem is the remark γ(N) ≤ p_min − 1 < √N for composite N. Also γ(N) | N − 1 always (N = ∏ p^{v_p} ≡ 1 mod γ).
- (b) *Chain.* γ(N) | β(N) ≼ g(N) ≼ N − 1. (γ | p − 1 | φ*(N) and γ | N − 1; β | N − 1 gives β ≼ N − 1, and β | φ*(N) ≼ N because
  N/φ*(N) = f(N) ∈ A; divisibility implies ≼.) Stronger for γ: e(N) = Σ_p v_p(N)(δ_p + e(p − 1)) ≥ Ω(N)·e(γ), i.e. γ^{Ω(N)} ≼ N — the lattice
  form of "every prime factor is > γ".
- (c) *N prime ⟺ γ(N) = N − 1 ⟺ g(N) = N − 1.* The two ends of the chain detect primes, by Pocklington–Lucas and by section 42.
- (d) *Consequence.* A Pocklington certificate with factored part F proves **F ≼ g(N)**: a lower bound for the meet that is
  obtained without factoring N. It is the only way known to me of reading anything about e(N) from below without the
  factorisation of N (training knowledge, no literature search for "coordinates of the Pratt tree from below").
- (e) *The converse fails, and there is no size threshold.* F | N − 1 and F ≼ N do not give F | γ(N). By hand: N = 9, F = 4
  (e(9) = 2δ_3 + 2δ_2 ≥ e(4) = 2δ_2), 4 > √9; N = 561 = 3·11·17, F = 80 = β(561) (e_2(561) = 8 ≥ e_2(80) = 6, e_5 = 1 ≥ 1), 80 > √561, g(561) = 480.
  So "a divisor of N − 1 above √N lies under g(N)" is not a primality proof.

**Why the lattice is weaker: two losses and one omission.** With τ the strictly triangular matrix τ_{pq} = v_q(p − 1), the
coordinates are e = v(1 − τ)^{−1} = v + vτ + vτ² + … (section 31: Ionescu's τ).
- *Pooling.* e is additive: e_q(N) = Σ_p v_p(N) e_q(p). Pocklington needs q^a | p − 1 for **each** prime factor (a minimum over
  p); the lattice sees the sum over p. A Carmichael number pools perfectly (p − 1 | N − 1 for all p).
- *Depth.* Pocklington uses one application of τ (v_q(p − 1)); e_q also counts q below other primes (τ², τ³, …).
- *No witness.* The group (ℤ/N)^× is what makes level one readable without factoring N (a^{(N−1)/q} mod N). Nothing known
  reads τ² this way: a prime r | p − 1 with r ∤ N − 1 is invisible to a^{N−1}.
All the group methods are statements about single rows of τ: Fermat liars (∏_p gcd(N − 1, p − 1) of them), Pocklington
(min_p v_q(p − 1)), Pollard's p − 1 (p − 1 | M), the cyclotomy test (primes q with q − 1 | t). Higher powers of τ occur in one place
only — Pratt's recursion, which certifies the *inputs* q of Lucas' test, not N. The coordinates are the resolvent of a
matrix of which primality proving needs one row, partially.

**(3) Why g cannot be a test of a given N (✅).** The vector e(N) determines the factorisation of N: v_p(N) = e_p(N) − Σ_{q>p} e_q(N) v_p(q − 1),
and the largest q with e_q(N) > 0 is the largest prime factor. So any procedure that returns e(N) factors N, while the
predicate g(N) = N − 1 is decidable in polynomial time. Cost ladder for a given N: primality test < Pocklington (part of
N − 1 above √N, or N^{1/3} in the refinement of Brillhart–Lehmer–Selfridge — from memory) < Lucas (all of N − 1) < Pratt
(recursively) = e(N − 1) < e(N) for composite N (factoring N as well). The lattice lives on the top rungs.

**(4) The control bases of section 37 are the trees of the other classical tests.** Basis P = {p/(p − 1)} ↔ the N − 1 tests
(group 𝔽_p^×, order p − 1). The twin basis W = {(p + 1)/p} ↔ the N + 1 tests: Lucas sequences, i.e. the norm-one subgroup of
𝔽_{p²}^×, order p + 1; Morrison (1975) is the N + 1 analogue of Pocklington (prime factors ≡ ±1 modulo the factored part of N + 1),
Brillhart–Lehmer–Selfridge (1975) combine both (statements from the Prime Pages and MathWorld, the papers not read).
The cover "n ≼ n + 1 ⟺ n + 1 prime" and its mirror in W — the two items that section 37 found Pratt-specific and mirrored
in the twin — are Lucas' theorem for N − 1 and for N + 1. The random triangular basis R belongs to no group, and has
neither. (Elliptic-curve primality proving replaces p ∓ 1 by #E(𝔽_p) = p + 1 − t and the tree by a chain; from memory, and
p/#E(𝔽_p) is not triangular. Not pursued.)

**Probe 21** (`scripts/probe21-pocklington.py`, exact; 3 ≤ N ≤ 10⁶; dry run at N ≤ 3000 with statistics suppressed: no violation
of H103). ℓ(N) = the largest divisor F of N − 1 with F ≼ N (by the domination lemma: e_q(N) ≥ e_q(F) for the primes q | F).
Seen before: the hand examples 9 and 561 above; nothing else.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H103 | (2a–c) as stated: γ \| N − 1, γ \| β, β ≼ g, e(N) ≥ Ω(N) e(γ), β \| ℓ, primes ⟺ γ = N − 1 ⟺ g = N − 1, γ < √N for composites | no violation, N ≤ 10⁶ | any violation | ✅ |
| H104 | The lattice form of Pocklington's hypothesis is far from a proof but thin: composites with ℓ(N) > √N are a small, falling share | share among composites in [10⁵, 10⁶) < 5 % and below the share in [10⁴, 10⁵) | ≥ 10 %, or rising | ✅ (1.25 % after 2.24 %) |
| H105 | Depth matters: ℓ(N) > β(N) (a divisor admitted only through τ², τ³, …) for a substantial share of composites | share in [10⁵, 10⁶) ≥ 20 % | ≤ 5 % | ✅ (27.1 %) |

Priors. H104: a prime q | N − 1 is admissible roughly when it occurs in the tree of N, probability ≈ min(1, 0.9 log N/(q log q))
(section 42), which gives a typical ℓ of order 20 at N ≈ 10⁶; ℓ > 10³ is a tail event, guess 1 – 4 %. H105: guess 40 – 70 % (3 | N − 1
with 3 in the tree of N only below 7, 13, 19, …). Readouts: the first composites with ℓ > √N, the largest log ℓ/log N, the share with
β > √N, composites with g(N) = N − 3 (the maximum for composite N when N − 1 = 2r), and for primes in (5·10⁵, 10⁶] the mean
number of nodes Σ_r e_r(p) and of distinct primes of the Pratt tree per log p (certificate size; Bayless and
Ford–Konyagin–Luca study these, section 30).

### Results (probe 21)

Output `data/probe21-output.txt` (36 s); the hand examples and g(860161) agree with the paclet's `SuperparticularGCD`.

- **H103 ✅.** No violation of (2a–c) for 3 ≤ N ≤ 10⁶.
- **H104 ✅.** Share of composites with ℓ(N) > √N by decade of N: 10.1 %, 6.3 %, 3.8 %, 2.24 %, 1.25 % (N up to 10², …, 10⁶); with the level-one
  quantity β(N) > √N: 7.3 %, 3.4 %, 1.5 %, 0.70 %, 0.29 %. First cases (N, ℓ, γ): (9, 4, 2), (25, 8, 4), (33, 16, 2), (49, 24, 6), (57, 8, 2), (65, 32, 4), (81, 16, 2),
  (91, 18, 6). The prior (1 – 4 %) held.
- **H105 ✅,** below the prior: ℓ(N) > β(N) for 27.1 % of the composites in the last decade (21.6 %, 24.7 % in the two before), not 40 – 70 %.
  Depth admits more divisors in about a quarter of the cases, slowly more often.
- Readouts. Largest log ℓ/log N = 0.949 at N = 860161 = 59·61·239, where ℓ = (N − 1)/2 = 2¹²·3·5·7 lies under N. Odd composites with
  (N − 1)/2 ≼ N: 9, 33, 49, 65, 161, 385, 705, 961, 1025, 1537, 1729, 2881, … — so no exponent θ < 1 makes "F | N − 1, F ≼ N, F > N^θ" a proof
  in this range (whether the family is infinite: not examined). g(N) = N − 3 for 3131 odd composites (15, 39, 87, 123, 159, …; for odd
  composite N this is the largest possible value, g ≤ (N − 1)(1 − 1/r) with a private prime r ≤ (N − 1)/2; for even N = 2·prime with
  N − 1 prime, g = N − 2, section 42): closeness of g(N) to N − 1 in size says nothing, only equality does.
- Certificate size (readout, primes in (5·10⁵, 10⁶]): mean number of nodes Σ_r e_r(p) = 2.017 log p, mean number of distinct
  primes 0.588 log p. Post hoc: 2.017 agrees with Σ_r α_r from sections 39 and 42 (1.220 + 0.273 + 0.118 + 0.054 + 0.9·Σ_{r ≥ 11} 1/(r log r) ≈ 2.04).
  With the same law the number of modular multiplications of a Pratt certificate, ≈ Σ_r e_r(p)·log₂ r per exponentiation, is
  of order log p · Σ_{r ≤ p} 1/r ≈ log p · log log p — superlinear, the shape of Bayless' theorem (more than C log p multiplications for
  almost all primes, every C; known to me from the search summary and the survey arXiv:0810.2067 only). A heuristic
  consistency, not a derivation.

**Answer to the two questions.**
- *Connection with Pocklington:* yes, a precise one-sided one. g(N) = N − 1 is Lucas' theorem (the complete case of
  Pocklington) with the witnesses removed; a Pocklington certificate with factored part F proves F | γ(N) ≼ g(N); the lattice
  statement F ≼ g(N) is strictly weaker (pooling over the prime factors and over the depth of the tree) and is not a proof
  at any size of F seen. Pocklington reads one row of τ through the group (ℤ/N)^×; g is built from (1 − τ)^{−1}.
- *Help with primality:* not as a test or a certificate of a given N — (3) sharpens section 48: reading e(N) factors N,
  and what a primality proof needs is one partially known row of τ plus witnesses, which the lattice forgets. What the
  coordinates do describe is the *cost and shape of Lucas–Pratt certificates* (node counts α_r, the readout above) and, by (4),
  the same for N + 1 certificates in the twin basis.

**Open directions** (gated).
- *Certificate cost from the coordinate laws* — channel matches (coordinates count certificate nodes; the question is
  certificate size). Literature gate: Bayless (2008) and Ford–Konyagin–Luca cover the number of multiplications, the
  height and the number of distinct primes; both must be read before anything is claimed. Speculative as to novelty:
  the constants (2.02 nodes, 0.59 distinct primes per log p at 10⁶; the second cannot be a true constant if FKL's count of
  distinct primes is sublinear — to be checked against their theorem).
- *The N + 1 mirror made exact:* state Morrison's theorem in the basis W as in (2) (γ⁺(N) built from p − (D/p), chain to the join
  of N and N + 1). Cheap, symbolic; value: closes the dictionary of (4). Would need Morrison's note first.
**Considered and rejected:** g as a primality test (3); "lattice Pocklington" with a size threshold (H104 readout: ℓ = (N − 1)/2 for
composite N); reading τ² without factoring N (no group acts — channel mismatch: (ℤ/N)^× knows the orders p − 1, not the
primality or the predecessors of their prime factors); the coordinate statistics as a test (section 48).

## 51. Can the meet be a fixed point of a function f[p, q, ·]? (2026-11-27)

Jan: may a function f exist so that `f[p, q, #] == # &@SuperparticularGCD[p, q]` holds for any rational p/q?
As written the condition is satisfied by f[p, q, x] = x, so it has content only with two extra requirements:
(U) the meet is the *only* fixed point, (C) f is not allowed to compute the Pratt coordinates.

- **(U) alone: yes (✅; 2000 integer pairs ≤ 10⁶ and 500 rational pairs, `SuperparticularAddress`).** T is an isomorphism of
  (ℚ>0, ∧) onto (ℚ>0, gcd) (section 30), so p ∧ q = T⁻¹(gcd(T(p), T(q))) = G/φ*(G) with G = gcd(T(p), T(q)), T(n) = ∏_j φ*^j(n). Then
  **f[p, q, x] = x · gcd(T(p), T(q))/T(x)** has x = p ∧ q as its unique fixed point (T is injective). It needs T, i.e. the iterated
  totient, i.e. the factorisations of p, q, p′ − 1, …
- **(C) as "computable in polynomial time without the factorisations": no, conditionally (🤔 conditional argument, not a
  proof).** For a prime r, r ∧ N = r ⟺ r ≼ N ⟺ r occurs in the Pratt tree of N (section 44, Corollary 1; rechecked on 1200 pairs).
  So testing the candidate x = r in such an f decides whether r lies in the tree of N, which for N = pq contains the
  question "does r divide φ(N)?" — the Φ-hiding problem of Cachin–Micali–Stadler (1999: deciding whether a given small prime
  divides φ(m) for a composite m of unknown factorisation is assumed intractable; r ≪ N^{1/4}). The two questions differ by
  the event "r sits deeper in the tree", of probability ≈ 0.9 log N/(r log r) by section 42, negligible for large r. So an
  efficient f with property (U) would break Φ-hiding (heuristically, through that estimate). The same holds for any
  efficient iteration converging to the meet. Not examined: whether an oracle for ∧ factors N in polynomial time.
- **The exception is the slice of section 50.** On (p, q) = (N − 1, N) the single candidate x = N − 1 can be tested in polynomial
  time (it is primality). Other candidates on the same slice are again statements about the tree of N.
- **(C) as "an algebraic or elementary formula": not expected (🤔, numerical grounds only).** A polynomial relation
  P(p, q, x) = 0 would confine (n ∧ (n + 1))/n to finitely many branches, while by section 39 it is spread like
  exp(−deficit) with a deficit of order √log n. Not proved.
- **Jan's plot of f[p/q, x] − x for x = 1 … p (✅ explained; three examples).** With G = gcd(T(p), T(q)) and c(x) = T(x)/x = T(φ*(x)),
  f − x = G/c(x) − x: a union of lines of slope −1 with intercepts G/c. c(x) = 1 for x = 2^a, 2 for 3·2^a, 4 for 5·2^a and 9·2^a, 8, 12, 16, …,
  but typically c(x) ≈ x^{1.4 – 1.7} (median of log c/log x: 1.38, 1.60, 1.75 for p = 720, 5040, 30031), so most points lie on y = −x itself
  (G/c(x) < 1 for 30 %, 67 %, 94 % of the x). The lines carry G only as their common intercept scale; the zero is the single
  point with T(x) = G, at x = G/φ*(G) on the line c = φ*(G) (720/1001: G = 11520, zero at 720, c = 16; 5040/10007: G = 15360, zero at 1920, c = 8;
  30031/65537: G = 4096, zero at 4096, c = 1). No root-finding is involved and nothing is bypassed: drawing the plot uses the
  factorisations behind T(p), T(q) and every T(x), and once G is known the solution is immediate.

## 52. Is there anything to squeeze out? A plan (2026-11-27)

Jan: "GCD je rychlé, pořád lepší než faktorizace, že? Cíl průzkumu: superparticular reprezentace nebo něco k ní vedoucí
(gcd, address…), bez rekurzivní faktorizace. Dovedeš takový průzkum naplánovat — máš nápady jak začít, nebo je to předem
prohrané?" Not predetermined lost, but the target has to move: the expensive step is not ∧, it is T.

**Diagnosis: the representation is cheap to use and expensive to enter.** gcd is fast on integers one holds. T(N) is not
such an integer: T(N) = ∏ over the nodes of the Pratt tree of their labels (section 51), so holding T(N) means holding the
factorisation of N, of each p − 1, and so on. Even one step is already the wall: φ*(N) = ∏(p − 1)^{v_p} for N = pq is
φ(N) up to squares, and computing φ(N) for a semiprime is equivalent to factoring. So "without recursive factorisation"
is not the right restriction to relax; *recursion* is not what costs, the *first* step is.

**Inventory: what algebra attached to N is computable without factoring N** (the honest reason the wall is where it is).
Everything one can do with an unfactored N happens in finite rings ℤ[x]/(N, f): the orders of elements there divide
∏_p (p^d − 1)-type numbers, i.e. one *row* of τ in one of the bases of section 37 (d = 1: Pratt basis, N − 1 tests;
d = 2: the twin basis, N + 1 tests; elliptic curves: p + 1 − t). So:
- *Level one, pooled:* accessible (λ(N) = lcm(p − 1) through element orders, γ(N) through Pocklington witnesses, section 50).
- *Level one, per prime r:* "r | φ(N)" is the Φ-hiding problem — assumed intractable for 2 < r ≪ N^{1/4}
  (Cachin–Micali–Stadler 1999). Not quite nothing is accessible: N mod r is free, and for N = pq with xy = N mod r in (ℤ/r)^×
  there are r − 1 residue pairs, of which 2 have a factor ≡ 1 when N ≢ 1 (mod r) but only 1 (namely (1, 1)) when N ≡ 1 (mod r).
  So the free residue gives a factor-2 bias, advantage ≈ 1/r — the classical r = 3 caveat (Gentry–Ramzan), quantified. H107 below.
- *Level two:* only through **smoothness probes**. Pollard's p − 1 decides "some p | N has p − 1 B-smooth" in time ≈ B, and ECM does
  the same for p + 1 − t. In lattice language: *a tree that is shallow and smooth is accessible, a deep or rough one is not*,
  and the cost is exponential in the size of the non-smooth part. This is the sharp form of the "no lever" verdict of
  section 30: the coordinates are the resolvent (1 − τ)^{−1}, the computable world is τ plus smoothness oracles.
So the plan must not aim at "e(N) for unfactored N" (section 51: that is Φ-hiding, and more).

**Where the representation is free (the three entrances).** (i) *Upward-built numbers*: Maurer / Shawe–Taylor prime
generation gives e(p) by construction (`docs/learning/bottom-up-primality-construction.md`). (ii) *Small numbers*: a linear
sieve gives every e(n), n ≤ X, with no factoring at all (all probes of this session). (iii) *Structured families*: 2^k − 1,
k! + 1, 1 + lcm(1..n) (A051453, Jan's `prsti`) where the predecessor factorisation is known by construction.
A useful question must take its input from one of the three.

**Track H — close the door with a theorem instead of a heuristic** (the ∧-oracle; cheap, symbolic + small checks).
What can an oracle for x ∧ N do, for x of our choosing and N unfactored?
1. ✅ *Small coordinates leak.* x = 2^k gives 2^{min(k, e_2(N))}, so binary search returns e_2(N) exactly. For a small prime r,
   x = r^k has e(x) = k·e(r) with known support tree(r), and the returned value factors over tree(r), so min(k e_q(r), e_q(N)) is
   read off for every q ∈ tree(r); with k ≥ log₂ N this gives **e_q(N) for every prime q ≤ B in poly(B, log N) queries** (H106).
2. ✅ *Membership for any prime we can place.* x = r returns r iff r ∈ tree(N) (section 44). So the oracle is a Φ-hiding
   distinguisher up to the event "r sits deeper in the tree than level one", whose probability section 42 estimates at
   ≈ 0.9 log N/(r log r) — to be measured (H108). This replaces section 51's heuristic by a reduction with a measured error term.
3. ⏸️ *Does the oracle factor N?* Unclear, and this is the first real question. Knowing e_q(N) for all q ≤ B is *not* obviously
   enough: in log N = Σ_q e_q(N) log(q/(q − 1)) a large node contributes ≈ e_q/q, so the small coordinates nearly exhaust the
   identity and the large ones (among them the prime factors) are not pinned. The recovery formula
   v_p(N) = e_p(N) − Σ_{q>p} e_q(N) v_p(q − 1) runs the *wrong way* (it needs the large coordinates first). Target: either an algorithm
   (then ∧ is factoring-equivalent, and the door is shut unconditionally) or a proof that the small coordinates carry
   O(1) bits about the factorisation (then the lattice has a genuinely partial oracle, which is interesting in itself).
**Track E — use the entrances** (where the representation costs nothing; modest but positive).
4. *Shared certificates.* For a set S of primes the total Pratt work is the node count of the **join**, the savings are the
   **meets**; the lattice is the exact book-keeping of subtree reuse in batch primality proving. Measurable with the sieve:
   how much does a common pool save for S = all primes in a window, and what is the optimal order? Channel match: the
   coordinates count certificate nodes, the question asks about certificate cost.
5. *Cheap certificates.* Primes with minimal Σ_r e_r(p) log r at a given size (the ILP machinery of the superparticular
   products session applies: minimal representations). Gives "cheap-to-prove primes", a design question, not a test.
6. *The N + 1 mirror* (section 50's open item): Morrison's theorem stated in the twin basis.
**Considered and rejected before starting** (gate #5, channel match): computing e(N) or any single large coordinate for
unfactored N (Φ-hiding / factoring); a closed formula for p ∧ q (section 51); reading τ² without a smoothness probe (no
group of order involving φ*(φ*(N)) is attached to N — the natural channel of ℤ/N is level one only); the plot of
f[p/q, x] as a root-finding problem (section 51: the lines are T(x)/x, the zero is G/φ*(G), everything already known).

**Probe 22** (`scripts/probe22-oracle-and-residues.py`; sieve to 10⁴, semiprimes N = pq with p ≠ q in (10³, 10⁴), 200000 samples,
seed 22; one dry run with statistics suppressed). Seen before: nothing of this kind in the session.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H106 | The ∧-oracle leaks small coordinates exactly (Track H item 1) | recovered e_q(N) = true e_q(N) for all q ∈ tree(r), r ∈ {3, 5, 7, 11}, on every sample | any mismatch | 🤔 (proved) |
| H107 | The free residue gives the factor-2 bias: P(r \| φ(N) \| N ≡ 1 mod r) ≈ 1/(r−1), P(· \| N ≢ 1) ≈ 2/(r−1) | both within 10 % relative for r = 3, 5, 7, 11, 13 | either outside 25 % | 🤔 |
| H108 | The oracle's error in the Φ-hiding reduction is the deep-node term | mean of P(r ∈ tree(N) \| r ∤ φ(N)) · r log r/log N over primes 20 < r < 100 in [0.5, 2] | outside [0.2, 5] | 🤔 |

Priors: H106 is proved, the run is a check of the implementation; H107 holds with a small correction from p ≡ q (excluded)
and from r | N; H108 the ratio a little below 1 (section 42 measured 0.9 for the *total* node law, deep nodes are a part of it).
Readouts: the advantage of the residue distinguisher as a function of r; the share of samples where r ∈ tree(N) but r ∤ φ(N)
for small r (the oracle's error there); how many bits of the factorisation the small coordinates determine, measured as the
number of semiprimes in the sample sharing a given vector (e_q(N))_{q ≤ 100} (the first empirical word on Track H item 3).

### Results (probe 22)

(pending)
