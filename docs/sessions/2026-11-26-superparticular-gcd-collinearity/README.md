# Superparticular gcd of a and 1 − a: collinear points

**Date:** 2026-11-26
**Status:** 🤔 pre-registered (hypotheses H1–H5 below, written before the run)
**Paclet:** `Orbit/Kernel/SuperparticularProducts.wl` (`SuperparticularRepresentation`, `SuperparticularCoordinates`)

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

- g(a) = g(1 − a); Denominator[g] divides Denominator[a] (checked to N = 40, assumed in the null model).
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
| H1 | Deficit of long generic lines, k = 6 | z ≤ −2 and p_low ≤ 0.025 at every N ∈ {40, 50, 60, 80, 100, 120} | fails at ≥ 2 of these N | 🤔 |
| H2 | The deficit extends to k = 7, 8 | same criterion at every N ∈ {60, 80, 100, 120} for both k | fails at ≥ 2 cells | 🤔 |
| H3 | The relative deficit 1 − D_6/mean is a finite-size effect | it at N = 120 is below half its value at N = 40 | it does not halve | 🤔 |
| H4 | The k = 4, 5 excess at N = 60 was noise | \|z\| < 2 at ≥ 5 of the 7 N, for k = 4 and for k = 5 | otherwise | 🤔 |
| H5 | The longest generic line is shorter than under null C | actual < null median at every N ≥ 40 | ≥ 2 exceptions | 🤔 |

Prior expectations (from §2, not criteria): H1 likely, H2 unknown, H3 likely (relative deficit
0.28 at N = 40, 0.08 at N = 60), H4 likely, H5 likely.

Scripts: `scripts/collinear.wl` (compiled pair-line codes, null C), `scripts/run.wl` (the run,
4 parallel kernels, raw replicate counts to `data/`).

## 4. Results

*(to be filled after the run)*
