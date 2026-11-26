# Lines against the null, and the diamonds

**Date:** 2026-11-26 (follow-up to README sections 27–31)
**Status:** symbolic part done; probes 11, 11a, 12 pre-registered, not yet run
**Scope:** (b) what a sum–product statement for the lines of the meet chart would be, and whether the
"depletion ≈ 2/3" and the "0.7" survive a null that respects the support; (c) the empty regions near a = 1/2.
Hypotheses H50–H60. Scripts `scripts/probe11*.wl`, `scripts/probe12.wl`; outputs `data/probe11-*`, `data/probe12-*`.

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
not near our set, which has a handful of lines of that length. It bounds the number of rich lines, never the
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
  for counting k with sgcd(k, b) equal to an affine form; would need at least R(N) = O(N), which probe 11a
  can refute. Not promoted.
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

*(empty — pre-registration)*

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

*(empty — pre-registration)*

## 6. For the notes

*(after the results)*

## 7. Open directions

*(after the results)*
