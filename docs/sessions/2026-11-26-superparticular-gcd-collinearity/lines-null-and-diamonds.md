# Lines against the null, and the diamonds

**Date:** 2026-11-26 (follow-up to README sections 27–31)
**Status:** probes 11, 11a, 12 run (pre-registration 1fb75d2, performance fix of probe 12 before any result 3b019b1):
H50–H53, H57, H60 ✅, H56, H58 ❌, H54, H55, H59 ⏸️; probe 11c run (pre-registration 2ceb6a6): H65 ⏸️
**Scope:** (b) what a sum–product statement for the lines of the meet chart would be, and whether the
"depletion ≈ 2/3" and the "0.7" survive a null that respects the support; (c) the empty regions near a = 1/2.
Hypotheses H50–H60 and H65. Scripts `scripts/probe11*.wl`, `scripts/probe12.wl`; outputs `data/probe11-*`, `data/probe12-*`.

Notation as in README section 21 and the notes: e_p coordinates in the basis {p/(p−1)}, ≼ the coordinatewise
order, ∧ = sgcd, f = T⁻¹ (completely multiplicative, f(p) = p/(p−1)), A = f(ℕ). A point of the meet chart is
a = k/q ∈ F_N, b = q − k, s = k ∧ b (an integer, 1 ≤ s ≤ min(k, b)), m = s/q, x = k/s = f(X), y = b/s = f(Y),
gcd(X, Y) = 1. Write f(X) = A_X/B_X in lowest terms. "Half" means the points with a < 1/2 (then x < y);
the other half is its mirror image. Null C permutes the values s inside a denominator class of the half.

## 1. Symbolic: what the point set is, and which theorems can see it

### 1.1 Four elementary statements

**L1 (primitive triple).** ✅ PROVEN. (k, b, s) is the primitive integer vector on the ray (x : y : 1). With
g = gcd(B_X, B_Y): s = lcm(B_X, B_Y), k = A_X B_Y/g, b = A_Y B_X/g, q = (A_X B_Y + A_Y B_X)/g.
*Proof.* (k, b, s) ∝ (A_X B_Y, A_Y B_X, B_X B_Y) and gcd(k, b) = 1, so (k, b, s) is that vector divided by
G = gcd(A_X B_Y, A_Y B_X). Prime by prime, with gcd(A_X, B_X) = gcd(A_Y, B_Y) = 1, G = gcd(A_X, A_Y) gcd(B_X, B_Y).
The primes of A_X divide X, those of A_Y divide Y, and gcd(X, Y) = 1, so G = g. ∎

**L2 (denominator matching on a line).** ✅ PROVEN. Let the point lie on u₁x + u₂y = w (integers, gcd 1; in the
chart: u₁k + u₂b = ws). Then B_X/g divides u₁ and B_Y/g divides u₂; equivalently k = A_X d₂, b = A_Y d₁ with
d₁ | u₁, d₂ | u₂.
*Proof.* u₁ A_X (B_Y/g) + u₂ A_Y (B_X/g) = w g (B_X/g)(B_Y/g). B_X/g divides the second term and the right side,
and is coprime to A_X and to B_Y/g. ∎
So a line of small height only sees pairs whose values f(X), f(Y) have the same denominator up to a divisor of
u₁, u₂, and on it the equation is linear in the numerators: u₁ d₂ A_X + u₂ d₁ A_Y = w d₁ d₂ g. On the pencil line
c (cx − y = c − 1): B_Y | B_X, B_X/B_Y | c, k = A_X.

**L3 (ray bound).** ✅ PROVEN. Let R(N) be the number of distinct x in the half of F_N. Every line not through
(0, 0) has at most R(N) points in the half, and every generic line at most 2R(N) + 1 points in F_N. Moreover
R(N) ≤ 𝒜(⌊(N − 1)/2⌋), 𝒜(H) = #{x ∈ A : numerator of x ≤ H} = #{coprime B ≼ A ≤ H}.
*Proof.* x is constant exactly on the lines through (0, 0); a line not through (0, 0) meets each of them once.
The other half is the mirror image (rays through (1, 0)); the point a = 1/2 adds one. By L1, A_X | k < N/2. ∎
Measured (exploration, N = 140): R = 90 = 0.64 N for 2999 points of the half, against 571 distinct x in one
replicate of null C. So in the half the actual set sits on few rays through the origin; the bound itself is
far from the observed longest lines (26 at N = 140). Growth of R(N): probe 11a (descriptive).

**L4 (rigidity).** ✅ PROVEN. Inside a denominator class, the actual arrangement is the only permutation of the
values with value(k) ≼ k and value(k) ≼ q − k for all k (up to exchanging equal values). The same holds in Jan's
chart for the constraint "every coordinate of g lies between 0 and the coordinates of a and of 1 − a".
*Proof.* value(k) ≼ k and ≼ q − k means value(k) ≼ k ∧ (q − k) = s(k). The rank ρ(n) = Σ_p e_p(n) is strictly
increasing for ≼, and a permutation keeps Σ_k ρ(value(k)); termwise ≤ with equal sums forces equality. For Jan's
chart use Σ_p |e_p| and the fact that the same-sign minimum is the largest element of the two sign-intervals. ∎
Consequence: there is no null between "respects the lattice support" and the actual set. Any comparison
"actual against null" measures how far the null leaves that support. The nulls used below form a chain
C ⊃ S ⊃ R ⊃ {actual}: S keeps value ≤ k (the real-order support m ≤ a), R keeps value ≼ k (the point stays on
a ray x ∈ A through the origin; one-sided). Method check (`data/probe11-precheck.txt`, N = 100, meet chart):
a draw moves 84 % of the values under C, 40 % under S, 22 % under R. In Jan's chart: 77 % under C, 64 % under R.

### 1.2 Channel-match gate for "sum–product rigidity"

Sum–product theorems that bound the points of B × B on a line y = λx + μ (μ ≠ 0) need B to be multiplicatively
structured in the quantitative sense: small doubling K = |B·B|/|B|, or multiplicative energy near |B|³.
Is any truncation of the monoid A like that?

- **Truncation by T-height, A_M = f({1, …, M}).** f is an isomorphism (ℕ, ·) → (A, ·), so |A_M·A_M| is the size of
  the M × M multiplication table, which lies between two constant multiples of M²/((log M)^δ (log log M)^{3/2}),
  δ = 1 − (1 + log log 2)/log 2 = 0.0860713… (Ford, Annals of Math. 168 (2008) 367–433; read from the annotated
  publication list on the author's page, the paper itself not opened). So K ≍ M/((log M)^δ (log log M)^{3/2}),
  against the largest possible (M + 1)/2 and against K = O(1) for a geometric progression.
- **Multiplicative energy.** ✅ PROVEN (elementary). E^×({1..M}) = #{ab = cd} = Σ_{m ≤ M} c_m ⌊M/m⌋², c₁ = 1,
  c_m = 2φ(m), hence ~ (12/π²) M² log M. *Proof.* Write a/c = d/b = u/v in lowest terms: a = ui, c = vi, d = uj,
  b = vj with i, j ≤ M/max(u, v); there are 2φ(m) coprime pairs with max(u, v) = m ≥ 2; Σ_{m ≤ M} φ(m)/m² ~ (6/π²) log M. ∎
  The minimum over all M-element sets is 2M² − M, the maximum of order M³: only a logarithm above the minimum.
- **Solymosi's inequality** E^×(B) ≤ 4|B + B|² ⌈log |B|⌉ (arXiv:0806.1040; from search-result summaries, not opened)
  then gives |A_M + A_M| ≫ M, which is trivial.
- **Truncation by the Farey range** (the one that defines the chart): H59, probe 11a.
- The multiplicatively structured finite subsets are the generalised geometric progressions
  {∏_{p ≤ P} (p/(p−1))^{e_p} : 0 ≤ e_p ≤ h} with K ≤ 2^{π(P)}; inside F_N (numerators ≤ N) they have
  O((2 log₂ N)^{π(P)}) elements, a vanishing part of the ≈ 0.3 N² points.

**Verdict.** The channel does not match. A is a monoid, but its finite truncations are, quantitatively, about as
far from multiplicatively closed as a set can be (doubling within (log M)^{0.09} of maximal, energy within log M
of minimal). No sum–product theorem has a hypothesis that these sets satisfy, so "product-set rigidity /
sum–product phenomenon" is not an explanation of anything measured here; it is at most a name for the
expectation that an equation αf(X) + βf(Y) = 1 has few solutions. What separates the actual set from the null
is not multiplicative structure of the coordinate sets but L3/L4: the actual points sit on few rays, and are
the unique lattice-admissible arrangement.

### 1.3 Finite rank (S-unit) bounds

Beukers–Schlickewei (Acta Arith. 78 (1996), Theorem 1.1, read from the authors' text): if G is the ℚ-closure of
a finitely generated subgroup of (ℂ*)² of rank r, then x + y = 1 has at most 2^{8r+8} solutions (x, y) ∈ G.
Let Γ_P = ⟨p/(p−1) : p ≤ P⟩ = ⟨p : p ≤ P⟩ (unitriangular change of basis), rank π(P). For a line αx + βy = 1 the
pairs (αx, βy), x, y ∈ Γ_P, lie in a group of rank ≤ 2π(P) + 1. Hence:

- ✅ a line αx + βy = 1 with αβ ≠ 0 carries at most 2^{16π(P)+16} points (X, Y) all of whose coordinates are at
  primes ≤ P, uniformly in the line and in N. This includes the horizontal lines x + y = 1/m: "forced" in the
  README means "kept by null C", not "degenerate"; the degenerate lines are those through (0, 0) and (1, 0)
  (x or y fixed), and they do carry unboundedly many P-smooth points (X fixed, Y = 2^j).
- For F_N the coordinates involve the primes up to N, rank ≈ 2π(N): the bound 2^{16π(N)+16} against the bound
  2R(N) + 1 ≤ N² of L3. Even P = 2 gives 2^{32}. **Nothing** for any N one can compute, and nothing
  asymptotically, because the rank grows like N/log N while the trivial bounds are polynomial in N.

### 1.4 Incidence bounds

Szemerédi–Trotter: n points have O(n²/k³ + n/k) lines with ≥ k points (quoted via arXiv:1607.05053, from
search-result summaries). With n ≈ (3/π²)N² and k = cN this allows ≍ N/c³ rich lines, and that many exist in
the classical chart f = id (the lines uX + vY = w of height ≤ 1/c through the primitive points of a triangle:
≍ h · Nh lines of height h, each with ≍ N/h points). So the bound is attained by the classical picture and is
not near our set, which has tens of lines of that length (probe 11: 32–42 generic lines with ≥ 3L/4 points,
≈ 600 with ≥ L/2, against the thousands the bound allows at N = 100–140). It bounds the number of rich lines, never the
length of the longest; for a subset of a Cartesian product the length bound is L3. Elekes-type arguments use
incidences to prove that B + B or B·B is large; here both are already as large as they can be (1.2).

### 1.5 The energy inequalities of the notes are empty

For finite U, V and r(λ, μ) = #{(u, v) ∈ U × V : v = λu + μ}: r ≤ min(|U|, |V|) trivially, while
E_λ = Σ_μ r(λ, μ)² ≥ Σ_μ r(λ, μ) = |U||V|. So max_μ r(λ, μ) ≤ E_λ^{1/2} is never better than the trivial bound when
|U| = |V|; the same holds for Σ_c |Ψ ∩ cΨ|² = E^×(Ψ). A second-moment (energy) statement cannot bound a longest
line; that needs a statement about one line (L3), or a higher moment. Together with the review's remarks
(coprimality ignored; the Farey range is not a product) the paragraph "Two energies" of the notes carries no
information about the measured lines.

### 1.6 Pair bookkeeping

✅ For any n points, Σ over all lines spanned (2-point lines included) of C(len, 2) = C(n, 2). Null C keeps n
and every horizontal line, so pair mass that the actual set has on rays in excess of the null is missing
elsewhere. This does not force anything about long generic lines, because the lines with 2 points are a
reservoir; whether the excess on rays is at least of the size of the deficit on long generic lines is H57.

### 1.7 The right object, and what survives the gate

The count on a generic line is #{coprime (X, Y) in the Farey range : u₁f(X) + u₂f(Y) = w}. Proved about its
maximum: L3 (≤ 2R(N) + 1) and, per line, L2 (the admissible pairs have matched denominators). Proved about the
null: for a fixed generic line the expectation under null C is at most the number of denominators (review, 31.3).
Not proved: any bound of order N for the actual set (R(N) is of order N at N ≤ 140 but need not stay so), and any
lower bound for the null.

Candidates for a sharper statement, each put through the gate:

- *"A × A has small additive energy, hence short generic lines."* Rejected: 1.2 (no multiplicative structure
  in the quantitative sense) and 1.5 (energy does not bound a maximum).
- *"The longest generic line is at most C·N."* Speculative: true for f = id (Bézout), no technique known to me
  for counting k with sgcd(k, b) equal to an affine form. L3 would give it only if R(N) = O(N), which probe 11a
  refutes (R ≈ N^{1.33}); 🔬 the fixed lines of probe 11c carry ≈ 0.12–0.14 N points at N = 1600. Not promoted.
- *"The ratio to the null tends to a constant (0.7)."* Not theorem-shaped: by L4 the ratio is a property of the
  null (how far it leaves the lattice support), not of the set. What can be measured is at which link of the
  chain C ⊃ S ⊃ R the shortening disappears (section 3).

## 2. Method checks before pre-registration

`scripts/probe11-precheck.wl`, output `data/probe11-precheck.txt`. No actual-against-null line statistic of the
test sizes was computed.

- **Null S sampler.** Positions of a class in increasing k; each takes a uniformly random unused value ≤ k.
  The number of choices at step i is d_i = #{values ≤ k_i} − (i − 1) whatever was chosen before (the admissible
  sets are nested), so each admissible labelled permutation has probability 1/∏ d_i. Brute force on the classes
  q = 11, 13, 15, 16, 17, 19 (N = 19): number of admissible labelled permutations = ∏ d_i (4, 4, 2, 1, 120, 144) ✅.
- **Exact marginals under S.** P(position i receives a given labelled value t ≤ k_i) = (1/d_i) ∏_{j₀ ≤ j < i} (1 − 1/d_j),
  j₀ the first position with k_j ≥ t (at each step j ≥ j₀ an unused t is one of the d_j equally likely choices).
  Agrees exactly with brute force on the same classes ✅. So the expectation of a line count under S is exact,
  as under C; no Monte Carlo is needed for S.
- **Expectations against Monte Carlo** (N = 40, five lines fixed by formula, 4000 draws): agreement to ≤ 0.03 for
  C and S ✅. Null C puts 34 % of the values above k at N = 40.
- **Swap chains** (nulls R and X below): 200 n and 800 n proposals per class give the same share of moved values
  (N = 100: R meet 0.23, 0.22; X 0.19, 0.18; R Jan 0.64, 0.64); 200 n is used. In the meet chart R and X are
  nearly rigid.

Seen while debugging, outside the test sizes and not used as evidence: probe 11 at N = 24, probe 11a at
N = 30, 60, probe 12 with N = 75, 150, 300 (closed-wedge values pNG = 1.05, 2.5, 3.2–6.6 for p = 3, 5, 7;
interior slopes ≈ −0.6 on three points).

## 3. Pre-registration: probe 11 (lines against four nulls) and probe 11a

**Design.** N ∈ {100, 120, 140}; charts: meet (m) and Jan's (g); 20 replicates per null and N; seeds
1100000000 + 10⁷·chart + 10⁶·null + 1000·N + r (chart = 1 meet, 2 Jan; null = position in the chart's list,
meet: C, S, R, X, CmS; Jan: C, R, CmR; r = 1 … 20, r = 999 for the calibration of θ).
All nulls act on the half and are mirrored.

| null | definition | charts | expectation |
|---|---|---|---|
| C | uniform permutation of the values inside a class (the old null) | both | exact |
| S | uniform among the permutations with value(k) ≤ k (support m ≤ a) | meet | exact |
| R | swap chain (200 n proposals per class of n, from the actual arrangement) on the permutations with value(k) ≼ k; in Jan's chart: every coordinate of g between 0 and that of a | both | Monte Carlo |
| X | swap chain on the ray labels x = k/s, a label admissible at k′ iff its numerator divides k′; keeps the multiset of rays through (0, 0) of each class, not the levels | meet | Monte Carlo |
| CmS, CmR | matched control: null C applied to a random share θ of each class, θ calibrated so that the share of moved values equals that of S (meet), of R (Jan) | meet, Jan | Monte Carlo |

In Jan's chart there is no real-order support (exploration, N = 140: g·q ≤ k for 13 % of the points only, g up to
120/97), so no null S; a 40 × 40 occupancy test shows a mild version of the confound (10 % of the null C points
in cells empty of actual points, against 2.6 % between two null replicates; meet chart: 52 % against 1 %).

**Statistics.**
- ρ = (longest generic line of the actual set)/(median over replicates of the null's longest generic line).
- T1: for each replicate take its 10 longest distinct generic lines (mirror pairs counted once, ties by the
  canonical triple, among its 60 longest lines); on each, ratio = actual count/E, E the exact expectation
  (C, S) or the mean count over the *other* 19 replicates (R, X, controls); T1 = median over replicates of the
  median ratio. For C and S the Monte Carlo version is reported as a cross-check.
- Pooled: the distinct lines selected by any replicate, by family: P through (1/2, 1/2), A through (1/2, 0),
  B through (−1, 0) or (2, 0), O other; Monte Carlo expectations from the replicates that did not select the line.
- Pair mass in per cent of all pairs: rays through (0, 0), through (1, 0), horizontal, generic ≥ 3 points,
  generic ≥ L/2 and ≥ 3L/4 points (L = the actual longest generic line).
- Evaluation by `scripts/probe11-eval.wl`, written before the run.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H50 | Meet chart: the per-line depletion survives a null that respects the support | T1(S) ≤ 0.80 at every N | T1(S) ≥ 0.95 at every N | 🤔 |
| H51 | Meet chart: the shortening of the longest line survives the support-respecting null | ρ(S) ≤ 0.80 at every N | ρ(S) ≥ 0.90 at every N | 🤔 |
| H52 | Jan's chart, null C, fresh seeds: the 0.7 replicates | ρ(C) ∈ [0.62, 0.78] at every N | ρ(C) ∉ [0.55, 0.85] at some N | 🤔 |
| H53 | Jan's chart: per-line depletion on the null's longest lines | T1(C) ≤ 0.80 at every N | T1(C) ≥ 0.95 at every N | 🤔 |
| H54 | Jan's chart: the one-sided lattice constraint (null R) removes the shortening | ρ(R) ≥ 0.90 and T1(R) ≥ 0.95 at every N | ρ(R) ≤ 0.80 at every N | 🤔 |
| H55 | Meet chart, nulls R and X (nearly rigid): no shortening left | ρ ≥ 0.90 and T1 ≥ 0.95 at every N, both nulls | ρ ≤ 0.80 at every N for one of them | 🤔 |
| H56 | Meet chart, null S: the reviewer's split — family A below, family B above expectation | pooled median ratio A ≤ 0.90 and B ≥ 1.00 at ≥ 2 of the N where both families have ≥ 3 lines | A ≥ 1.00 or B ≤ 0.90 at ≥ 2 such N | 🤔 |
| H57 | Bookkeeping (meet, null C): the excess pair mass of the actual set on forced lines is at least the pair mass missing on its long generic lines | D_forced ≥ D_long > 0 at every N | D_forced < D_long/2 at every N | 🤔 |
| H58 | Respecting the support matters beyond moving fewer values | ρ(S) ≥ ρ(CmS) + 0.05 at every N | ρ(S) ≤ ρ(CmS) + 0.02 at every N | 🤔 |
| H59 | (probe 11a) The Farey truncation is not multiplicatively structured: 𝔛_N = all x of the chart | \|𝔛·𝔛\| ≥ ½ \|[M]·[M]\|, M = \|𝔛\|, at N = 100 and 140 | \|𝔛·𝔛\| ≤ \|𝔛\|^{1.5} at either N | 🤔 |

D_forced = pair mass on forced lines (types 1–3, ≥ 3 points) of the actual set minus that of the null (mean);
D_long = pair mass on generic lines with ≥ L/2 points of the null (mean) minus that of the actual set.

**Priors and caveats, stated in advance.**
- H50, H51: the review's in-support estimate (0.95, one replicate) is an underestimate of a support-respecting
  null's expectation, so the truth should lie between 0.67 and 0.95; an "inconclusive" outcome is likely.
- H55: R and X move only ≈ 20 % of the values in the meet chart, so the outcome "≥ 0.90" is expected for a
  trivial reason and will be reported as "nearly rigid null, uninformative"; only the falsifying outcome would
  carry information. H54 (Jan's chart, 64 % moved) is the real test of the one-sided constraint, with CmR as
  control.
- H57 is a necessary condition for the bookkeeping explanation, not a proof of it; null X, which keeps the rays
  of the half, is reported next to it.
- H52 concerns only the meet chart's sister claim "0.7 in Jan's chart"; run 2 used 100–200 replicates, this is a
  replication with 20.
- Probe 11a also reports, without hypothesis: R(N), R(N)/N, 𝒜(⌊N/2⌋) and the share of points on the heaviest
  1, 5, 20 rays for N = 100 … 1600 (does the ray bound L3 stay of order N?).

### Results (probes 11, 11a)

Outputs `data/probe11-N100/N120/N140.{m,txt}`, `data/probe11-evaluation.txt` (the pre-registered evaluation),
`data/probe11a-output.txt`. Triples are N = 100, 120, 140. Longest generic line of the actual set: 20, 23, 26 (meet),
19, 21, 25 (Jan). Rays = distinct a/value in the half (actual: 58, 71, 90 meet; 294, 393, 510 Jan).

| chart, null | moved values | ρ | T1 (IQR over replicates) | rays |
|---|---|---|---|---|
| meet, C | 0.85, 0.86, 0.87 | 0.70, 0.72, 0.69 | 0.69, 0.73, 0.67 (0.63–0.74) | 322, 438, 565 |
| meet, S | 0.40, 0.45, 0.49 | 0.80, 0.74, 0.76 | 0.80, 0.77, 0.74 (0.70–0.81) | 136, 191, 247 |
| meet, CmS | 0.40, 0.45, 0.49 | 0.87, 0.87, 0.81 | 0.90, 0.88, 0.83 (0.80–0.95) | 245, 347, 464 |
| meet, R | 0.22, 0.26, 0.29 | 0.95, 0.96, 0.96 | 0.95, 0.96, 0.94 (0.92–0.98) | 55, 70, 88 |
| meet, X | 0.19, 0.20, 0.22 | 1.00, 1.00, 1.00 | 1.00, 1.00, 1.00 | 58, 71, 90 |
| Jan, C | 0.78, 0.78, 0.81 | 0.67, 0.68, 0.68 | 0.69, 0.67, 0.66 (0.64–0.72) | 371, 510, 665 |
| Jan, R | 0.63, 0.65, 0.67 | 0.86, 0.81, 0.86 | 0.85, 0.87, 0.80 (0.78–0.89) | 288, 394, 510 |
| Jan, CmR | 0.63, 0.65, 0.67 | 0.73, 0.70, 0.74 | 0.73, 0.78, 0.76 (0.71–0.82) | 362, 496, 654 |

For C and S the Monte Carlo version of T1 agrees with the exact one (0.69, 0.73, 0.66 and 0.80, 0.75, 0.74).

- **H50 ✅.** T1(S) = 0.796, 0.767, 0.740: on the lines where the support-respecting null expects most, the actual
  set has about three quarters of the expectation.
- **H51 ✅ by the letter.** ρ(S) = 20/25, 23/31, 26/34 = 0.80, 0.74, 0.76; N = 100 is exactly on the inclusive bound.
- **H52 ✅.** ρ(C) in Jan's chart = 19/28.5, 21/31, 25/37 = 0.67, 0.68, 0.68.
- **H53 ✅.** T1(C) in Jan's chart = 0.69, 0.67, 0.66: the per-line depletion exists in the chart where the 0.7 was found.
- **H54 ⏸️.** ρ(R) = 0.86, 0.81, 0.86 and T1(R) = 0.85, 0.87, 0.80 in Jan's chart: between the thresholds. The control
  with the same share of moved values stays at 0.73, 0.70, 0.74. So keeping each g between 1 and a in the lattice
  removes about half of the shortening, and this is an effect of the constraint, not of moving fewer values.
- **H55 ⏸️ by the letter** (T1(R) = 0.941 < 0.95 at N = 140; everything else ≥ 0.95). As announced, uninformative:
  R and X move 19–29 % of the values.
- **H56 ❌.** Under S, family B is the most depleted (0.81, 0.79, 0.74; 19–23 of the ≈ 38 selected lines) and family A
  has 4–5 lines at 0.84, 1.00, 0.96. Under C the order is reversed (A 0.52, 0.57, 0.59; B 0.78, 0.74, 0.68). The split
  "A below, B above" of 31.3 was a property of the in-support part E_in, not of a support-respecting null.
- **H57 ✅ by the letter, not as an explanation.** D_forced = 5.6, 4.8, 4.1 % of all pairs, D_long = 0.19, 0.17, 0.15 %.
  But the excess on rays is paid by the 2-point lines: generic lines with ≥ 3 points carry *more* pair mass in the
  actual set (19.6, 19.4, 19.1 %) than under null C (18.2, 17.4, 16.6 %). The deficit sits only at the top
  (≥ L/2: 0.80, 0.48, 0.40 % against 0.99, 0.65, 0.55 %; ≥ 3L/4: 0.11, 0.06, 0.05 % against 0.33, 0.21, 0.17 %; number of
  lines with ≥ 3L/4 points: 42, 32, 40 against 100, 92, 108). Conservation of pairs does not produce it.
- **H58 ❌.** ρ(S) − ρ(CmS) = −0.07, −0.13, −0.05 (T1: −0.11, −0.12, −0.09): a shuffle that respects the support makes
  *longer* lines than an unconstrained shuffle of the same share of values. Respecting the support is not what
  matters. (Post hoc: S randomises the positions with large k completely and pins those with small k; CmS
  dilutes the shuffle over the class.)
- **H59 ⏸️ by the letter.** \|𝔛·𝔛\|/\|[M]·[M]\| = 0.541 (N = 100, M = 468) and 0.496 (N = 140, M = 745), against the
  threshold ½. Doubling K = 66, 93 (largest possible 234, 373), energy 12.6, 14.9 × \|𝔛\|² against 7.0, 7.5 × M² for
  {1..M}. The Farey truncation has half the products and twice the energy of an interval of integers: somewhat
  more structure than A_M, nowhere near small doubling (K ≈ \|𝔛\|/8). The verdict of 1.2 stands; my threshold sat
  at the measured value.

Descriptive.
- The actual set's own ten longest lines: median actual/E = 1.18, 1.05, 1.31 under C, 1.00, 1.03, 1.02 under S. At
  N = 140 they are 3 of family B, 2 of A, 1 of P, 4 other; the longest lines at N = 120, 140 are of family B
  (4a − 23m + 4 = 0, i.e. 2f(X) + f(Y) = 23/4, 26 points; 8a − 59m + 8 = 0), the pencil line c = 3 (4a − 2m − 1 = 0) is the
  longest only at N = 100.
- Highest exact expectations at N = 140: under C three lines of family A (31.3, 31.2, 30.1), under S three of
  family B (31.4, 31.1, 29.4). In the (x, y) chart A and B are the lines of slope 1 and −2, −1/2: the directions
  of lowest height after slope −1 (the levels, kept by all these nulls).
- Rays (probe 11a): R(N) = 58, 155, 356, 905, 2311 for N = 100, 200, 400, 800, 1600, so R/N = 0.58 … 1.44 (R ≈ N^{1.33});
  𝒜(⌊N/2⌋) = 221, 588, 1559, 4084, 10710. The bound L3 is not of order N. Share of the points of the half on the
  heaviest 1, 5, 20 rays: 31, 55, 87 % at N = 100 and 6, 14, 27 % at N = 1600: the concentration fades slowly.
- The ray count does not order the nulls (CmS has more rays than S and shorter lines), and Jan's chart has no
  ray concentration (294 rays against 371 under C at N = 100) but the same 0.7. L3 is true, not the explanation.

**Post hoc** (written after the outputs were seen; `scripts/probe11b-posthoc.wl`, `data/probe11b-posthoc.txt`):
the decomposition suggested by L4. On the lines selected by ≥ 2 null C replicates (34, 29, 29 lines) the share of
the exact E_C that sits at lattice-admissible targets (t ≼ k ∧ (q − k)) is 0.52, 0.47, 0.42 (medians); at targets
above k 0.31, 0.31, 0.37 (the review found 0.32 on one replicate). The actual set hits 28–42 % of the admissible
targets, i.e. actual/E_admissible = 1.31, 1.20, 1.66 (family A ≈ 1.0, family B ≈ 1.9–2.1). So the 0.65–0.73 against
null C is a product of two opposite effects: about half of the null's expectation is at positions the lattice
forbids, and at the allowed positions the actual set is above the null frequency.

**What is left of "0.7" and of "depletion ≈ 2/3".**
1. As measured ratios against null C both are solid in both charts: longest line 0.67–0.72 of the null's
   (Jan's chart replicated; meet chart now settled, H18 was inconclusive), per-line 0.66–0.73 on the null's ten
   longest lines (three N, 20 replicates each; probe 8 had one).
2. The support confound of 31.3 does not account for it: against the null that respects m ≤ a the two ratios
   are 0.74–0.80 at N ≤ 140 (the in-support estimate "≈ 0.95" was an overcorrection), and on fixed lines the
   ratio against E_S falls to 0.58 at N = 1600, the level of null C (probe 11c).
3. Both numbers are relative to the null. Along the chain of nulls the ratio rises with the constraint
   kept and with the share of values left in place (ρ averaged over the three N — meet: 0.70, 0.77, 0.85, 0.96, 1.00
   for C, S, CmS, R, X; Jan: 0.68, 0.72, 0.84 for C, CmR, R), and by L4 it is exactly 1 at the end of the chain. Against null C the per-line ratio
   is stable or slowly falling in N on fixed lines (0.65 → 0.61 meet, 0.66 → 0.55 Jan, N = 140 → 1600; probe 11c);
   whether ρ stays near 0.7 beyond N = 140 is not measured.
4. The reading "product-set rigidity / sum–product" is withdrawn (1.2, 1.5); "pair bookkeeping" (H57) and
   "support" (H58) are not the mechanism either. What the data support is a description, not a mechanism: on the
   lines of lowest height in the (x, y) chart the actual set carries about 0.6 of what a shuffle of the values
   inside denominator classes puts there.

## 3b. Pre-registration: probe 11c (is the depletion stable in N?)

Added after the results of probe 11 (commit 876a7e9), which leave the notes' question "is the factor stable in N?"
open beyond N = 140, where all pairs cannot be enumerated. `scripts/probe11c.wl`: no pair enumeration; fixed
lines, exact counts and exact expectations for N = 140, 200, 400, 800, 1600.

- Lines: for each of (meet, C), (meet, S), (Jan, C) the 12 pooled lines of probe 11 at N = 140 with the highest
  exact expectation (already known: their ratios at N = 140 have medians ≈ 0.65, 0.75, and for Jan's chart the
  value of the stored data). They were selected by the null's replicates at N = 140, so N > 140 is out of sample
  in N but not in the choice of lines; lines of larger height that become long only at larger N are not covered.
- U(N) = median over the 12 lines of actual count/exact expectation (E_C for the two C sets, E_S for the S set).
  Sanity: counts and expectations at N = 140 must reproduce the stored ones.
- Also reported (descriptive): the share of E_C at lattice-admissible targets and at targets above k.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H65 | The per-line depletion on the lines of highest expectation is stable from N = 140 to N = 1600 | \|U(1600) − U(140)\| ≤ 0.10 in all three sets | U(1600) ≥ U(140) + 0.15 in at least two sets, or U(1600) ≥ 0.95 in one | 🤔 |

Numbering: this hypothesis was pre-registered as H61 (commit 2ceb6a6) and renamed H65 after the results, because
README section 32 uses H61–H64; label only, no text or threshold changed.

Prior: none firm. The concentration on rays fades with N (31 % → 6 % on the heaviest ray), which would let the
ratio drift towards 1; the share of null C values above the support was 0.36 at all three N, which would not.

### Results (probe 11c)

Output `data/probe11c-output.txt`, `data/probe11c-fixed-lines.m`. Sanity ✓ (counts and exact expectations at
N = 140 reproduce probe 11 in all three sets, including the vectorised E_S).

| set (12 fixed lines) | U(N) for N = 140, 200, 400, 800, 1600 | quartiles at 1600 | largest count, largest E at 1600 |
|---|---|---|---|
| meet, top lines of C, against E_C | 0.647, 0.608, 0.631, 0.620, 0.606 | 0.56–0.64 | 217, 317 |
| meet, top lines of S, against E_S | 0.743, 0.661, 0.616, 0.589, 0.583 | 0.52–0.64 | 197, 294 |
| Jan, top lines of C, against E_C | 0.661, 0.601, 0.576, 0.554, 0.548 | 0.51–0.63 | 184, 303 |

- **H65 ⏸️ by the letter**: U(1600) − U(140) = −0.04, −0.16, −0.11, so not within ±0.10 in two sets; the falsifying
  outcome (fading towards 1) did not occur in any set. The ratio falls slowly instead.
- 🔬 On these lines the depletion is not a small-N effect: 0.61 (meet) and 0.55 (Jan) of the null C expectation
  at N = 1600, with counts near 200.
- The support-respecting expectation does not help at larger N: actual/E_S falls from 0.74 to 0.58 and meets the
  C level; on the C lines actual/E_S = 0.70, 0.64, 0.62, 0.59, 0.59, i.e. E_S ≥ E_C from N = 400 on. The higher ratios of
  S at N ≤ 140 come from S being half rigid there (40–49 % of the values moved), not from the removal of a confound.
- Descriptive: the share of E_C at lattice-admissible targets on the C lines falls 0.42, 0.39, 0.31, 0.25, 0.20 while
  the share above k stays 0.37, 0.35, 0.36, 0.37, 0.37 and the ratio stays near 0.6. So the post hoc split of
  probe 11b ("half of the expectation at forbidden positions, enrichment at the allowed ones") is bookkeeping
  whose two factors each drift by a factor 2; it is not a mechanism.
- Not covered: the longest line of a null replicate (ρ) beyond N = 140, and lines that are not among the 12.

## 4. Symbolic: the diamonds

Fix an odd prime p, λ = p/(p − 1), r = 1/λ. The rays X = p (m = ra) and Y = p (m = r(1 − a)) cross at (1/2, r/2),
which is not a point of the chart (X = Y = p is not coprime).

**D1 (the diamond is a corner of the product).** ✅ PROVEN. The upper wedge W_p = {m ≥ r·max(a, 1 − a)} is
{x ≤ λ, y ≤ λ}, and A ∩ [1, λ] = {λ} ∪ {f(X) : every prime factor of X exceeds p, f(X) < λ} =: f(R_p).
*Proof.* m ≥ ra ⟺ x ≤ λ; m ≥ r(1 − a) ⟺ y ≤ λ. If a prime ℓ ≤ p divides X then f(X) ≥ ℓ/(ℓ − 1) ≥ λ, with equality
only for X = p. ∎ So the points of the wedge are the coprime pairs from R_p, and the three other sectors at the
crossing are (x > λ or y > λ). Emptiness near the tip of the wedge is the statement that λ is not approached
from below inside A at bounded height.

**D2 (height above the tip; lower bound).** ✅ PROVEN. For a point of F_N put h = m − r/2 = (2ps − (p − 1)q)/(2pq).
The numerator is even, so every point with m > r/2 — in the wedge or not, in any window — has h ≥ 1/(pq) ≥ 1/(pN).
Every wedge point has h > 0 and |a − 1/2| ≤ h/r.
Hence the tip gap G_p(N) = min{h : wedge points of F_N} satisfies p·N·G_p(N) ≥ 1, and the choice of a window
is immaterial: a window |a − 1/2| < w(N) contains all wedge points with h < r·w(N), so for N·w(N) → ∞ (in
particular a fixed window) the gap above r/2 inside the window is the same quantity once G_p(N) < r·w.
The gap cannot close faster than 1/N for the trivial reason that m has denominator ≤ N.

**D3 (boundary points).** ✅ PROVEN. Let X ∈ R_p, X ≠ p, f(X) = A/B, c = pB − (p − 1)A > 0 (so λ − f(X) = c/((p − 1)B);
for X > 1, c is even, since A is odd and B even). The point (X, p) lies on the edge m = r(1 − a) of the wedge, with
g = gcd(B, p − 1), k = A(p − 1)/g, b = pB/g, q = (2(p − 1)A + c)/g and h = (p − 1)c/(2pgq).
*Proof.* L1 with f(p) = p/(p − 1). ∎ For p = 3: g = 2, q = 2A + c/2, h = c/(6q); c = 2 gives h = 1/(3q), equality in D2.

**D4 (children).** ✅ PROVEN. Let X₀ ∈ R_p with f(X₀) = A₀/B₀ and c₀ = pB₀ − (p − 1)A₀, and ℓ > p a prime, ℓ ∤ B₀.
Then X₀ℓ ∈ R_p iff ℓ > pB₀/c₀, and c(X₀ℓ) = (c₀ℓ − pB₀)/gcd(A₀, ℓ − 1). If c₀ = 2, write ℓ = (p − 1)A₀/2 + 1 + t,
t ≥ 1: then c(X₀ℓ) = 2t/gcd(A₀, t), which equals 2 iff t | A₀; the new numerator is A₀ℓ/gcd(A₀, t).
*Proof.* pB₀(ℓ − 1) − (p − 1)A₀ℓ = c₀ℓ − pB₀, and A₀ℓ/(B₀(ℓ − 1)) is reduced by gcd(A₀, ℓ − 1). For c₀ = 2,
pB₀ = (p − 1)A₀ + 2, so c₀ℓ − pB₀ = 2t and gcd(A₀, ℓ − 1) = gcd(A₀, t). ∎
For p = 3 the root is X = 5 (5/4, c = 2) and the c = 2 tree starts
5 → 35 (35/24), 55 (11/8) → 35·37 (1295/864), 35·41 (287/192), 35·43 (215/144), 35·71 (71/48), 55·13 (143/96),
55·23 (23/16) → …, i.e. boundary points with q = 2A + 1 = 11, 71, 23, 2591, 575, 431, 143, 287, 47 and h = 1/(3q)
exactly. Whether the tree has nodes at every scale is a question about primes among (p − 1)A₀/2 + 1 + t, t | A₀
(Dickson-type; a node with numerator A₀ has d(A₀) candidates, each prime with probability about 1/log A₀):
not provable, plausible.

**Two and three primes.** For X = ℓ₁ℓ₂, n_i = ℓ_i − 1, n = p − 1:
λ − f(X) = ((n₁ − n)(n₂ − n) − n(n + 1))/(n n₁ n₂), so X ∈ R_p iff (ℓ₁ − p)(ℓ₂ − p) > p(p − 1), and the distance is
bounded below over all two-prime X (it tends to λ − f(ℓ₁) > 0 as ℓ₂ → ∞); for p = 3 the minimum is 1/24 at
X = 35. Two primes give a fixed distance, no rate, and the Farey bound plays no role. With three primes, D4
adds for each two-prime X₀ the primes above pB₀/c₀; the closest have c = 2 and numerator ≈ (p − 1)A₀²/2t. In
general each further prime at best squares the numerator, and the Farey bound q ≤ N of D3 reads
A ≤ (gN − c)/(2(p − 1)): only the nodes with numerator below ≈ N/2 (p = 3) exist in F_N.

**Interior points** (x < λ and y < λ) need two coprime elements of R_p, i.e. disjoint sets of primes each with
∏ ℓ/(ℓ − 1) just below λ, and q = (A_X B_Y + A_Y B_X)/gcd(B_X, B_Y). No rate is derived here.

**Gate.** The diamonds are the product form of a one-sided statement about one coordinate: every x₀ = f(X₀) ∈ A is
approached from above by x₀·P/(P − 1) (P prime, at the trivial rate), but from below only by unrelated elements
of A, so the corner {x < x₀, y < y₀} at the crossing of two heavily populated rays is thin near its tip. There is
no anomalous closing rate: the first point above the tip is at the Diophantine distance, G_p(N) ≥ 1/(pN) with
equality for p = 3 at every node of the c = 2 tree; the distribution function of φ(n)/n (continuous, Schoenberg;
singular, Erdős 1939 — both from search-result summaries, not opened) does not enter, because the constraint is
on the numerator of f(X), not on the size of X, and the extremal X are Diophantine, not typical. What probe 12
can still refute is the upper side, G_p(N) = O(1/N).

## 5. Pre-registration: probe 12 (tip gap)

`scripts/probe12.wl`: all wedge points with q ≤ 256000 and b − k ≤ 60 (≤ 2000 for q ≤ 32000); in the wedge
h ≥ r(b − k)/(2q), so a minimum below r·61/(2N) (r·2001/(2N) for N ≤ 32000) is certified. N = 500·2^i, i = 0 … 9;
p = 3, 5, 7. Reported: G_p(N), the point, (X, Y), p·N·G_p(N), the log–log slope over the certified N; the same for
interior points only (descriptive, no hypothesis; certification will often fail for large N).

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H60 | The tip gap closes at the Diophantine rate 1/N | slope ∈ [−1.15, −0.85] for each p and p·N·G_p(N) ≤ 20 at every N | slope > −0.75 for some p, or p·N·G_p(N) at N = 256000 ≥ 4 × its value at N = 4000 for some p | 🤔 |

Sanity (theorem D2): p·N·G_p(N) ≥ 1 in every row; for p = 3 the tree gives G₃(500) ≤ 1/1293 (node 215/144, q = 431).
Prior: D3–D4 and the debug values at N ≤ 300 make the confirming outcome likely; the falsifying outcome would mean
that the tree (and its c > 2 relatives) dies out.

### Results (probe 12)

Output `data/probe12-output.txt`, `data/probe12-tipgap.m` (6.0 million wedge points; every minimum certified).

| p | p·N·G_p(N) for N = 500, 1000, …, 256000 | slope | numerator 2ps − (p − 1)q |
|---|---|---|---|
| 3 | 1.16, 1.16, 1.16, 1.16, 1.54, 1.23, 1.11, 1.23, 1.23, 1.12 | −0.999 | 2 |
| 5 | 2.09, 2.09, 2.02, 2.02, 2.22, 2.08, 2.02, 2.22, 2.12, 2.12 | −0.994 | 4 |
| 7 | 3.58, 3.58, 3.57, 3.57, 3.57, 3.57, 4.76, 3.17, 3.97, 3.27 | −0.998 | 6 |

- **H60 ✅.** Slopes −0.999, −0.994, −0.998; p·N·G_p(N) ≤ 4.8 throughout. Sanity ✓ (G₃(500) = 1/1293 at 215/431).
- Every minimiser is an edge point (X, p) with b = k + 1 and numerator p − 1. This is sharper than D2 and is proved
  below (D5, found after the run): in the wedge 2pq·h ≥ (p − 1)|b − k|.
- Interior points only (descriptive): p·N·G°(N) = 24, 26, 33, 21, 8.1, 16, 24, 31, 37, 44 (p = 3, slope −0.92);
  40, 20, 8.9, 11, 16, 6.7, 13, 11, 16, 20 (p = 5, slope −1.06); 56, 66, 128, 114, 118, 21, 25, 19, 14, 25 (p = 7, slope −1.29).
  The first interior point is 3 to 40 times higher than the first edge point and also closes like 1/N in this range.

**D5 (sharp lower bound and its equality cases; after the run).** ✅ PROVEN. Every wedge point has
h ≥ (p − 1)|b − k|/(2pq), so G_p(N) ≥ (p − 1)/(2pN). The points with h = (p − 1)/(2pq) are exactly (k, b) = (pt − 1, pt) and
their mirrors, with t ∈ 𝒯_p = {t ≥ 1 : (p − 1)t ≼ pt − 1}; then q = 2pt − 1, s = (p − 1)t, Y = p. Hence
(p − 1)/(2pN) ≤ G_p(N) ≤ (p − 1)/(2p·q*), q* the largest 2pt − 1 ≤ N with t ∈ 𝒯_p.
*Proof.* For a < 1/2, m ≥ r(1 − a) gives h ≥ r(1/2 − a) = r(b − k)/(2q), with equality iff y = λ. Equality with
b − k = 1 forces s = (p − 1)b/p, so b = pt, s = (p − 1)t, and x = k/s ∈ A means (p − 1)t ≼ pt − 1. Conversely, if
(p − 1)t ≼ pt − 1 then (p − 1)t ≼ s′ := (pt − 1) ∧ pt, and pt/s′ ∈ A lies below the generator p/(p − 1), so it is 1 or
p/(p − 1); it is not 1 because s′ ≤ pt − 1. ∎
So the tip gap is the question how 𝒯_p is spaced, a Pratt containment between the consecutive integers pt − 1
and pt — the offset j = 1 of README section 23 and the kind of containment of section 25. For p = 3 the nodes of
the tree D4 are elements of 𝒯₃ (t = B/2). Post hoc, descriptive (`scripts/probe12b-posthoc.wl`): 𝒯₃ = 1, 2, 4, 8, 12,
16, 24, 48, 72, 96, 144, 180, 288, 432, …; \|𝒯_p ∩ [1, 10², 10³, 10⁴]\| = 10, 16, 24 (p = 3), 9, 21, 37 (p = 5), 6, 16, 26
(p = 7), 48 elements below 10⁵ for p = 3: a thin set (counting function ≈ T^{0.2–0.26} over the last two decades). The
largest ratio of consecutive q = 2pt − 1 beyond q = 400 is 1.80, 1.50, 2.00, 2.29, 2.00 for p = 3, 5, 7, 11, 13
(pt ≤ 3·10⁵). 🔬 So G_p(N) is within a factor ≈ 2 of its lower bound in that range; that 𝒯_p is infinite with
bounded ratios is not proved (🤔).

**Check of README section 26** (N = 1000, window 0.002, exact values; scratch script, not archived): the gaps of
width > 0.008 start at m = 96/287, 144/391, 192/479, 40/93, 120/263, 396/835 — at the first points above the tips,
(X, Y) = (3, 715), (49, 65), (5, 28441), (7, 35167), (11, 1703), (19, 3197), not at r/2. The second diamond belongs to the
tip X₀ = 49 (r/2 = 18/49 = 0.3673), not to X₀ = 65; 65 is the partner in its first point. The upper ends are the
first interior points (0.3482 for p = 3, consistent with G°₃(1000) above).

## 6. For the notes

**Ready to paste (statements; proofs in sections 1.1, 1.2, 4, 5).**

1. ✅ PROVEN. *Primitive triple.* For a = k/q in lowest terms with pair (X, Y), f(X) = A_X/B_X, f(Y) = A_Y/B_Y and
   g = gcd(B_X, B_Y): k ∧ (q − k) = lcm(B_X, B_Y), k = A_X B_Y/g, q − k = A_Y B_X/g.
2. ✅ PROVEN. *Denominator matching.* If the point lies on u₁x + u₂y = w (coprime integers), then B_X/g | u₁ and
   B_Y/g | u₂. On the pencil line c: B_Y | B_X, B_X/B_Y | c, k = A_X.
3. ✅ PROVEN. *Ray bound.* Let R(N) be the number of distinct x = a/m among the a < 1/2 of F_N. A line not
   through (0, 0) has at most R(N) points with a < 1/2; a generic line at most 2R(N) + 1 points. R(N) ≤ #{x ∈ A :
   numerator ≤ (N − 1)/2}. 🔬 R(N) = 58, 155, 356, 905, 2311 for N = 100, 200, 400, 800, 1600 (≈ N^{1.33}; not O(N)).
4. ✅ PROVEN. *Rigidity.* Among the permutations of the values of m inside a denominator class, the actual
   arrangement is the only one with m ≼ a and m ≼ 1 − a at every point (likewise for g with "every coordinate of g
   between 0 and those of a and of 1 − a"). Any comparison with a shuffled set therefore measures how far the
   shuffle leaves the lattice support.
5. ✅ PROVEN. E^×({1..M}) = Σ_{m ≤ M} c_m ⌊M/m⌋² ~ (12/π²) M² log M (c₁ = 1, c_m = 2φ(m)); with Ford's theorem on the
   multiplication table, f({1..M}) has doubling ≍ M/((log M)^{0.086} (log log M)^{3/2}). The truncations of A are not
   multiplicatively structured in the sense required by sum–product theorems. 🔬 For the x-set of F_N (N = 100,
   140): 468, 745 elements, doubling 66, 93, energy 12.6, 14.9 × \|𝔛\|² (interval of integers: 7.0, 7.5).
6. ✅ (from Beukers–Schlickewei, Acta Arith. 78 (1996), Thm 1.1). A line αx + βy = 1, αβ ≠ 0, has at most
   2^{16π(P)+16} points (X, Y) composed of primes ≤ P, uniformly in N. No information for F_N (rank ≈ 2π(N)).
7. ✅ PROVEN. *Diamonds.* For an odd prime p, λ = p/(p − 1), r = 1/λ: the region m ≥ r·max(a, 1 − a) above the
   crossing of the rays X = p and Y = p is {x ≤ λ, y ≤ λ}, and x ≤ λ iff X = p or X has only prime factors > p with
   f(X) < λ. In it m − r/2 ≥ (p − 1)\|q − 2k\|/(2pq), so the first point above (1/2, r/2) in F_N is at height
   ≥ (p − 1)/(2pN); equality at height (p − 1)/(2pq) holds exactly for (k, q − k) = (pt − 1, pt) with (p − 1)t ≼ pt − 1.
   🔬 For p = 3, 5, 7 and N = 500 … 256000 the first point is within a factor 1.6 of this bound (slopes −0.999,
   −0.994, −0.998); the first interior point is 3–40 times higher. 🤔 That {t : (p − 1)t ≼ pt − 1} is infinite with
   bounded ratios (ratios ≤ 2.3 for pt ≤ 3·10⁵, p ≤ 13).
8. 🔬 NUMERICALLY VERIFIED (N = 100, 120, 140; 20 replicates). Longest generic line relative to the median longest
   line of null C: 0.67, 0.68, 0.68 (Jan's chart), 0.70, 0.72, 0.69 (meet chart). On the ten longest lines of a null C
   replicate the actual set has 0.69, 0.67, 0.66 (Jan) and 0.69, 0.73, 0.67 (meet) of the exact expectation. Against the
   null restricted to m ≤ a (meet chart): 0.80, 0.74, 0.76 and 0.80, 0.77, 0.74. Against a shuffle that keeps g between
   1 and a in the lattice (Jan's chart, 65 % of the values moved): 0.86, 0.81, 0.86, with 0.73, 0.70, 0.74 for an
   unconstrained shuffle of the same share.
9. 🔬 (12 fixed lines per set, N = 140 … 1600, exact expectations.) Actual count/null C expectation: 0.65, 0.61, 0.63,
   0.62, 0.61 (meet), 0.66, 0.60, 0.58, 0.55, 0.55 (Jan); against the support-respecting expectation 0.74, 0.66, 0.62, 0.59,
   0.58. The depletion does not fade with N on these lines.
10. 🔬 In the meet chart the lines with the highest null expectation, and the longest lines of the actual set at
    N = 120, 140, are x − y = μ and 2x + y = μ, x + 2y = μ (slopes 1, −2, −1/2 in the (x, y) chart), not the pencil
    through (1, 1).

**To withdraw from `sgcd-notes.tex`.**
- Section 4, "Two energies": the identity "length of the pencil line = \|Ψ ∩ cΨ\|" (review), the inequality
  max_μ r(λ, μ) ≤ E_λ(A)^{1/2} as a statement with content (it never beats r ≤ \|A\|), and the two sentences "The sum–product
  phenomenon … suggests that the monoid A has small additive energies …" and "A proof would have to quantify how
  far the Farey truncation of A is from being multiplicatively closed."
- "What the measurements say", third item: "on the null's longest lines about 2/3. The longest lines of the two
  sets are different lines: the null's are high-expectation lines plus a fluctuation, depleted in the actual
  set. Depletion and the fluctuation bonus make the 0.7." Replace by items 8–10 (the longest actual line at
  N = 140 is among the null's top lines: 4a − 23m + 4 = 0, 26 points, E_C = 27.3, E_S = 31.1).
- Fifth item (diamonds): "1/f is approached from above only through X with many prime factors. Since products of
  1 − 1/p approximate every number in (0, 1), they should close as N → ∞." Replace by item 7.
- Open questions: "A quantitative sum–product statement for A ∩ (λA + μ) …, and the depletion factor ≈ 2/3: is it
  stable in N?" (channel does not match; stability: item 9) and "Do the diamonds close, and at which rate?" (item 7).
- The phrase "product set A × A" may stay as a description (Theorem 3.2), but the chart is a sparse part of it:
  5999 points for 745 values of x at N = 140.

## 7. Open directions

**Active.**
- *ρ beyond N = 140 without the pair table.* The longest lines of the actual set and of the nulls at N ≤ 140 have
  small coefficients (≤ 59). Enumerate the lines of bounded height directly, count exactly on the actual set and on
  null replicates, N up to a few thousand; answers "is 0.7 a constant" for ρ, which probe 11c answers only for
  fixed lines. Gate: the parameter that matters is the height bound (must be checked against the known top lines
  at N ≤ 140 first); not known because nobody has the object; the technique (exact counting per line) is the
  natural one for the question.

**Speculative (one question in three places; no technique known to me).**
- Density of solutions of w·(k ∧ b) = u₁k + u₂b among coprime pairs: pencil lines (README 25: B ≼ B + cΔ), fixed
  generic lines (probe 11c: counts ≈ 0.12 N, 0.6 of the shuffle expectation), and the tip gap (D5: (p − 1)t ≼ pt − 1).
  All three are Pratt containments between integers in an affine relation. Would need a joint model of the Pratt
  coordinates of n and n + j; Ford–Konyagin–Luca give statistics for one prime at a time. Not to be pursued
  without such a tool.

**Considered and rejected.**
- *Sum–product rigidity as the explanation of the depletion*: the truncations of A have no small doubling and
  nearly minimal multiplicative energy (1.2); energy cannot bound a longest line (1.5).
- *S-unit bounds for line lengths*: rank ≈ 2π(N) (1.3).
- *Incidence bounds*: saturated by the classical chart, far above our counts (1.4).
- *Pair bookkeeping*: the excess on rays is paid by 2-point lines; generic lines with ≥ 3 points carry more pair
  mass in the actual set (H57).
- *Support confound as the explanation*: H50, H51 survive it, H58 shows the matched unconstrained shuffle makes
  shorter lines, and at N = 1600 the support-respecting expectation is the larger one (probe 11c).
- *Few rays (L3) as the explanation*: the ray count does not order the nulls, Jan's chart has no ray concentration,
  and the concentration fades with N while the depletion does not.
- *Lattice-admissible share × enrichment* (probe 11b): the two factors drift by a factor 2 from N = 140 to 1600 at
  constant product.
- *A special closing rate of the diamonds, and a link to the distribution of φ(n)/n*: the first point sits at the
  trivial Diophantine height (D5); the extremal X are not typical.
