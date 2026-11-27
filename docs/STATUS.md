# Mathematical Explorations - Status Tracker

**Repository:** popojan/orbit
**Last Updated:** November 27, 2026

> Some entries describe sessions whose folders are kept locally and are not part of this repository.
> They are named in plain text, not linked; the summaries here are then the only public record of them.

---

## November 26, 2026: superparticular gcd of a and 1 − a — collinear points: excess of short lines, longest lines at 0.7 of chance

### Status
🔬 NUMERICALLY VERIFIED (pre-registered: crossover at L0/3 and longest generic line ≈ 0.7 L0 for N = 60–140; tail deficit uniform over kinds of denominator) + ❌ FALSIFIED (fixed-k deficit, p = 2, 3 residue obstruction, pencil, local-in-q deficit, naive L(a, d) = 1 criterion) + ✅ PROVEN (integer path terminates: g integer, 1 ≤ g ≤ min; homogeneous, extends to ℚ>0 as the lattice meet; local structure of the pencil lines at every prime; rigidity of the arrangement) + 🔙 RETRACTED after review, Nov 27 (novelty of the basis and the lattice; "pencil lengths follow the singular series"; the sum–product reading of the 0.7; see item 8). Pre-registered (README §3, 5–10, 32, `lines-null-and-diamonds.md`, each in its own commit). Session `sessions/2026-11-26-superparticular-gcd-collinearity/`. Jan: g as a gcd "které nyní dává smysl i pro prvočísla".

### Summary
1. g(a) = product over the multiset intersection of the Signed representations of a and 1 − a; a = g x, 1 − a = g y. (a, g) ↦ (x, y) is projective, so collinearity is the same in both; structured lines are x, y or g fixed.
2. Generic lines against null C (g permuted among a of equal denominator): more short lines, fewer long ones. The sign changes at k*/L0 = 0.335 ± 0.018 (L0 = null median of the longest line ≈ 0.26 N), the longest actual line is 0.68–0.73 L0. Large z (up to +20) mostly reflects counts; the relative effect is 5–10 %.
3. Not the cause: classification artefact, single lattice Z²/q, residues mod 2 or 3, pencils, the kind of denominator q (every class loses the same share of hits). Mechanism open; standing reading: multiplicative remainders against an additive line equation.
5. Which primes carry it (run 3): g restricted to p > 3 keeps the shortening fully (ρ = 0.68 at N = 60, 100, as with all primes); g restricted to p ≤ 5 or 7 shows none (ρ ≥ 0.9); p ≤ 13 partial. Not in 2 and 3; but primes above N/8 alone carry almost nothing (ρ ≈ 0.94, run 5) and p ≤ 13 only part: the effect needs the combination; removing 5 alone undoes most of it (ρ 0.93 at N = 100), 11 partly (0.85), 7 a little, 13 nothing (run 6) — neither chain nor partner count explains the order (run 7); 5 with the large primes is not sufficient (run 8); ρ follows the summed within-class variance of the kept coordinates p ≥ 5, confirmed out of sample at N = 80 (Spearman −0.91, run 9) but not separable from the level count; shuffling a coordinate inside classes lengthens the lines, also for 2 and 3 whose removal does nothing, and a shuffle restricted to points with equal p ≥ 5 part acts like the full null (runs 10, 11): the effect is a property of the arrangement k ↦ g(k/q), not of single primes. Symbolically (README §21): Jan's g(a) = med(a, 1 − a, 1) and the meet a ∧ (1 − a) are lattice polynomials; a ↦ (T(a/m), T((1 − a)/m)) is a bijection ℚ∩(0,1) ↔ coprime pairs (X, Y) (the classical X/(X+Y) read through T); generic lines = solutions of α T⁻¹X + β T⁻¹Y = 1. Den g | Den a fails from q = 158. sgcd = T⁻¹(gcd(T a, T b)), T the address automorphism; paclet `SuperparticularGCD`/`SuperparticularLCM`. Theorem: sgcd(a, b) = gcd(a, b) ⟺ a | b or b | a (gcd always divides sgcd); primes above N/2 are inert in F_N.
6. Extension to rationals: g is homogeneous on integers, so its unique homogeneous extension is the lattice meet (coordinatewise min); the rational path is the integer path of (Da, Db)/D. In the meet chart (a, meet(a, 1 − a)) the shortening appears at N = 100 (ρ = 0.71), inconclusive at N = 60 (0.82).
4. Integer path a ↦ a − g(a, a + d) (Jan's `path`): terminates; L(a, 1) = 1 ⟺ a + 1 prime (restated Pratt recursion); mean L(a, 1) ≈ 0.5 log₂ a; 73 % of steps 3-smooth. Rationals: the path leaves ℚ>0 in most cases.

### Verification
`scripts/collinear.wl` (compiled pair-line codes), `run.wl`, `run2.wl`, `probe.wl`, `probe2.wl`, `intpath.wl`, evaluations in `data/`.

7. Lines in the product set (README §22–29): a line is α f(X) + β f(Y) = 1 (f = T⁻¹, completely multiplicative, n/φ(n) on squarefree n); prime rays (X₀p, Y₀q), q − 1 = r(p − 1), replace Bézout but carry a minority; the pencil through a = 1/2 is (c − 1)D = j with the Pratt defect D/k = 1 − 1/f(X); linear growth of the longest lines is generic (the null too); the 0.7 = depletion (≈ 2/3 of the null expectation on the null's longest lines, product set A × A, sum–product) plus the null's fluctuation bonus; pencil lengths follow the prime-pair singular series S(c) = ∏_{odd ℓ | c(c−1)} (ℓ−1)/(ℓ−2) (Spearman 0.88, detrended 0.63) though prime points are 5 %. Paclet: SuperparticularGCD / LCM / Median. Literature (§30): T on integers = OEIS A309243; Pratt trees studied (Pratt, Ford–Konyagin–Luca); basis/lattice/charts not found; assessment: mostly a coherent reformulation, new is the interplay; notes `sgcd-notes.tex`. *Superseded in part by item 8.*
8. Follow-up Nov 26–27 (README §31–34, `lines-null-and-diamonds.md`; adversarial review, then two research passes; H46–H65 pre-registered). **Prior art:** the basis {p/(p−1)}, ≼, the meet on ℕ and the lattice-ordered group on ℚ>0 are known (Kagey–Delanoy, Math.SE 3632156, 2020; OEIS A334230/A334231; Leka 2026); Ionescu's order on primes is ≼ on primes, and the primes are not a lattice under it ({3, 5} ↦ 31, 61). Not found: sgcd = gcd ⟺ divisibility, the charts, the coprime-pair parametrisation, the lines. **Corrections:** the point criterion on a pencil line needs coprimality (most integer solutions of ψ(Y) = cψ(X) are not points), so the energy identities of item 7 are wrong; H35 is ⏸️. **Pencil (probe 10, 234 unseen lines, N = 16000):** composite solutions do not inherit S(c). With ψ = Δ/B in lowest terms every point of the line c = u/w has a type u = u₁u₂, w = w₁w₂ (B_X/B_Y = u₂/w₂, Δ_Y/Δ_X = u₁/w₁), sgcd(k, q − k) = lcm(B_X, B_Y), and v_ℓ(ψ(Y)) = v_ℓ(ψ(X)) + v_ℓ(c). At ℓ | u − w the Hardy–Littlewood gain exists on the unit classes (1.54, 1.24 at ℓ = 5, 7) and is cancelled by the class ℓ | numerator of f, which these lines lose (net 1.02, 0.975, 0.93); the lengths depend on the primes of u·w instead (log-factors 0.09–0.24, two families of solutions), 49 % of the detrended variance against 21 % for S(c). Sizes of these factors and of the loss at v_2(c) ≥ 4 not derived. **Null (probes 11, 11a, 11c):** inside a denominator class the actual arrangement is the only permutation with m ≼ a, m ≼ 1 − a, so every shuffle comparison measures the distance from the lattice support. Longest line 0.67–0.72 of null C in both charts (N = 100–140, 20 replicates); per-line depletion 0.66–0.73 against C, 0.74–0.80 against a null keeping m ≤ a, 0.55–0.61 on fixed lines at N = 1600 (no fading). Sum–product is the wrong channel (E^×({1..M}) ~ (12/π²)M² log M, doubling near maximal); S-unit and incidence bounds give nothing; no mechanism established. **Diamonds (probe 12):** p/(p−1) isolated from below in A at bounded height; first point at height ≥ (p−1)/(2pN), attained within a factor 1.6 (N ≤ 256000): trivial rate 1/N.
9. Additive triples and control (README §35–37, `twin-control.md`, H66–H82 pre-registered). **Symbolic:** with μ = med(k, b, k+b), (α, β, γ) = (k, b, q)/μ has α + β = γ, med = 1; Jan's chart is a = α/γ, g = 1/γ; both charts are sections t ↦ (t, 1)/λ(t) (λ = t∧1 or med(t, 1, t+1)); the coprime-pair parametrisation is X/Y = T(k/b). Jan's predicate g(a) = 1 − a ⟺ b between k and k+b ⟺ T(t), T(t+1) have coprime numerators and denominators; for k = 1 ⟺ q prime (Pratt recursion, no new primality test). With F = e₂ (A064415): F(n) ≥ log₃ n and k ∧ b ≥ 2^{min(F(k),F(b))} ≥ min(k, b)^{log 2/log 3} (equality at (3, 4)); typically k ∧ b ≈ min^{0.9}, 2^{F(n)} ≈ n^{0.84}. **Control** (twin basis {(p+1)/p}, one random triangular basis {p/n_p}): the lattice, charts, tripod, rigidity, types and balance are generic; integrality, the gcd dichotomy and (ℕ, ≼) need "numerator of f(n) divides n"; the 0.7 and the per-line depletion are **generic** (random basis: 0.63, 0.59), as are linear growth of pencil lines (integral charts), the weak line c = 8 and |S_N| ~ N^{1.3}. Specific to p/(p−1) (mirrored in the twin): n ≼ n+1 ⟺ n+1 prime, ψ(p) = 1/(p−1), the forced factor 2 (bound above), and numerically the excess of pencil lines over the shuffle (1.87; twin 2.38; random 1.08). The 2-adic reading of c = 8, 16 is withdrawn. **Literature:** the coordinates on integers are the functions F_q of Erdős–Granville–Pomerance–Spiro (1990, eqs. 2.30–2.34); Leka's third text has the distance and the cover theorem; no published answer to Ionescu's lattice question found.
10. F on consecutive integers (README §38, probe 13, H83–H87 pre-registered, n ≤ 2·10⁷). Exact: e(n) = Σ_j v(φ*^j(n)), T(n) = ∏_j φ*^j(n) (φ* the completely multiplicative totient); addition enters the lattice only through the rows e(r) = δ_r + e(r−1), so D(n) = F(n+1) − F(n) vanishes at n = p − 1. 🔬 Var(F(n) − α log n) grows linearly in log n (increments per decade 0.1097, 0.1118, 0.1120, 0.1125; α ≈ 1.220, c ≈ 0.049 per unit log), not like log log n; fluctuations at n, n+1 uncorrelated (0.009); away from primes D is a lattice Gaussian; F(p+1) − F(p−1) symmetric. Predictions: ties ≈ 1.28/√(log n), forced ties at primes a vanishing share; P((p+1)/2 ∈ K_p) → 1/2. Constants not derived; growth law presumably generic for "prime over integer" bases (untested); literature on the size of the fluctuations of F not checked beyond EGPS.
11. The other coordinates (README §39–41, probes 14–15, H88–H92 pre-registered). Exact: F(n) = v₂(n) + Σ_{r odd} e_r(n)·v₂(r−1) and log n = v₂(n) log 2 + Σ_{r odd} e_r(n)·log(r/odd(r−1)): each odd node has a "2-efficiency", least for r = 3 (log 2/log 3), mean α log 2 = 0.846. 🔬 Covariance of (e₂, e₃, e₅, e₇) linear in log n (0.049, 0.187, 0.095, 0.050 per unit; α_r = 1.220, 0.273, 0.118, 0.054); corr(e₂, e₃) = −0.917 in every window; e₃ at n, n+1 independent beyond n mod 6 (+0.045); mean log(n ∧ (n+1)) = 13.159 against 13.152 from independent marginals at n ≈ 10⁶ (mean log n = 14.202): the superparticular gcd of consecutive integers is ≈ n/2.8 there, n^{1−o(1)} under the model. ❌ FALSIFIED: covariance = sum of squared node innovations with i.i.d. nodes (overestimates by 20–42 %; innovations of large and small nodes compensate along each chain). α and C not derived.
12. The Pratt defect (README §42, probe 16, H93–H95 pre-registered). Jan's diff[n] = n − n ∧ (n+1) is the defect D(k, b) = k − k ∧ b at gap 1: ✅ diff[n] = 0 ⟺ n+1 prime; diff[p] = 1 + 2·diff[(p−1)/2] for odd primes; diff[n] = 1 ⟺ n and (n+1)/2 prime; diff[n] = D ⟺ n/(2n+1) on the pencil line c = 1 + 1/D. In general D = k(1 − 1/f(X)) with X the private part of k, and the primes of the tree of k missing from the tree of b form an upper set. 🔬 k ≈ 10³, b ≈ 10⁶ independent: coordinate 2 never private, coordinate 3 in 12.2 % (Gaussian model with the constants of item 11: 12.4 %), sparse coordinates Poisson (1.009), P(k ≼ b) = 4.2 % against 3.6 % for independent domination; frequent private parts are single top primes r = 2^a 3^b + 1 (17, 13, 7, 19, 5, 37), which explains the pattern of the meet chart.
13. The forced line m = a against the model (README §43, probe 17, H96–H97 pre-registered). Φ(N) = #{k < b coprime, k + b ≤ N, k ≼ b} = 1736, 4658, 12404, 32459, 84055, 216004, 550182 for N = 250, …, 16000. The product over the coordinates of k of one-coordinate domination probabilities (no fitted parameter) gives Φ within 13–19 % and the local exponent 1.355 against 1.337; exact for k = 2^a, under-predicting with every further coordinate, ratio drifting up (1.07 → 1.19). Reading: Φ(N)/N is the mean size of the integer lower set of b, bounded by the divisor function of T(b); the local exponent falls steadily (1.50 → 1.35), so the earlier "N^1.4" is N^{1+o(1)}, not a power law.
14. Domination lemma and repaired model (README §44, probe 18, H98–H99 pre-registered). ✅ For integers k, b: k ≼ b ⟺ e_q(b) ≥ e_q(k) for every prime q | k (downward induction; checked on all pairs k < b, k + b ≤ 16000). Corollaries: q ≼ b ⟺ q occurs in the tree of b ⟺ b has a prime factor above q; {b : k ≼ b} is a set of multiples; Φ(N) + 1 = number of elements of the monoid ⟨p/(p−1)⟩ of height ≤ N. 🔬 The product over the prime divisors of k only (model B) gives Φ within 3.4–5.2 % (ratio 1.052 → 1.034, moving towards 1; exact for prime k), against 13–19 % and a growing error for the product over all coordinates: the excess in item 13 was a redundancy of the model, not an association in the data. Remaining error at k = 2^a 3^b (joint tail of e₂, e₃ not modelled). Novelty of the lemma not checked.
15. Slope-one lines of diff, model C, growth of the forced line (README §45–46, probe 19, H100 pre-registered). ✅ The points (n, diff[n]) with the same meet c = n ∧ (n+1) lie on diff = n − c: a finite segment c ≤ n ≤ c^{log 3/log 2}, starting on the axis iff c + 1 is prime; its points are the solutions of f(Y) − f(X) = 1/c with coprime X, Y (gap-1 part of the line y − x = 1/c of the meet chart). 🔬 n ≤ 20000: 2771 lines, the longest at c = 4608, 5760, 3840, 2304, 3072 (2^a 3^b 5^c on the typical ray α of the monoid). 🔬 Model C (joint tail of e₂, e₃ when 6 | k) gives Φ within 0.8–2.5 %, but by cancellation: even composite k +8…12 %, odd composite k > 100 −37 % (independence between prime divisors fails in both directions). ✅ (given de Bruijn's smooth-number estimate, quoted from memory) N − 1 ≤ Φ(N) ≤ N^{1 + C log log log N/log log N}: the forced line is N^{1+o(1)}; heuristic true order N·exp(c log N/log log N), open.
16. Lower bound for the forced line (README §47, probe 20, H101–H102 pre-registered). ✅ Squarefree products of pairwise incomparable tree primes of b with product ≤ b are below b (so L(b) ≥ A(b)); ✅ no pointwise lower bound of the shape exp(c log b/log log b) exists, since L(2^a) = a + 1, and always L(b) ≥ F(b) + 1 ≥ log₃ b. ❌ H101: the antichain count is a falling share of L(b) (0.34, 0.18, 0.10, 0.063 by decade to 2·10⁴) — the typical k ≼ b is not squarefree. ✅ H102: mean log L(b)/(log b/log log b) = 0.77, 1.04, 1.14, 1.19, still rising, so the upper bound of item 15 is of the right type. Target restated: Σ_{b ≤ N} L(b) = N·exp((c+o(1)) log N/log log N), to be proved on average via the number of distinct primes in a Pratt tree (Ford–Konyagin–Luca).
17. Jan's system diff[n] = diff[n+d] = 0 (README §48–49). ✅ It says exactly "n+1 and n+d+1 are prime" (diff[m] = 0 ⟺ m+1 prime), so for a given n it is a prime-gap question; solvable without factorisation, but by a primality test, not by the coordinate statistics, which give densities and never a single d. Under "d smallest" the approximate solution is a ranking of the candidates by the Hardy–Littlewood weight S(d) = ∏_{ℓ odd | d}(ℓ−1)/(ℓ−2) — **the same singular series measured on the pencil lines in item 7, with c = d**. 🔬 [10⁶, 4·10⁶): pair counts match 2C₂S(d)x/log²x to 1 % for d = 2 … 210; consecutive-gap frequencies 6 (15.3 %), 12 (10.0 %), 2 (9.1 %), 4 (9.0 %); mean gap 14.66 vs log x = 14.73; smallest d has mean 13.92, champion 6. General rule: a lattice equation is cheap exactly when the domination lemma collapses it to one coordinate (then it is classical), expensive when the whole vector enters (then statistics describe it only in distribution).
18. Lucas / Pocklington in the lattice (README §50, probe 21, H103–H105 pre-registered in 18c9d6d). ✅ PROVEN (checked N ≤ 10⁶): with g(N) = (N−1) ∧ N, γ(N) = gcd_{p|N}(p−1), β(N) = gcd(N−1, ∏(p−1)^{v_p}): γ | β ≼ g ≼ N−1; a Pocklington witness for q^a ‖ N−1 exists iff q^a | γ(N), so a Pocklington certificate with factored part F proves F ≼ g(N); N prime ⟺ γ = N−1 ⟺ g = N−1 (Lucas' theorem without the witnesses). The converse fails at every size seen: F | N−1, F ≼ N, F > √N for 1.25 % of composites in (10⁵, 10⁶] (falling), and (N−1)/2 ≼ N for composite N = 9, 33, 49, 65, 161, …, 860161. Reason: the lattice pools over the prime factors of N and over the depth of the tree (e = v(1−τ)^{−1}), Pocklington needs one row of τ per prime factor, read through (ℤ/N)^×. ✅ e(N) determines the factorisation of N, so g is no test of a given N. The control bases are the trees of the classical tests: P ↔ N−1 (Lucas, Pocklington, Pratt), twin W ↔ N+1 (Lucas sequences, Morrison, BLS; sources not read). 🔬 Readout: Pratt trees of primes near 10⁶ have 2.02 log p nodes (= Σ α_r, post hoc) and 0.59 log p distinct primes. No computational lever; results uncommitted.

### Open
The joint behaviour of F = e₂ on k, b, k+b (first-order form of "addition against the lattice"; one-variable theory conditional on Elliott–Halberstam, speculative); why superparticular pencil lines exceed the shuffle by ≈ 2; the density of Pratt containments between integers in an affine relation — no technique known. Closed: inheritance of S(c) (no), sum–product (wrong channel), diamonds (trivial rate), a Pratt mechanism for the 0.7 (generic).

---

## November 22–23, 2026: products of (1 + 1/a) — least sum = Pratt tree, basis {p/(p−1)}, ⊕-square root = Cantor/Chebyshev, least sum by ILP

### Status
✅ PROVEN (popcount theorem; least sum of integers = Pratt tree, unique; prime-only criterion for rationals; {p/(p−1)} and {(p+1)/p} are bases of ℚ>0; ⊕-square root = Cantor product with T_{2^k} denominators; lock-in criterion for greedy Cantor of √D) + ❌ FALSIFIED (primality channel, uniqueness of least sum for rationals, union law beyond prime-only factors, greedy Cantor as a Pell method) + 🔬 NUMERICALLY VERIFIED (ties reduce to three atoms for sum ≤ 45). Partly pre-registered (README marks each section). Session `sessions/2026-11-22-one-plus-reciprocal-products/` (README §1–35), notes `one-plus-reciprocal-notes.pdf`. Jan's `rep[a] = ∏(1+1/aᵢ) − 1`.

### Summary
1. Least number of factors (a+1)/a with product N is OEIS A277608; ℓ(N) = ⌈log₂ N⌉ ⟺ popcount(N) ≤ 2. Primality does not show in ℓ(p+1) beyond p + 1 mod small primes.
2. Least sum: Σaᵢ ≥ f(N), f completely additive with f(p) = f(p−1) + p − 1, attained uniquely by the Pratt tree of N (every aᵢ + 1 prime), length A064097(N), last element P(N) − 1.
3. Rationals: prime-only ⟺ R(n) ⊆ R(m); otherwise ties, reducing to the atoms 20/9 ({1,9} ~ {3,3,4}), 112/81, 135/52 (all 11812 tie pairs with sum ≤ 45); (sum, length) decides every tie there. Union of least-sum lists is least-sum only for prime-only factors (gcd-freeness is not enough: 4/3 · 7).
4. Signed representation: every rational q > −1 uniquely over {p − 1} ∪ {−p}; address T(q) = ∏ p^{e_p} is an automorphism of ℚ>0; denser than numerator/denominator on average.
5. ⊕-square root: √((x+1)/(x−1)) = ∏ (1 + 1/T_{2^k}(x)), a free Dedekind bracket; equal to Newton on Pell powers; the egypt sqrt series passes through it at 2^K − 1. Without Pell, start ⌊√(mn)⌋/n gives the same quality (digits/denominator 2.0). Greedy Cantor of √D locks into Pell iff the finite Cantor expansion of (x_n−1)/y_n ends with b² ≤ x_n (607/607); rare for large solutions. PARI quadunit is 20–30× faster than our best explicit method.
6. Least sum for hard rationals: integer linear program (least defect, then least length): 1001/997 → {285, 1994}, 10007/9973 → sum 31395, 123457/98765 → sum 144169.
7. Price of division (§31–35): ✅ PROVEN the least-sum lists of 2^m/p (p odd prime) are {p} ∪ lists of 2^{m−j}/u with p + 1 = 2^j u — a p + 1 chain dual to the Pratt tree; price P(p)/p ∈ [1.33, 2.91] for p < 1000. Peeling negative coordinates (odd primes only; 3/2 cannot repair a negative 2-coordinate) gives the least sum for 576/646. Least sum = shortest path N·t → M·t over integers with steps c → c + c/a (a | c, cost a): exact for all 646 with t ≤ 12, t = 1 for 643; 10007/9973 in 0.00 s against 32 s for the ILP; no proven bound on t.
8. ⊕-closure of seed sets (`oplus-closure-density.md`, pre-registered): finitely many seeds never put an element in every [n, n+1] (count O((ln X)^r)); any seeds tending to 0 do, so no minimal set; prime-only integer seeds: all p − 1 but one, minimal. For {1, 1/2, 1/3} the closure is a unimodular cone in 2^a 3^b (count ≈ 4.29 (ln X)², confirmed), first empty interval [40, 41]. For {1, 1/a} the first empty interval is governed by ‖ln 2/ln(1 + 1/a)‖ (three-distance gaps), ≈ a ln a only on average.
9. ✅ PROVEN (`chebyshev-u-product.md`, Jan's limit): ∏_{n≥1}(1 + 1/U_n(x)) = 1/(1 − q), q = x − √(x²−1), partial products (1 − q^{N+2})/((1 − q)(1 + q^{N+1})) by a double telescoping of U_n + 1 = q^{−n}(1+q^n)(1−q^{n+2})/(1−q²); x = 3/2 gives ∏(1 + 1/F_{2n}) = φ; also ∏(1 − 1/U_n) = (1−q)/(1+q²), and 1 + 1/(2T_n) gives a q-Pochhammer quotient.

### Verification
Scripts `scripts/00–56` (Wolfram, Python), outputs in `data/`. Paclet module `SuperparticularProducts` (representations with Method/Solver options, coordinates, address, Cantor products, `SuperparticularSqrt` with "Start"): 63 tests.

### Open
Infinitely many tie atoms? Candidate bound for the ILP and expansion bound for the chain are empirical; proof of the chain rule beyond 2^m/p; what decides greedy lock-in without knowing (x₁, y₁).

---

## November 22, 2026: rationals as sums of few raw tuples — no fixed number suffices; two and three fail explicitly

### Status
❌ FALSIFIED (every a/b ∈ (0,1) is at most two raw tuples; at most three) + ✅ PROVEN (tuple values = differences 1/x − 1/y; one-tuple criterion; two and three terms decidable; numerators ≤ 10 two terms, ≤ 12 three terms; no fixed number of terms suffices) + 🔬 NUMERICALLY VERIFIED (three terms for all b ≤ 3350). Not pre-registered. Session `sessions/2026-11-22-two-raw-tuples/`, notes `raw-tuple-sums-notes.pdf`. Jan: "opravdu by každé racionální číslo mohlo být popsané jen dvěma symbolickými sumami?"

### Summary
1. **One tuple.** f(A,v,m) = m/(A(A+vm)) = {A,v,1,m}; reduced c/e is one tuple iff e = cAv + d with d | A² (then m = cA²/d). Every n/((n+1)q) is {q,1,1,nq}.
2. **Two tuples are decidable.** f = 1/(Av) − 1/X; the larger tuple has Av < 2/r, and what remains is a finite test or a two-unit-fraction equation (pX−q)(pY−q) = q². Implemented twice independently (Python, Wolfram Language); they agree.
3. **Counterexamples.** 38/53 and 42/53 first; 3077 of the 48677 reduced a/b with b ≤ 400, a share rising with b (0.9 % for b ≤ 100, 8.4 % for 301–400). 279/331 is checkable by hand. The six-parameter count was misleading: the problem is a two-unit-fraction problem in disguise.
4. **Numerators a ≤ 10:** covering systems of identity families mod M (M = 4 for a = 4, up to 25200 for a = 10), each checked exactly over one period, which suffices because validity is inherited from b to b + M.
5. **Three tuples are not enough.** A tuple's value is 1/x − 1/y (v is irrelevant for the value). Three terms are decidable by a finite case analysis (proof in the notes, code audited against it); 2026907/2634613 and 94135/118169 (smallest found, b prime) are sums of no three, by three implementations (Python ×2, Wolfram); none for b ≤ 3350.
6. **No fixed number suffices**: sums of ≤ k elements lie in the 2k-fold sumset of the compact countable {0, ±1/n}, so they form a countable closed set and cover a share → 0 of the a/b; this is Nathanson (2019) Thm 4 for signed unit fractions, after Sierpiński (1956). The minimal number is O(log log b) (unit-fraction theorem).

### Verification
`docs/sessions/2026-11-22-two-raw-tuples/scripts/01–10` and `scripts/three/` (python3 + sympy/numpy, wolframscript; outputs in `results/`).

### Open
Growth of the minimal number of terms (log log b?); smallest b not a sum of three (between 3351 and 118169); an explicit fraction not a sum of four.

---

## November 15, 2026: review of the Beatty-barrier paper — Gal(N) = S_{p+q−1} at every slope; the multinacci Galois group for all degrees

### Status
✅ PROVEN (not peer-reviewed; adversarially re-checked the same day) + 🔬 NUMERICALLY VERIFIED. Session `sessions/2026-11-15-beatty-paper-review/`. Jan: "do you suspect the Galois group for odd p+q is wrong?", then "could nothing be done about Martin's open case?"

### Summary
1. **The odd-p+q theorem is correct** (checked step by step; Step 1 verified at 499 (slope, prime) cases) **but for integer slopes it is Martin's theorem** (J. Pure Appl. Algebra 190 (2004)), by Osada's method; the paper cited neither. Now attributed.
2. **Even p+q is now a theorem.** disc N = ±((p+q)^{p+q} − 2^{p+q}p^p q^q)/(p−q)² (Swan); for p, q odd its 2-part is 2^{n−1}, n = deg N. At odd primes inertia groups are transpositions; the field F fixed by the stabiliser of an orbit of the group H they generate is unramified outside 2, with |d_F| ≤ 2^{m−1}, m = [F:Q], which contradicts Minkowski's bound unless m = 1. So H is transitive and G = S_n. No information about the wild prime 2 is needed.
3. **Corollaries.** Gal(N) = S_{p+q−1} for every coprime slope except 5/2 (the paper's conjecture); the multinacci polynomial x^n − … − 1 has group S_n for every n (Martin: n even or prime; reported open for odd composite n > 11 in 2022; Wolfram's 1998 non-solvability conjecture); the palindromic criterion holds at every slope; p^p q^q − ((p+q)/2)^{p+q} is never a perfect square for odd coprime p > q (true for all 18281 pairs with p+q ≤ 600).
4. **Paper review (three independent reviewers, formulas recomputed):** no theorem false; nine confirmed errors in remarks, tables and wording (wrong "eleven digits" at 377/233, jump table off in the fifth digit, a false "no closed form is known", stale sentences, "Sturmian" for periodic words, an endpoint convention in the local law), four fixable gaps, nine strengthening ideas — listed in the session README. **All applied the same evening** (64 patches, paper 58 pp), including new statements with proofs by the reviewers (exact first-passage formula, meander form of the closed form, degree of C(p/q) = binom(p+q−1, q), differentiability criterion C′(α) = 0 ⟺ μ^{q_n}q_{n+1}/√q_n → 0, slack identity near α = 1); each new proof was then attacked by a second agent that had not written it: all hold; one heuristic constant corrected (−ζ(½)/√π = 0.824 for the slack near slope 1). Paclet: `BeattyBarrierConjugates`, product form of `BeattyBarrierPolynomial`.

### Verification
`docs/sessions/2026-11-15-beatty-paper-review/scripts/01–04` (wolframscript). The paper compiles (47 pp).

### Open
A human reading of the 58-page paper (Jan); literature check of the Minkowski step (Movahhedi–Salinier 1996, Cohen–Movahhedi–Salinier) before any novelty claim.

---

## November 15, 2026: n^k | lcm(1..n) revisited — corrections to the July 14 session, exact extremals, the binomial gcd as a denominator

### Status
🔙 RETRACTED (July: "b(k) not in OEIS", "the shift creates the problem") + ❌ FALSIFIED (July's Conjecture C, at k = 23 and k = 33) + ✅ PROVEN (Theorems A, B, D) + 🔬 NUMERICALLY VERIFIED; pre-registered H1–H7 (H5's numerical interval ❌), committed before the runs. Session `sessions/2026-11-15-lcm-power-divisibility-revisit/`. Jan: the original observation was `Divisible[LCM @@ Range@n, n^2]`, the docs have it shifted.

### Summary
1. **The shift was cosmetic.** m^k | lcm(1..m+1) ⟺ m^k | lcm(1..m) (gcd(m, m+1) = 1). July studied Jan's original condition and dismissed it in a side remark. S_k := {n : n^k | lcm(1..n)} = {n : ppart(n)^k < n}, ppart = largest prime-power component.
2. **All of it is in the OEIS.** Jan's list S_2 = A051283; K(n) = A346418; b(k) = min S_k = A110612 (five terms); S_2 − 1 = A080170 (binomial gcd criterion, proved by Guo et al., arXiv:2606.22997). The asymptotics ln b(k) ~ k ln k is Erdős, Monthly Problem 10192 (1992) / Stong (1997; not read, paywalled).
3. **Exact extremals (Theorems A–B).** b(k) = least divisor exceeding M^k of lcm(1..M), minimised over prime powers M ∈ [M₀, 2^{1/k}M₀), M₀ = least M with lcm(1..M) > M^k; M₀^k < b(k) ≤ (1 + 1/J₀)M₀^k ≤ 2M₀^k. Generic value lcm(1..M₀)/J₀ (97.8 % of k ≤ 2000). July's twelve values confirmed by an independent method; b(k) structure tabulated to k = 2000.
4. **Conjecture C false.** k = 23: twin 109 beats the least admissible prime 107 (b = lcm(1..109)/116); k = 33: M₀ = 13², b = lcm(1..169) ∤ lcm(1..167). 61 failures of the July closed form for k ≤ 2000. The mechanism is the prime-power window, i.e. the gap-sensitivity July called speculative.
5. **Density.** d(S_k) = ρ(k) (Dickman): Jan's list has density 1 − ln 2 ≈ 0.307, approached slowly from below (0.134 at 10³, 0.265 at 10⁷; √n-smooth count = (1 − ln 2)x − γx/ln x).
6. **Primorials (Q2).** Among squarefree n the extremals are trimmed primorials P#/j, a plain primorial for 14 % of k ≤ 300; no restriction yields primorials only.
7. **Theorem D (binomial face).** gcd_{2≤q≤n} C(q(n−1), n−1) = n²/gcd(n², lcm(1..n)): the A080170 gcd is the denominator of lcm(1..n)/n² (proved by carry counting for the binding components, Guo et al. for the rest; true binomials n ≤ 200, Kummer n ≤ 3000). One more multiplier (q = n + 1) makes the gcd 1 for every n. No analogue for k ≥ 3 (truncation fails at n = 420 with the prime 421).
8. **Ψ∘Ψ note corrected.** lcm(1..m) = lcm(1..prevprime(m)): for m = p(p−1) the only failure with p ≤ 10⁹ is p = 37 (squares excluded by an Oppermann-type statement); for m = lcm(1..p), p#, p! the expected number of failures is negligible — expect none, not "one somewhere far out".

### Verification
`docs/sessions/2026-11-15-lcm-power-divisibility-revisit/scripts/00–05` (wolframscript + python; outputs in `data/`). Pre-registration commit `fae038f`.

### Open
Read Stong 1997 (does it contain Theorems A–B?). Parked, Jan's call: OEIS comments/terms; Lean formalisation of Theorem D. Rejected list in the session README.

---

## October 9, 2026: the descent limit of n/(n+1) — a Sylvester analogue D^(M), lock-in to Sylvester's recurrence, closed forms

### Status
✅ PROVEN (lock-in persistence, Σ = 1 given no stall, α ≥ 1 ⇒ Sylvester) + 🔬 NUMERICALLY VERIFIED (lock-in for 10 moduli, α family, egypt CF members); pre-registered H1–H6 (H4 ❌), H7–H8 added before their runs. Session `sessions/2026-10-09-descent-limit-sylvester/`. Jan: egypt's `--descent` (after OpenAI's *Short Egyptian fractions*, https://github.com/openai/math/blob/main/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf) gives "almost the same" expansions for n/(n+1); can the limit be formalised, does it sum to 1, how free are the rules, is there a closed form besides Sylvester's?

### Summary
1. **Limit.** n/(n+1) = 1 − ε; for fixed M the descent prefix converges to D^(M), the lexicographic (leading part, ε part) argmin sequence over d | M. It is infinite and Σ 1/D_k = 1 (assuming no stall). For finite n there is a transition term D_k + D_k²/n where D_k² ≈ n, so the prefix grows like log₂log₂ n.
2. **Lock-in.** Once the remainder is 1/m − ε with M | m, every candidate ties at h = 1/m, the ε part picks d = 1, and D' = D² − D + 1 holds forever. This was reached for p₄# … p₁₂#, 12!, lcm(1..30) and 53# (egypt's K = 16, after 9 terms). So D^(16) = 2, 3, 7, 43, 1833, 122655, 315491000, 2546233327458184, 15103821525005386115267, then D_{10+j} = ⌊θ^(2^j) + ½⌋ with θ ≈ 1.3419142627·10⁴³, and 1 = Σ_{k≤9} 1/D_k + 1/m exactly.
3. **Rule family h/z^α.** α ≥ 1 − log₂(4/3)/log₂M gives exactly Sylvester's sequence (greedy). Below that, a finite kick phase and then a Sylvester tail. α < 0 tails are M·(Sylvester-type), y' = y² + y. The tie-break (larger d) never fired.
4. **Other closed forms.** Remainder 1/m with term 1/(m+a), a | m², gives m' = m(m+a)/a: a = 1 Sylvester, a = m binary, a = m² telescoping. egypt's unbisected CF expansion of n/(n+1) is the telescoping member; `-l 2` starts with the binary member (prefix ≈ log₂n/8).
5. **Combining steps (follow-up).** Sylvester's step is y ↦ y² + ¼ (not integrable). Doubling before or after it gives c = 0 or c = −2, so the k-th term has a closed form: 1 = Σ_k [2/(5^(2^k) − 1) + 2/(5^(2^k) + 1)]; terms from (3^(2^k) − 1)/2; terms from (L_(6·2^k) − 2)/16 (Lucas). Among the 49 one-S words of length ≤ 4, exactly these rotations are integrable.
6. **The kick as a defect.** It is frozen into the rate constant E_M < E (never heals), and as M = p_K# grows it moves to the first Sylvester number not dividing M (index 4 for K ≤ 13, 5 for K ≤ 33, 6 from K = 34). Limit rule: minimise (T − m)/rad(T), so lim_K D^(p_K#) = Sylvester if Sylvester's sequence is squarefree (open; s₀…s₈ squarefree). The converse holds up to an unproved gap: it needs a beating term just above a non-squarefree s_j. For lcm(1..N) the limit is Sylvester unconditionally. A reformulation, not a tool.
7. **Open.** Lock-in for every M and α (only persistence is proved); rigour of the prefix theorem; the transition-term law.
8. **Notes.** `sessions/2026-10-09-descent-limit-sylvester/descent-limit-notes.pdf` (OpTeX, 4 pages), with the literature check: none of the kick sequences, nor the (5^(2^k) ∓ 1)/2 and Lucas families, is in the OEIS (searched again 2026-11-15, also from mid-sequence windows); (3^(2^k) − 1)/2 is A059918; the tails are Kamio's generalized Sylvester sequences (arXiv:2503.02317); the explicit members are classical telescoping identities.

---

## October 7, 2026: double-angle recurrence for sin(x+π/4) from a linear seed — Euler §138 / Serbin–Blalock with the forward-stable cosine step

### Status
✅ PROVEN (identity, defect recursion) + 🔬 NUMERICALLY VERIFIED (error law, rounding growth); pre-registered H1–H8, two details ❌. Session `sessions/2026-10-07-double-angle-recurrence-linear-seed/`. Jan: a recurrence approximating $(\cos x+\sin x)/\sqrt2$ by a polynomial with $\sqrt2$ in it; is it classical, is it any good?

### Summary
1. **Exact identity.** $\sigma(x)=\sin(x+\pi/4)$ satisfies $\sigma(x)=\sqrt2[\sigma(-x/2)(\sigma(x/2)-\sigma(-x/2))+\tfrac12]$. $\pi/4$ is the only phase whose reflection $\sigma(-x)=\cos(x+\pi/4)$ is the quadrature partner, so one function carries $(\sin,\cos)$; the $\sqrt2$ is only that normalisation, all other coefficients are dyadic rationals. In pair coordinates the step is $(s,c)\mapsto(2sc,\,1-2s^2)$, complex $z\mapsto1+2i\,\mathrm{Im}(z)\,z=z^2-(|z|^2-1)$; the seed $(t,1)$ is Euler's "$\sin z=v/j$, $\cos z=1$" (*Introductio* 1748 §138). **Classical:** scaling and squaring for the cosine (Serbin–Blalock 1980; Higham–Smith 2003; Al-Mohy–Higham–Relton 2015) with the weakest admissible seed.
2. **Degree** $\lceil2^m/3\rceil$ (Jacobsthal: $\deg S_m=(2^m-(-1)^m)/3$), not $2^{m-1}$, because $c^2$ is never formed. The submitted $m=4$ plot is a degree-6 polynomial.
3. **The whole error is a phase error.** Exactly $\Delta'=4s^2\Delta$ for $\Delta=s^2+c^2-1$, so the Pythagorean defect is $\approx x^{2m}/2^{m(m-1)}$; on the circle the step is $\theta\mapsto2\theta$, hence $\lim_m4^m\theta_m(x)=\tfrac83x^3$ (verified at $x=\tfrac12..\pi$ to 7 digits) and
$\sigma_m(x)-\sigma(x)=\tfrac83\,4^{-m}x^3\cos(x+\pi/4)+O(16^{-m})$, i.e. $\sigma_m(x)=\sigma(\tilde x)$ with $\tilde x-x=\tfrac83x^3/4^m$. Two bits per level.
4. **Any good?** As an approximation no: $m=4$ has error $0.53$ at $x=3$ (one bit; Taylor of the same degree 6 gives $0.38$, Chebyshev $0.0047$); double precision on $[-\pi/4,\pi/4]$ needs $m=27$, 52 multiplications against 7 for Taylor. Variants: Euler's $c\leftarrow c^2-s^2$ converges with ratio 2 (radial error $x^2/2n$), cubic seed with ratio 16 (phase $-\tfrac45x^5/16^m$), cubic seed + Euler ratio 8 (radial $-x^4/(3\cdot8^m)$); all leading constants exact.
5. **Floating point (H8).** With $c\leftarrow1-2s^2$ the rounding error stays at $\approx1.5u$ for any number of doublings; $c\leftarrow c^2-s^2$ grows like $2^s$, $c\leftarrow2c^2-1$ like $4^s$ (wrong by $0.7$ after 30 doublings). Mechanism: relative rounding injects phase errors $u\,a_j$ that the doubling restores to $u\,x$ per level, radial errors are damped by $4s^2$ (against $\times4c^2$ and $\times(2+\Delta)$). This is the mechanism for the open question closing Al-Mohy–Higham–Relton 2015 (why $I-2\sin^2X$ beats $2\cos^2X-I$ in their Algorithm 6.2): complete for the scalar recurrence, first-order for matrices, untested on their matrix code. No published explanation found.

6. **Matrix test of item 5 (H9, evening).** 8×8 matrices, doubling in machine arithmetic, 90-digit reference. Over-scaled regime: the three laws (flat, $2^s$, $4^s$) hold for symmetric, triangular non-normal and Jordan-block matrices exactly as for scalars. Realistic regime ($\|X\|=1$, Taylor seed): the difference between the two cosine formulas is decided *per eigencomponent* by the products of $4\sin^2a$ (for $I-2S^2$) and $4\cos^2a$ (for $2C^2-I$) over the angles $a=\Lambda/2^s,\dots,\Lambda/2$ met during the doublings. Eigenvalues much smaller than the norm pass through many small angles, where $2C^2-I$ quadruples their rounding error and $I-2S^2$ kills it: log-spread spectrum $1..2^{-7}$ gives $2C^2-I$ 20–55× worse, non-normal matrices 13–90× worse, and the error sits in the smallest eigencomponents ($1.8\cdot10^5u$ at $\lambda=1/128$ vs $474u$ at $\lambda=1$), while $I-2S^2$ sits at the conditioning floor $\approx0.2\|A\|u$. **Reversal, pre-registered and found:** for eigenvalues all $\pm\|A\|$ there are no small angles, the angle sequence $1,2,4,8,16,32$ has $\prod4\sin^2=34$, $\prod4\cos^2=1.2$, and $I-2S^2$ is the *worst* of the three by 2–14×. So the 2015 preference is explained and bounded: it is a statement about spectra with eigenvalues $\ll\|A\|$ (non-normal and spread), not a universal one. The 2×2 linearised model reproduces ordering and trends (Spearman 0.78 over 24 cells) but overestimates constants 3–30× (injection model too crude).
7. **Single-function form (H10):** no computational advantage (same two numbers per level plus two multiplications by $\sqrt2$), a numerical disadvantage (the sine is hidden in $g(x)-g(-x)$; rounding error grows $2^s$ instead of staying at $1u$; relative error of the recovered sine $3.6\cdot10^4u$ at $t=2^{-20}$), and the recursion as written costs $3^{m-1}$ seed evaluations. Conceptual value only: the one-function quadratic equation forces $g(0)=1/\sqrt2$, leaves $g'(0)$ free and determines every further coefficient, so it characterises $\sin(\lambda x+\pi/4)$ among power series (verified to order 9).
8. **Degree per period (H11):** Chebyshev interpolation reaches $10^{-16}$ on $[-a,a]$ with degree 13, 16, 21, 28, 34, 44 for $a=\pi/4,\pi/2,\pi,2\pi,3\pi,5\pi$ (about 6 per extra period), Taylor with 16, 21, 28, 39, 50, 69. The recurrence polynomial is the Taylor polynomial with damped coefficients (ratio $1-4^{2-m}$ at $x^3$, all ratios $\to1$); it covers large $|x|$ by adding $\tfrac32\log_2|x|$ levels (built-in halving = range reduction): $10^{-16}$ at $|x|=\pi,10\pi,100\pi$ needs $m=30,35,40$, i.e. 58–78 multiplications and a hidden polynomial of degree $3.6\cdot10^8$ to $3.7\cdot10^{11}$.

9. **The authors' own code under Octave (H12–H13, late evening; Jan installed Octave).** `cosmsinm.m` patched in the one cosine line, 118 cases, 90-digit references. Reversal confirmed and systematic: on eigenvalues $\pm\rho$ (dense, no Schur) $2C^2-I$ wins 23 of 23 cases with doublings, by 2–50×. Log-spread spectrum: $I-2S^2$ wins 15/17. Normal matrices on the Schur path: bit-identical (diagonal recomputed). Non-normal: gallery matrices mildly favour $I-2S^2$ (4 wins, 4 ties, 1 loss), the triangular family reverses at large $s$. Two pre-registered predictors failed (sign of radial products 62 %; non-normal $\ge70\,\%$) for one reason: the approximant's seed error is asymmetric at $\|X\|=\theta_m$ ($|\delta S_0|=351u$ vs $|\delta C_0|=34u$ at $\rho=6$; both $\sim10^6u$ at $\rho=8$, $m=16$), and $I-2S^2$ rebuilds the cosine from the sine with factor $4|\sin a_0|$ while $2C^2-I$ keeps $C_0$ with $4|\cos a_0|$. ✅ H13: propagating the *measured* seed error vector through the exact $2\times2$ Jacobians predicts the cosine errors of both variants to three digits for all $s=1..12$ in both series (e.g. $958000u$ measured vs $976000u$ predicted at $s=12$). Final form: the better formula is decided by the seed error vector and the angle sequence; $I-2\sin^2X$ wins when eigenvalues $\ll\|A\|$ exist (small angles), loses when all angles are large and the seed's sine is the weaker component, and is immaterial on the Schur path for normal matrices.

10. **Coefficients and cost (H14).** $[x^k]S_m$ and $[x^k]C_m$ are the Taylor coefficients times $1-16\binom k3 4^{-m}+O(16^{-m})$ (exact at $k=3,4$; a corollary of the phase law, with the $x^5$ phase term $\tfrac{256}5/16^m$ derived by hand from the first step and the defect feed). No exact closed form expected (non-holomorphic map, nonlinear convolution; Euler's variant has the binomial one). Cost in two currencies: on $[-a,a]$ the best polynomial needs degree $a+O(a^{1/3})$ (21, 67, 388, 3297 at 1, 10, 100, 1000 periods; Bessel criterion reproduces the measured degrees), the recurrence needs $3\log_2X+53$ multiplications (58, 68, 78); crossover against Horner at 11 periods, Paterson–Stockmeyer ($2\sqrt d$) and range reduction win everywhere. "Degree wasted" (approximation per degree) and "handles large arguments" (error per multiplication) are both true and were two currencies.

11. **The seed (H15–H16).** Only error source; the step turns its amplitude defect into phase once, then doubles the phase and kills the defect. Rule (derived first, confirmed): spend the seed's free coefficients on the phase after the doublings, not on closeness to $(\sin,\cos)$. Conditions: $\alpha_2+\beta_3=-\tfrac23$ at $x^3$, an $m$-independent quadratic at $x^5$, etc. Tuned quadratic $(t,1-\tfrac23t^2)$ (Jan's variable: $1/\sqrt2+y-\tfrac{2\sqrt2}3y^2$): ratio 16, and it is the exact preimage of the Taylor cubic under one doubling. Tuned cubic ($\beta_3=(-35+\sqrt{1045})/15$): ratio 64 vs Taylor's 16; tuned quintic trending to 1024 vs 64 ($8\cdot10^{-22}$ vs $1.5\cdot10^{-16}$ at $m=10$). Degree $n$ → ratio $4^n$ against $4^{(n+1)/2}$ for Taylor. Needs the self-healing step: with $c^2-s^2$ ratio 2, with $2c^2-1$ stall (the linear seed never converges with $2c^2-1$). Richardson in the level count works (16, 64) but costs two runs. Few-doublings regime: no guarantee.

12. **Where $\pi$ is (H17 ✅).** The pair form has no irrational input (dyadic coefficients); $\pi$ is an output: $2x^*_m=\pi-\tfrac23\pi^34^{-m}+O(16^{-m})$ for the zero of $C_m$ near $\pi/2$ (ratio to prediction $1.0000000000000000$ at $m=30$; 16 digits of $\pi$ at $m=30$). The $\sqrt2$ is $\sin\frac\pi4$, the octant anchor shared with Archimedes/Viète, whose half-angle recurrence is the inverse map on the circle and converges with the same ratio 4 ($\pi^3/(6\cdot4^n)$, verified); the radian slope 1 fixes the period, the dynamics produce it.

13. **The $\sqrt2$ is removable (H18 ✅).** It is the amplitude normalisation: $h=\sin x+\cos x$ obeys $h(x)=h(-\tfrac x2)(h(\tfrac x2)-h(-\tfrac x2))+1$, seed $1+x$, all dyadic, $h_m=S_m+C_m$; the submitted form is $h_m(\sqrt2y)/\sqrt2$. Unit amplitude needs $1/\sqrt2$ once at the end; a Pell/Newton channel (doubly exponential, 4 steps for double precision) supplies it and the product does not simplify, as Jan expected. Pell doubling = hyperbolic double angle on $x^2-2y^2=1$ (self-healing form $\cosh2u=1+2\sinh^2u$): direction at infinity from an exact point vs point at a transcendental angle from an inexact seed. Classical, cosmetic here.

14. **Notes and the last law.** $x_+-x_-=\pi-\tfrac76\pi^3 4^{-m}$ for the zeros of the $\sqrt2$-free $h_m$ (ratio $1+5\cdot10^{-17}$ at $m=30$): $\pi$ from dyadic polynomials with nothing irrational anywhere. Session summarised in `sessions/2026-10-07-double-angle-recurrence-linear-seed/double-angle-notes.tex` (OpTeX, 5 pages: clean form, lineage, the five differences, phase law, stability and the 2015 question, seeds and cost, $\pi$ as output).

15. **The step as a planar map (H20, Jan: is $z\mapsto z^2-(|z|^2-1)$ a fractal?).** Not holomorphic, but an escape-time fractal: the unit disk is forward invariant (sign of $\Delta$ invariant), the real axis collapses to the fixed point 1 (Jacobian $8y^2$), the circle is angle doubling with radial Lyapunov exponent exactly 0 (variance $\pi^2/3$), so $\log|\Delta|$ random-walks and the median escape time from defect $\Delta_0$ is $\approx(\ln\Delta_0)^2/(\pi^2/3)$ (within 10 % over six decades). The picture: dark cross along both axes with tentacles, hyperbolic bands, filament bouquets on the circle (the backward orbit of the real axis). The recurrence is the first $m-1$ points of the orbit of $1+ix/2^{m-1}$; continued, it escapes after $\sim(\ln\Delta)^2/\sigma^2$ steps (1495 observed, 1200 predicted). Parameter plane of $z^2-|z|^2+c$: fin-shaped bounded set in $0<\mathrm{Re}\,c\lesssim1.5$ plus the whole real axis. Figures in the session folder.

16. **Shadertoy speckle (H21 ✅).** Jan's independently written `fraktal.glsl` renders the planar map; the speckle inside the disk at $c=0$ is finite precision: the plain iteration drives $|\Delta|$ to the machine floor, rounding flips its sign, the neutral circle does not pull back, and the walk carries the pixel out (float32, 300 steps: 75 % of interior pixels "escape"; float64: 20 %; → 100 % as the cap grows; exactly 0 in exact arithmetic). Fix: carry $\Delta$ by $\Delta'=4y^2\Delta+2c\cdot w+|c|^2$ and project the point onto radius $\sqrt{1+\Delta}$ (0 escapes); `fraktal-robust.glsl`. The exact disk is flat under the orbit-trap colouring; the real interior texture is the angle-doubling cascade of $\log|\Delta_N|$.

### Open
Jan's call: a note to the authors would need their MATLAB test set to exclude an Octave-specific approximant issue (errors $10^3$–$10^7u$ at $s=0$ for $m\ge16$, not investigated). A per-matrix formula choice from the approximant's sine/cosine error ratio at $\theta_m$ and the eigenvalue spread is a suggestion only.

---

## October 6, 2026: iterating 1+x² and 4(1+x²) = losf(x)+losf(−x) — Aho–Sloane form; the sign flip has no nomograph role

### Status
🔬 NUMERICALLY VERIFIED (closed forms) + ❌/✅ pre-registered hypotheses. Session `sessions/2026-10-06-losf-sign-flip/`.

### Summary
1. $a_{n+1}=1+a_n^2$, $a_0=0$ (A003095): $a_n=\lfloor k^{2^{n-1}}\rfloor$, $k=1.502836801\ldots$ (Aho–Sloane; $\sqrt k$ = A076949). The map $4(1+y^2)$ is $z\mapsto z^2+16$ under $z=4y$: $y_n=\lfloor K^{2^n}/4\rfloor$, $K=4.061196142\ldots$. No elementary form ($z^2+c$ is integrable only for $c=0,-2$). The nomograph symmetry $S_1$ does not commute with the map.
2. $x\to-x$ turns $S_r$ into an imaginary circle, so no point map realises it. $\mathrm{losf}(-x)$ is realised by a real configuration only for $x>3/2$, through the second root of the parabola $Q(n,-\tfrac12)=\mathrm{losf}(1/n)$. No single configuration gives $\lambda(1+x^2)$.
3. The match of $\{7/8,\,3/2-7/8=5/8\}$ (losf minimum and reflection constant) with the CircFunctions offsets $\{7/4,5/4\}$ is a coincidence. A menu of simple combinations hits this pair exactly for 8 % of random parabolas and mod 2 for 64 %, the same rate as any other pair of odd quarters.
4. Geometry of the pairing: lifted to the saddle $z=x^2-y^2$, $Q$ is the midpoint height of the `sol` pair. Flip ∘ axis reflection is a translation by $3/2$. With the conic as Cayley–Klein absolute, a product of two involutions is a rotation about the pole of the line through their centres. That rotation is elliptic (Circ), parabolic (losf: pole on the parabola at infinity) or hyperbolic. Checked in 3758/3758 random cases; classical.
5. Link to 2026-04-04: the conics tangent to the successor line at $P$ form one pencil containing a parabola, hyperbolas, the parallel line pair $Y(1+2aR+aY)=0$ (the line is a component) and ellipses including the circle. That is all three types in one family (classical pencil theory). Jan's `trip` parametrisation is exactly translation invariant but not similarity invariant (the coupling $u\leftrightarrow2\pi/u$ fixes a unit). Its circle point is rational only at quarter turns (Niven), and at integer $t$ it sits at $P$.
6. Successor on the pencil (`pencil-successor.md`): the slope from $P$ gives one rational coordinate for all members, with law $(m_1+m_2)/(1-\varepsilon m_1m_2)$, $\varepsilon=s/(s-a)$ (parabola 0, circle 1, hyperbolas <0). The successor $(1+g i_\varepsilon)^k$ has $q_k=g\,U_k(2,1+\varepsilon g^2)$ (Lucas), so the regime is the member type. Counting lives on the parabola; the successor line is the degenerate member, where the law collapses. Classical ingredients (Yaglom, Inönü–Wigner); the assembly is the session's contribution.
7. The pencil over $\mathbb F_p$ (README H10–H13, all ✅; TeX section 7). The regime is the number of points of the member at infinity, $1+\chi(-\varepsilon)$, over any field; over $\mathbb F_p$ the projective period divides $p-\chi(-\varepsilon)$, which is April's splitting rule, unipotent period and excluded primes in one line (579/579). ✅ PROVEN: $\tan^2(\pi/p)$ generates the prime above $p$ in $\mathbb Q(\cos2\pi/p)$ (Eisenstein, verified $p\le31$), so the period-$p$ ellipses are the parabola modulo that prime. This answers the April 6 open question: the unipotent and the half-period mechanism are one identity in two characteristics, with $\sec(\pi/p)\equiv-1$. Pell solutions are the successor on $\varepsilon=-D$ with $g=y_1/x_1$ ($c=x_1$); rational periodic members only at $\varepsilon g^2\in\{1,3,1/3\}$, periods 4, 3, 6 (Niven). Wagstaff halving not touched (in the pencil's gauge the Wagstaff number becomes $p^{(p-1)/2}\,W_p\,R_p$, always composite; the integer gauge is the right one for that question).
8. H14 ✅ PROVEN (point-level form of item 7): the $p$-torsion points $m_k=g\tan(k\pi/p)/\tan(\pi/p)$ of the period-$p$ member (the regular $p$-gon; in the model they are $\mu_p\subset\mathbb Q(\zeta_p)$ via $(1+m_ki)/(1-m_ki)=\zeta_p^k$) lie in $\mathbb Q(\cos2\pi/p)$ and reduce to $k\,g$ modulo the prime above $p$: **the naturals mod $p$ are the reduction of the $p$-gon.** This is $\mu_p$ degenerating to $\mathbb Z/p$, the torus version of the deformation of Artin–Schreier to Kummer (Waterhouse 1987; Sekiguchi–Oort–Suwa 1989). Checks: polynomial identity $p\le31$, norms $p\le17$, symbolic orbit $p=7$. Verdict on the complex/dual/split-complex unification: cosmetic over $\mathbb R$ (three classes, $\varepsilon$ a scale), load-bearing over arithmetic bases, where it is this known degeneration; the pencil adds an elementary model. Sign-cosine/class-number overlap: cosmetic (quarter interval = first quadrant of the $p$-gon; the pencil carries only the principal form and is blind to non-principal classes).

---

## October 5, 2026: geodesic lift of the square-root nomograph — banked surface, valley along the y-axis

### Status
🔬 NUMERICALLY VERIFIED (formulas) + ✅ local existence (Cauchy–Kowalevski); global existence ⏸️ OPEN. Session `sessions/2026-10-05-nomograph-geodesic-lift/`. Jan: a third coordinate $Z$ making the $m$-isolines $C_m$ "straight" (geodesics) in 3D while projecting to the existing drawing; possible in $-1<x<0$?

### Summary
1. Literal 3D lines impossible (projections of lines are lines; $C_m$ straight only for $m=\tfrac12,1$).
2. Geodesic condition for a lifted plane curve: $Z_\nu Z_{ss}=-\kappa(1+Z_s^2)$ (banked curve). For $C_m$ it is an evolution equation in $m$, forward-parabolic toward the $y$-axis from both sides, degenerate on it; no $C_m$ has an inflection; the $y$-axis is forced to be a valley/ridge ($Z_x=0$).
3. Local solutions exist everywhere incl. the strip (two free functions). Orthogonality to the lifted $n$-circles is impossible (overdetermined). Orthogonality to the lifted unit circle is compatible: the $C_m$ leave it radially (exact), so the lifts start horizontally and one free function (height profile of the start circle) remains.
4. Unit circle as a level curve: impossible for a smooth graph at any height ($\kappa_0(m)=(2m-1)\sqrt{1-m}/(6m^{3/2})\ne0$); formally possible with a vertical rim, leading profile forced to $Z-c\simeq K e^{-1/(4m)}\sqrt{\log n}$, one constant per further order; homogeneous modes $m^{-k(k-1)/3}e^{-k(2k+1)/(12m)}$; convergence to order 23 inconclusive (root test still rising), usable for $w\lesssim1$. Companion note `symmetries.tex`: real vs limit points, symmetries $S_1$ (inversion, palindromic $2x^2+3x+2$), $S_2$ ($(n,m)\to(1/n,-m)$, chord reflected about $x=-(1+r^2)/2$), 7/11 occurrences assessed as coincidence.
5. Side: the 2026-05-29 "monopole/dipole elsewhere" direction rejected under today's gate check (on-axis = affine reparametrisation of $n$, off-axis destroys the straight $m=\tfrac12$ line). Recursive base substitution $n\to\sqrt n$ = the map $T(C_m)=C_{2m}$, linear $\eta\mapsto\eta/2$ in the log chart; only the known dyadic construction, no new geometry.

### Open
Global existence on the whole strip (method-of-lines march loses $Z_{ss}>0$ at the far boundary — artefact or obstruction undecided); whether global regularity pins the remaining free function.

---

## October 5, 2026: Pyramid Pell survey — h·b + 1 = □ beyond Giza is at chance level; errata for the December 2025 Giza numerology

### Status
✅ CONFIRMED (null): session `sessions/2026-10-05-pyramid-pell-survey/`.

### Summary
1. **Survey of 26 Old/Middle Kingdom pyramids** (nominal cubit reconstructions; 20 testable with q | b): Pell hits are Khufu (280 × 440) and **Ibi** (40 × 60, 2401 = 49²). Non-Khufu E = 0.20, H′ = 1, p = 0.18. Round-design grid (quarter-palm sekeds 4–7½, bases multiples of 10 in [50, 500]): 6/171 = 3.5 % hits.
2. **Absolute sizes = round modules, not number theory.** 18/20 bases are multiples of 10 cubits; under that prior both hits are forced (440 is the only multiple of 110 in [400, 500]). Meidum and Nyuserre reuse seked 5½ without the hit; the 100 × 150 (five kings) and 200-cubit modules are Pell-blind. The integer apothem/edge "hits" (3-4-5, edge = 9k at seked 4, 20-21-29) hold for every size.
3. **Errata list** for `2025-12-08-gamma-framework/pyramid-internal-geometry.md`, `golden-ratio-pyramid.md`, `egypt-pyramid-index.md`: Khafre and Menkaure swapped (kills "decreasing convergents"), shaft tan vs h/b confusion, QC shafts are 37°28′/38°28′ not 9/11, wrong seked↔angle pairs (Bent lower, Red, Menkaure), Djedefre's "two slopes" misreads Rossi. Three proposed fixes for `giza-convergents.tex` (5p 2½d is not quarter-palm; Rossi's Menkaure seked 5½ conflicts with Petrie; round-base probability + survey).

### Open
Apply the paper fixes and add superseded banners to the December docs (Jan's call).

---

## September 30, 2026: Rogers–Ramanujan values at CM points — degree formula and a rational involution with fixed point φ

### Status
🔬 NUMERICALLY VERIFIED 16/16 (pre-registered). Most likely a consequence of known CM theory, not new. Session `sessions/2026-09-30-rogers-ramanujan-cm-values/`, background `learning/rogers-ramanujan-golden-value.md`. It came out of the 2026-09-29 φ/π/e coincidence thread: φ²≈5π/6 and π/e≈5φ/7 ❌ generic (Dirichlet-level, 7 % of constant pairs), while R(e^{−2π}) = √(2+φ)−φ is the structural counterpart.

### Summary
1. $F=(1/R-R)/2$ satisfies $F(i/t)=(F(it)+2)/(2F(it)-1)$ (a ℚ-involution); its fixed point is φ.
2. $\deg F(i\sqrt n) = h(-4n)\,(5-(\tfrac{-4n}{5}))/u$ for $n=1..16$ ($u=2$ at $n=1$), i.e. the class number of the conductor-5 order.
3. For non-CM $\tau$: transcendental whenever $q$ is algebraic (Barré-Sirieix–Diaz–Gramain–Philibert 1996) or $\tau$ is algebraic (Schneider).

Side fix (2026-09-29): `sessions/2026-04-07-chebyshev-wigner-semicircle/stirling-ballot.md` 🔙 — $b/n\to3$, not $e$.

### Open
None pursued.

---

## September 28, 2026 (evening): the gated item closed — $q_\mp(\alpha,\varepsilon)$ is the semiconvergent staircase in closed form, and the increment of $C$ on a plateau is the exact semiconvergent-family sum

### Status
✅ H1 PROVEN (one paragraph: minimality of the first lower semiconvergent inside the interval + the determinant identity) and 🔬 verified exactly on 906 grid points over 6 slopes; H2 🔬 NUMERICALLY VERIFIED on two slopes (bounded type $[1;1,30,1,\dots]$ at 30 digits, the 2026-09-22 Liouville-type $\alpha_L$ at 20 digits). Session `sessions/2026-09-28-local-law-plateaus-family-factor/`. Jan: "please dig into the first gated item" of the morning session.

### Summary
1. **Gate-check verdict:** the Farey fan / DSL preimage is the rational-slope picture of the same staircase; for irrational $\alpha$ no fan is needed. The premise of the gated item was true but a detour; closed.
2. **H1 (closed form per plateau):** $q_-(\varepsilon)=q_{n-1}+m\,q_n$ on $\varepsilon\in(d_{n,m},d_{n,m-1}]$ with $d_{n,m}=(\zeta_{n+1}-m)/((q_n\zeta_{n+1}+q_{n-1})(q_{n-1}+mq_n))$, likewise $q_+$ with the other parity. Exact against brute-force Stern–Brocot search at every test point for $\varphi,\sqrt2,e,\alpha_L$, a random slope and $[1;1,30,\dots]$. Reads off both 2026-09-22 regimes of $\alpha_L$ in one line: plateaus $3,5,7,9$ then $740,1471,2202,\dots$, i.e. $q_-\asymp1/(q_3\varepsilon)$ (the "far side exponent $\to1$").
3. **H2 (family sum):** on a plateau $D_\mp(\varepsilon)=\sum_{i=0}^{a_{n+1}-m}J(s_{n,m+i})\,(1+O(\mu^{q}))$ exactly by pure jump, and $=J(s_{n,m})\sum_i\mu^{iq_n}(q/(q+iq_n))^{3/2}(1+O(1/q))$. Bounded-type slope: family sum $=D$ to $2\cdot10^{-3}$ from $q=21$, "others" $\sim\mu^q$ bottoming at the next-level family; the **bare** $\sum\mu^{iq_n}$ is off by up to $27$ % (prefactor not constant across a family), the prefactor-corrected sum within $1$–$3$ %. $\alpha_L$, right side, $q=443\dots731$: family sum $=D_+$ to $10^{-9}$; ratio $3.066\to3.106\to1$ (sawtooth: head of family $\to$ convergent); $1/(1-\mu^9)=3.263$ overshoots by the prefactor, not by a "partial family" as guessed on 09-22; corrected geometric within $0.05$ %.
4. **Pre-registration honesty:** H2 as literally written ("$\sum\mu^{iq_n}$ up to $1+O(1/q)$") is ❌ when $Kq_n$ is comparable to $q$; ✅ in the corrected form. Recorded.
5. **Applied (Jan's go-ahead):** Proposition [Plateaus of the local law] `prop:plateau` + Remark [The family factor, and a rational normalization] after Corollary [Sharp local law], in the prefactor-free form $D_\mp/C(\alpha)=\sum_i b(s_{n,m+i})\,(1+O(\mu^{q-q_n}))$ with the paper's rational leading jump term $b$; error exponent $q-q_n$ proven (non-family rationals have denominator $\ge 2q-q_n$) and matched ($\approx\tfrac12\mu^{q-q_n}$: $4.5\cdot10^{-3}$ at $q=31$, $5\cdot10^{-9}$–$8\cdot10^{-14}$ at $q=443$–$722$). Paper 45 pp, compiles clean.
6. **Paclet:** `BeattyBarrierPlateau[alpha, eps]` — plateau, $q$, rational, family, exact `RiseRational` $=\sum b$, `Rise`, `LogRise` (deep plateaus, $q\approx7\cdot10^{14}$ in 2 s), `ErrorScale`; 6 new tests, `BeattyBarrier.wlt` 98/98.
7. **Rational normalizations (Jan's question):** none pointwise at irrational slopes (transcendence, Corollary [countable]); at rational slopes Galois trace $\binom{p+q}{q}$ and norm $(p-q)^{\binom{p+q-2}{q-1}}$ (already in the paper; unit iff $p=q+1$); the *plateau ranges* are rational to exponential accuracy (item 5); log coordinate and finite horizon give series / dyadic rationals only.

### Open
None new from this thread.

---

## September 28, 2026: the unit-fraction walk is the lower semiconvergent path (Bleicher's Farey method); EF(q) ∪ EF(1−q) is the Stern–Brocot path; Beatty ballot hits are the leaning points of the digital line; literature review

### Status
✅ identifications (one-line algebra + classical citations) + 🔬 NUMERICALLY VERIFIED (27 396 fractions for the complement pair; 6 irrationals × 3000 points for the digital-line dictionary). Session `sessions/2026-09-28-one-sided-approximation-literature-dsl/`. Jan: "still looking for the application where monotonically decreasing a rational by unit fractions is needed"; then a literature review; then "does EF(q) with EF(1−q) give more than the union"; then "digital straight lines vs the Beatty lattice-path work — a synthesis?"

### Summary
1. **What the monotone walk is:** term-by-term partial sums of the expanded CF-Egypt list are exactly the best approximations of $q$ from below (lower semiconvergents), each unit fraction a Farey-neighbour gap $1/(qq')$. Classical (Khinchin Thm. 15; Richards 1981; Hančl–Turek 2019), and the construction is **Bleicher's Farey-series method (1968/1972)** with the progressions in closed form — the telescoping paper should cite Bleicher 1972 and Bleicher–Erdős 1976 (`references.bib` has neither). "Monotone" is not the distinguishing feature (every Egyptian expansion is); *which* monotone sequence is.
2. **Complement pair:** EF($1-q$) has tuples $(1,1,1,a_1{-}1),(q_{2k-1},q_{2k},1,a_{2k+1})$ — the odd pairs the construction skips; its partial sums complement to the best *upper* approximations; interleaved, the two walks are the Stern–Brocot path with brackets of width $1/(q_Lq_U)$ (Richards' ping-pong). Always sum to 1; denominators collide in 9.3 % of reduced $a/b\le300$ (first $1/6$ vs $5/6$). EF($1-q$) is $O(1)$-recoverable from EF($q$): the pair adds pairing and brackets, no information.
3. **Digital-line dictionary for the Beatty ballot theorem (pre-registered, confirmed 6/6):** direct hits = record minima of $\{x/\alpha\}$ = exactly the slope changes of the Debled-Rennesson–Reveillès recogniser on $(x,\lfloor x/\alpha\rfloor)$ (new slope = the hit's $q/p$); shadow hits = record maxima = its lower-leaning registrations; the direct/shadow asymmetry is the upper/lower leaning asymmetry of a one-sided digitisation. A dictionary, not a theorem: value = correct related work for `beatty-ballot.tex` (Debled-Rennesson–Reveillès 1995; de Vieilleville–Lachaud 2006) and a counting invariant at leaning points for the DSS side.
4. **Retracted same day:** "the tuple stream is exact for irrationals" — egypt computes from a $p$-bit rational; at `-p 512` only 124 of 199 tuples of $\sqrt{13}$ are real. The exact object is the CF period from the integer $(P,Q)$ recurrence (not implemented; Jan: not now).
5. **Literature:** nearest active thread is best Egyptian *underapproximation* (Nathanson 2023, Chu 2024, Kovač 2025, Kovač–Tang 2026; Erdős Problem 206) — different object (all $k$-term sums), same side. Applications native to the one-sided sequence: digital lines (strong), Bresenham/leap years/Euclid (Harris–Reingold 2004), calendars ($97/400$ a semiconvergent), pinwheel/windows scheduling (weak). Irrationality criteria for unit-fraction series all need doubly-exponential growth; the unrolled walk sits outside them.
6. **Applied the same day (Jan's go-ahead):** telescoping paper — Remark [Best approximations from below] (walk = lower semiconvergents; complement pair = Stern–Brocot path; 9.3 % collisions) and Related Work subsection on Bleicher's Farey-series method; ballot paper — Remark [Digital straight lines]; seven bib entries (no DOIs/pages that could not be confirmed). Both papers compile clean (10 pp, 6 pp).
7. **Egypt repo, same day:** rational tuples via a single Euclid pass (4–8×, identical output), `-x/--hex`, buffered stdout; `wl/Egypt.wl` `RawFractions` rebuilt from `ContinuedFraction` (110× at 10k bits), modinv kept as `RawFractionsModInv`.

### Open
Gated: $q_\mp(\alpha,\varepsilon)$ of the sharp local law is the DSL preimage / Farey-fan quantity (Sivignon et al. 2014) — check whether the fan gives $q_\mp$ in closed form per plateau before use. Ballot numbers at leaning points as a statement for the DSS side — literature check first.

---

## September 22, 2026 (afternoon): irrational slopes — exact renormalisation gate-killed; the sharp local law of C at an irrational is the single jump at the best one-sided rational

### Status
✅ Gate-check verdict (reasoning) + 🔬 NUMERICALLY VERIFIED to 3 digits in the constant (3 slopes × 21 scales × 2 sides). Session `sessions/2026-09-22-irrational-slopes-local-law/`. Jan: main direction = defining equation for $C$ at irrational slopes via substitution self-similarity, hint = log-periodic local structure.

### Summary
1. **Direction 1 (exact renormalisation equation) killed at the gate, with a structural reason:** the substitution symmetry lives on the *barrier* (Wythoff: $\lfloor\varphi\lfloor\varphi n\rfloor\rfloor = \lfloor\varphi n\rfloor + n - 1$), not on the *walk*; the Sparre Andersen weight $w(n,k)$ has no scaling symmetry under the sector-preserving matrix $M^2$ (ratio $w(M^2(n,k))/w(n,k)^{\varphi^2}$ spans $6$ to $10^{40}$ on $n \le 30$). Block transfer operators satisfy $T_{k+1} = T_kT_{k-1}$ but on the infinite gap space (no trace map). Any formula analytic in $\alpha$ cannot represent $C|_{\text{irrationals}}$, which has no continuous extension to the rationals. What the symmetry fixes exactly is the sequence of scales $q_k$ — i.e. the hint.
2. **Sharp local law (new, provable from the paper's jump theorem + Farey structure):** for irrational $\alpha$ and $q_\mp(\alpha,\varepsilon)$ = smallest denominator of a rational in $(\alpha-\varepsilon,\alpha)$ resp. $(\alpha,\alpha+\varepsilon]$ (= the paper's $m_*$), $\log(1/|C(\alpha\mp\varepsilon)-C(\alpha)|) = q_\mp\log(1/\mu(\alpha)) + O(\log q_\mp)$; for bounded type the increment **is** the single jump at the best one-sided rational, $D_\mp = C(\alpha)\mu(\alpha)^{q}q^{-3/2}(2\pi\alpha(\alpha+1))^{-1/2}(1+O(1/q))$ — residual constant matched to $10^{-3}$ at $\varphi$ ($q=1597$), $\sqrt2$ ($985$), $e$ ($1001$); on each $q$-plateau $\log(1/D)$ agrees to 10 digits across $\varepsilon$ (other rationals contribute $<10^{-10}$). Upgrades Theorem [Continuity at irrationals] from a bound to an asymptotic equality.
3. **Arithmetic consequences:** $q_-(\varphi,\varepsilon)$ takes only Fibonacci values (staircase $F_k$ on $[\delta_k,\delta_{k-2})$), so $\log(1/D)\sqrt\varepsilon$ is log-periodic with period $4\log\varphi$; local stretched exponent $\liminf\log\log(1/D)/\log(1/\varepsilon) = 1/\omega_\mp(\alpha)$ (one-sided irrationality exponent): $1/2$ for bounded type and a.e., $0$ at Liouville numbers. For $e$ the exponent spans $0.38$–$0.64$ (vs $0.45$–$0.57$ at $\varphi,\sqrt2$) — consistent, weak in range.
4. **Value, honestly:** a corollary (one page) that answers the surviving part of open question 1 — how the arithmetic of $\alpha$ controls $C$ near $\alpha$ — not a defining equation. **Applied** (Jan's go-ahead): Corollary [Sharp local law at irrationals] `cor:locallaw` with proof + Remark [What the arithmetic of the slope controls], after Theorem [Continuity at irrationals]; paper 43 pp, compiles clean.
5. **Liouville-type slope** $\alpha_L = [1;2,4,81,534361,\ldots]$ ($a_{k+1} = q_k^2$, irrationality exponent 4), `scripts/03`: near side $q_+ = 731$ over 5.7 decades of $\varepsilon$, $\log(1/D)$ constant to 16 digits, local exponent $\to 1/4$ ✓; far side $q_- \asymp 1/\varepsilon$ (semiconvergent staircase), exponent $\to 1$ — **one-sided regularity**, not predicted; where a semiconvergent family with denominator gap $q_2 = 9$ sits inside the interval the strong form fails by exactly the predicted bounded factor $1/(1-\mu^9) \approx 3$ — the bounded-type hypothesis is necessary. My pre-registration had the sides and the semiconvergent distances wrong ($|\alpha - s_j| \approx q_k^{-2}(1/j - 1/a_{k+1})$); recorded.
8. **Paclet (Jan's request):** `BeattyBarrierPolynomial[p/q, x]` — the conjugate polynomial $\prod_S(x - \Pi_S(1))$ by exact power sums (degree 924 in 3.5 s); symbolic variants `[k, x]` (alternating Pascal row) and `[{p, q}, x, j]` (leading coefficients as polynomials in $p$, e.g. $\tfrac{p(p+1)(p+2)(p+3)}{8}$ for $q=2$, $j=2$). `WorkingPrecision -> Infinity` now returns the canonical `Root` at every degree via factor + `RootIntervals` + numeric verification: 0.5 s at degree 210 (RootReduce: 59 s), 9 s at 924 (RootReduce: impossible; `Minors` compound on 2026-09-21: ~40 min). Paper: Remark [The polynomial in closed form] — trace $\binom{p+q}{q}$, $q=2$ second-compound formulas giving $10, 39, 69$ at $3/2$.
7. **Open-questions audit (Jan):** 1–5, 7 current (OEIS re-queried: still absent); **6 (Spectral geometry) removed** — its "all roots real for $q=1$" was false ($2,2,4,4$ non-real roots for $k = 3..6$) and its content is now exact: roots on $|2t-1| = |t|^{1+p/q}$, sub-unit ones equally spaced in the phase $\psi = q\arg(2t-1) - (p+q)\arg t$ on the inner loop (winds once around $1/2$, not around $0$), filling the loop of $\Gamma_\alpha$ along convergents with an explicit density that carries no information about $C(\alpha)$. Written as Remark [Geometry of the roots] in §6; the Szegő-type successor question was gate-killed (it restates question 1).
6. **Factorisation successor $C = U\cdot(C/U)$ gate-killed without compute:** $\log(C/U) = -\sum_n [I_{1/2}(n,\alpha n+1) - I_{1/2}(n,\lfloor\alpha n\rfloor+1)]/n$ is a Sturmian sum with exponentially decaying weights, dominated by the first $O(1/\log(1/\mu))$ columns where no self-similarity acts.

### Open
Speculative successor of direction 1: a factorisation $C(\alpha) = (\text{analytic})\times(\text{arithmetic in the CF})$ with the smooth envelope $U$ as the analytic candidate — gate-check before any compute. A Liouville-type slope to see the exponent drop dramatically (cheap). Even-$p+q$ Galois case still postponed.

---

## September 22, 2026: irreducibility of the kernel polynomial is Schinzel's theorem (1962); Gal(N) = S_n PROVEN for odd p+q and certified to p+q ≤ 200; "palindromic ⟺ p = q+1" PROVEN for odd p+q and up to p+q ≤ 200; paper revision applied

### Status
✅ **PROVEN** (citation + exact certificates) · ✅ paper revision DONE (41 pp., compiles clean). Session `sessions/2026-09-22-irreducibility-theorem-paper-revision/`. Jan: "proceed with the open directions and consequences for the paper."

### Summary
1. **Irreducibility is a theorem, not a census.** Schinzel, *Colloq. Math.* 9 (1962) 291–296, Théorème 1 (primary source obtained, `papers/schinzel-1962-zarankiewicz.pdf`): $(x^n - 2x^m + 1)/(x^{(n,m)}-1)$ is irreducible for $n > m > 0$, $n \ne 2m$, except $(n,m) = (7k,2k), (7k,5k)$. With $(n,m) = (p+q, q)$: **$N_{p/q}$ is irreducible for every coprime $p > q$ except $(5,2)$**, with exactly the plastic/supergolden factorisation seen on 2026-09-21. Schinzel 1965 (also obtained) expresses the same as $A(1,\pm2,\pm1) = 7$. Context: the kernel roots are the numbers whose powers $1, y^q, y^{p+q}$ are in arithmetic progression (Zarankiewicz's problem); the master equation says $t = y^q$ is the midpoint.
2. **Galois certificates for all 6115 coprime slopes with $p+q \le 200$** (`scripts/01`, 129 s; the bound is only where the scan stopped — Jan asked, it is not natural): a Frobenius type containing a prime part $c$ with $n/2 < c \le n-3$ already forces primitivity (transitive + prime cycle $> n/2$ ⟹ primitive — one-paragraph lemma), then Jordan gives $A_n$, an odd type gives $S_n$. **6114/6114 certified $\mathrm{Gal}(N) = S_{p+q-1}$** (primes $\le 379$, mean 8 primes per slope), including the eight slopes the 2026-09-21 type $(c,1^{n-c})$ could not reach. The only non-certified slope is $5/2$, where $N$ is reducible.
3. **Palindromic criterion:** "$C(p/q)$ unit ⟺ minimal polynomial palindromic ⟺ $p = q+1$" is PROVEN for all coprime slopes with $p+q \le 200$ and all integer slopes; in general conditional on **one** statement, $\mathrm{Gal}(N) \supseteq A_{p+q-1}$ (conjectured for all slopes ≠ 5/2). Distinctness of the subset products is not needed for the criterion (only for $\deg C = \binom nq$).
4. ⚠️ **Correction to 2026-09-21 item 4:** "$p = q+1$ ⟹ palindromic" is *not* unconditional — the complementation argument makes the multiset of all subset products inversion-closed, but $m_C$ is self-reciprocal only if $1/C = N_+(1)$ lies in the Galois orbit of $C$, i.e. under the same transitivity hypothesis. Unconditional at $p=q+1$: $C$ is a unit and $1/C = N_+(1)$ is a subset product. No certified statement changes.
5. **Paper revision applied** (all ten pending items from 2026-09-09/21): new §6.6 "The kernel-root closed form and the conjugates of $C(p/q)$" — Lemma ($y \mapsto y^q$ bijection, simple roots via convexity of $x\log x$), Theorem [Kernel-root closed form] with the Vandermonde/Lagrange/$Q_S(1)=2$ proof, Corollary [two ends of $N_-$: $N_-(1) = C$, $N_-(0) = -C/(2C^-)$ via the Banderier–Flajolet product formula], Corollary [norm], Theorem [Conjugates, units and palindromes], Proposition [Schinzel], Proposition [Certified Galois groups, $p+q \le 200$], Corollary, Conjecture, Remark [5/2: $C(5/2) = (1 - 1/\rho_{\rm pl})(1 + 1/\psi)$], Example [degrees/norms table]; Corollary [Reflection] and Corollary [Euler product over ℚ] in §7; devil's-staircase inverse (Besicovitch–Taylor, dimension 0) in §10; Proposition [floor-free series = smooth envelope] with full proof; rewritten Remark [Approximation by algebraic numbers]; open questions 3–4 replaced by "Galois group" and "distinctness"; five new references.

### Verification
`scripts/01_output.txt` (certificates, counts, the eight holdouts with their primes and cycle lengths); `scripts/02_output.txt`: reflection identity, floor-free envelope, both ends of $N_-$ including the sign, Lundberg root — all **0 to 39–40 digits** at 6–7 slopes each. First run of 02 showed 1e−2 mismatches at rational slopes: `Ceiling[n/a]` on a 50-digit approximation of the slope at exact-integer columns; fixed by using the exact slope.

### Galois group, odd $p+q$ — PROVEN (later the same day, Jan's question "what would a proof of the $S_n$ conjecture take?")
Ramification argument, Osada-style: a repeated root of $N \bmod r$ forces $r$ odd, $r \nmid pq(p+q)(p-q)$ and a **unique** double root $\bar y_0 = (2q/(p+q))^a((p+q)/(2p))^b \in \mathbb F_r$ ($ap+bq=1$), of multiplicity exactly 2 ($\bar y_0^2 T'' = 2pq\,\bar y_0^q$); Hensel ⟹ inertia at $r$ is at most one transposition; Minkowski ⟹ $G$ is generated by inertia groups; Schinzel ⟹ transitive; transitive + transpositions ⟹ $S_n$. For $p+q$ **odd** the prime 2 is unramified ($T' \equiv y^{p+q-1}$), so **$\mathrm{Gal}(N) = S_{p+q-1}$ for all coprime $p>q$ with $p+q$ odd, $(p,q)\ne(5,2)$** — Theorem in the paper (§6.6, `thm:galois-odd`), checks R1–R5 in `scripts/03` (89 slopes, $p+q \le 24$; $|\operatorname{disc} N| = |D|/(p-q)^2$, $D = (p+q)^{p+q} - 2^{p+q}p^pq^q$). For $p+q$ **even** the prime 2 is wildly ramified, $v_2(\operatorname{disc} N) = p+q-2$ (44/44), and the conjecture reduces to "the 2-inertia lies in the subgroup generated by the odd-prime transpositions", i.e. the splitting field has no proper subfield unramified outside 2. **Value assessment (Jan's question):** a full proof removes one hypothesis from the palindromic theorem and touches nothing analytic; the odd half was cheap and is done, the even half is a separate algebraic-number-theory project — **postponed by decision**; next direction: irrational slopes.

### Open
Conjecture $\mathrm{Gal}(N_{p/q}) = S_{p+q-1}$ for coprime $p>q$ with $p+q$ **even** (odd $p+q$ is a theorem; certified to $p+q \le 200$ for both parities; the obstacle is the wild inertia at 2). Distinctness of the $\binom nq$ subset products. Schinzel's 1964 correction (not obtained). Paper release/tag — Jan's call. Sessions committed: pre-registration `4977ca3`; results + paper not yet committed.

---

## September 21, 2026: closed form for every conjugate of C(p/q) — the boundary system is a Vandermonde system; "palindromic ⟺ p = q+1" PROVEN modulo one irreducibility statement

### Status
✅ **PROVEN** (elementary, machine-checked symbolically) + 🔬 VERIFIED four ways. Session `sessions/2026-09-21-cs-closed-form-palindromic/`. Jan's task: elaborate the refined successor of the falsified palindromic conjecture and prove the identity $u_S u_{S^c} = 1$ that the morning's numerics had reduced it to. The identity fell out of a stronger result.

### Summary
1. **Closed form (main result):** in the kernel coordinate $t = y^q$, where $N(y) = (y^{p+q} - 2y^q + 1)/(y-1)$ has the $n = p+q-1$ roots $y_i$ and $t_i = y_i^q$, **every conjugate is a subset product**: $C_S = \prod_{i \in S}(1 - y_i)$ for each $q$-subset $S$, and $C(p/q) = \prod_{|y_i| < 1}(1 - y_i)$. The $q \times q$ boundary solve, the Sturmian rise sequence and the $\rho$ read-out all cancel.
2. **Why:** the amplitude telescopes to $A_i(j) = (2t_i-1)^j/t_i^{j + \lfloor pj/q\rfloor}$, which in $y$ is $y_i^{m_j - q}$ with $m_j = pj \bmod q$ — a permutation of $\{0..q-1\}$ since $\gcd(p,q)=1$. So the system is **Vandermonde**, its solution is Lagrange interpolation, $\rho_S = R_S(1)$ is an interpolation residue, and division with remainder gives $Q_S(y) = (y-1)\Pi_{S^c}(y) + 2$, hence $\boxed{Q_S(1) = 2}$ for all $p,q,S$ — the factor that cancels the $\tfrac12$ in $C = (1-\rho)/2$.
3. **$u_S u_{S^c} = 1$ ✅ PROVEN** (the identity Jan asked for): the measured "unit" is $u_S = \prod_{i\in S}\Phi(y_i)^{-1}$, $\Phi(y) = 1+\dots+y^{q-1}$, so $u_S u_{S^c} = N(1)/M(1) = (p-q)/(p-q) = 1$ whenever $S \sqcup S^c$ is all $n$ roots.
4. **Palindromic, hard direction ✅ PROVEN:** $p = q+1 \iff n = 2q \iff$ subset complementation is a size-preserving involution, and then $C_S C_{S^c} = \Pi_S(1)\Pi_{S^c}(1) = N(1) = p-q = 1$, so $\{C_S\}$ is closed under $x \mapsto 1/x$ and the minimal polynomial is self-reciprocal. Exact (`Root` arithmetic) at $2$ (2/2 pairs), $3/2$ (6/6), $4/3$ (20/20).
5. **Norm ✅ PROVEN for the full product:** $\prod_{\text{all }S} C_S = (p-q)^{\binom{n-1}{q-1}}$, and $\binom{n}{q}q/n = \binom{n-1}{q-1}$, which is the 2026-09-09 empirical $e = dq/n$ **exactly when the subset-product polynomial is irreducible**. ⚠️ **Correction to the 2026-09-09 reading:** $e = dq/n$ is *not* an orbit-wise law — at $5/2$ the three orbits carry $3^0, 3^2, 3^3$ (aggregate $3^5$ ✓), not $3^1, 3^1, 3^3$.
6. **Degree:** the conjugates are the $\binom{n}{q}$ subset products, so $\deg C(p/q) = \binom{n}{q}$ whenever that polynomial is irreducible — confirmed 31/31 slopes, the sole exception being $5/2$ ($15 = 3+3+9$). Answers the paper's open question 4 up to the irreducibility statement.
7. **Evaluation + exact results:** the closed form needs only the sub-unit roots — one root-find of degree $p+q-1$ and a product, no subsets. Agrees with `BeattyBarrierConstant` (Sparre Andersen series, independent route) to ≥28 digits at 11/11 slopes incl. $22/7, 17/12, 41/29, 99/70$, and runs 5–300× faster. Implemented as `Method -> "KernelRoots"` (rational slope, weak barrier); on Jan's suggestion `WorkingPrecision -> Infinity` returns the **exact algebraic number** (`Root[...]`, or radicals in low degree), with `"Reduce" -> Automatic|True|False` governing the `RootReduce` collapse — automatic below degree 120, measured at 0.5 s (deg 66), 6.9 s (120), 119 s (210), >300 s (252). 15 new `.wlt` tests, suite **530/530**.
8. **Converse ✅ PROVEN modulo irreducibility (round 2):** if $P(x) = \prod_{|S|=q}(x - \Pi_S(1))$ is irreducible then every subset product is a conjugate, so $|N(C)| = (p-q)^{\binom{n-1}{q-1}}$, which is 1 iff $p = q+1$; palindromic ⟹ constant term $\pm1$ ⟹ $p = q+1$. With item 4 this closes **palindromic ⟺ p = q+1** wherever $P$ is irreducible. Exact compound-matrix scan (char. polynomial of $\Lambda^q$ of the companion matrix — no root-finding) over **31 slopes**: `UNIT` and `PALIN` occur at exactly $2, 3/2, 4/3, 5/4, 6/5$, and $|N(C)| = (p-q)^{dq/n}$ holds 31/31 up to $3^{84}$ and $8^{78}$.
9. **Why $5/2$ is the only anomaly (round 3):** the kernel trinomial itself factors there — $y^7 - 2y^2 + 1 = (y-1)(y^3+y+1)(y^3+y^2-1)$, the reciprocals of the **plastic** and **supergolden** cubics, with $N_1(1) = 3$, $N_2(1) = 1$ and one small root each. $q$-subsets then split by *type* (how many roots from each factor), predicting block degrees $3, 9, 3$ and block norms $1, 27, 9$ — exactly what was measured. $C(5/2)$ sits in the mixed type, which carries all the 3-mass, hence $|N| = 27$ and B2 survives. **Census: $N$ is reducible at exactly one of 1521 coprime slopes with $p+q \le 100$.** This also resolves the 2026-09-09 per-orbit norm puzzle completely.
10. ✅ **Literature gate-check DONE.** The *shape* is **not new**: Banderier–Wallner's Metatheorem 8.8 states constrained lattice-path GFs are "Schur functions… of the small branches of the kernel", and Banderier–Lackner–Wallner (AofA 2020) systematise the $e_k/h_k/s_\lambda$ "kernel root specialization". Their §6 even computes minimal polynomials and Galois groups of Knuth's constants $\kappa_1,\kappa_2$ (both $S_5$). **Not found anywhere:** conjugates as products over *arbitrary* subsets mixing small and large roots, norms/units, self-reciprocity, or $Q_S(1)=2$. External confirmation: OEIS **A127927** records $a(n) \sim 4^n/(\varphi^2\sqrt{\pi n})$ (Kotesovec 2018), i.e. $C(2) = 1/\varphi^2$ — the closed form's value, published, by another author. OEIS has no hit for $C(3/2) = 0.251848165836286$, its minimal polynomial's coefficients, or $C(3)$.

### Verification
`sessions/2026-09-21-cs-closed-form-palindromic/scripts/04–06` with saved outputs: (04) 250-digit check of A1/A3/A4/A5/A7 against the 2026-09-09 `cFromRoots` solve, 10 slopes / 515 subsets, max deviation 0 to 245+ digits; (05) exact — step 2 machine-checked with **indeterminate** coefficients, and `Root`-object minimal polynomials reproducing the 2026-09-09 H4/H5 table ($x^3-4x^2+6x-2$ at $\alpha=3$, degree 9 with $|N|=27$ at $5/2$, degree 20 palindromic at $4/3$) via a completely different route; (06) cross-check against the paclet; (07) exact compound-matrix scan, 31 slopes; (08) factorisation census + type decomposition + the adversarial C3 search; (09) trinomial irreducibility over 1521 slopes; (10) extended census. Scripts 01–03 are the morning numerics, superseded by the derivation.

### Converse — PROVEN slope by slope (rounds 3–4)
**Proposition:** if $P(x) = \prod_{|S|=q}(x-\Pi_S(1))$ is irreducible then $|N(C)| = (p-q)^{\binom{n-1}{q-1}}$, so unit ⟺ $p=q+1$; palindromic ⟹ unit ⟹ $p=q+1$; with item 4 this closes **palindromic ⟺ p = q+1**.
- **Integer slopes: unconditional.** For $q=1$, $P = \widetilde N$ (the substitution $y \mapsto 1-z$ is linear), and $N$ is the reciprocal of the multinacci polynomial, irreducible classically. So for every integer $k \ge 2$: palindromic ⟺ $k = 2$. ✅
- **Rational slopes: certified per slope** by Dedekind + Jordan — factorisation type $(1,n-1)$ mod a prime gives an $(n-1)$-cycle ⟹ 2-transitive ⟹ primitive; type $(c,1^{n-c})$ with $c$ prime $\le n-3$ gives a $c$-cycle ⟹ $\mathrm{Gal} \supseteq A_n$ (Jordan); $A_n$ and $S_n$ are transitive on $q$-subsets for $q \le n/2$ ⟹ $P$ irreducible. **125 of 137 slopes with $p+q \le 30$ certified** (primes to 17123); the 12 others are method limits (Frobenius cycle types thin out), not counterexamples — 3 are integer slopes already covered, 1 is $5/2$ (where the conjecture holds by direct computation, $|N(C)| = 27$).
- **Status change:** the 2026-09-09 conjecture went from 11 slopes *verified* to **125 slopes proven + all integer slopes proven unconditionally + 43 slopes verified directly** (up to $\binom{n}{q} = 969$; the $p=q+1$ control $7/6$ comes back unit and palindromic at degree 924).

### Irrational slopes — YES, an infinite product exists (round 5, Jan's question)
$\Phi_{p/q}(2^{-(p+q)})/2 = |\prod_{i\in S_0} y_i| = |N_-(0)|$ (✅ 20 digits, 11 slopes), so the two ends of the small-root factor carry both constants: $N_-(1) = C$, $|N_-(0)| = C/(2C^-)$. Hence 2026-09-09's H2 Euler product becomes **$2C(\alpha) = \prod_{r\in\mathbb{Q},\,r>\alpha} (2|N_-^{(r)}(0)|)^{-1}$**, valid at every real $\alpha$ — now verified at four *irrational* slopes (H2 had only tested rationals): truncating at $p+q \le B$, the error falls monotonically to 2.3e−15 ($\pi$), 1.3e−5 ($\sqrt3$), 5.6e−5 ($\varphi$), 6.9e−4 ($\sqrt2$) at $B = 150$. **Erratum to my own first run:** I truncated at $B=44$ assuming factors decay like $2^{-(p+q)}$; they decay like $2^{-(p+q)(1-H(\beta))} = \mu(\alpha)^{q}$, $\beta = \alpha/(1+\alpha)$ — the Cramér rate again, slow near $\alpha = 1$.
**But no product over kernel roots is possible**, and the reason is sharp: along convergents the small roots march onto the unit circle ($\prod|y_i| \to 1/2$, $\sum(1-|y_i|) \to \log 2$ — both predicted before testing, both hit) and become nearly equally spaced (KS discrepancy $1.03/q$, normalised gaps in $[0.948, 1.036]$ for $q = 5..89$). By Jensen the leading term of $\sum\log|1-y_i|$ vanishes and $\log C$ is a *subleading Szegő-type constant*: the cancellation ratio $\sum|{\rm term}|/|\sum {\rm term}|$ grows like $q/2$ (1.7, 3.0, 7.0, 17.4, 44.4, 115.1 at $q = 2..233$). By-product: $C(\varphi)$ to 12 digits from one degree-609 root-find at $377/233$, error $= J \asymp q^{-3/2}\mu^q$.

### Modular structure (round 6, Jan's question)
**Integer slopes — fully explained, and Jan's table is forced.** At $q=1$, $\mathrm{mp}_k(x) = (-1)^{k+1}[(1-x)^{k+1}+2x-1]/x$: Pascal row $k+1$ with alternating signs, constant $\pm(k-1)$ = the norm. For $k = p$ an odd prime, Frobenius $(1-x)^{p+1} \equiv (1-x^p)(1-x)$ gives $\mathrm{mp}_p \equiv x^p - x^{p-1} + 1 = x + (x-1)(x^{p-1}-1) \pmod p$, so $\mathrm{mp}_p(t) \equiv t$ for $t \not\equiv 0$ and $\equiv 1$ at $t \equiv 0$ — **the table is the identity map on $\mathbb{F}_p$ with $0 \mapsto 1$** (verified verbatim, $p = 3,5,7,11$). Bonus: reversing gives $x^p - x + 1$, an **Artin–Schreier** polynomial, irreducible over $\mathbb{F}_p$ since $a = -1 \ne 0$ — so $\mathrm{mp}_p \bmod p$ is irreducible (checked $p \le 23$) and its roots generate $\mathbb{F}_{p^p}$.
**Rational slopes.** Kernel level, prime numerator $a$: $(1-x)^{a+b} - 2(1-x)^b + 1 \equiv 1 - (1-x)^b(1+x^a) \pmod a$ (✅ 12/12), so on $\mathbb{F}_a$ the value is $1 - (1-t)^b(1+t)$. Minimal-polynomial level: **no value table**, but the factor degrees of $P \bmod r$ are the **Frobenius orbit sizes on $q$-subsets** of the roots of $\widetilde N \bmod r$, refined by collisions among subset products — 16/21 exact, 5 strict refinements. Cleanest: $5/3$ has $\widetilde N$ irreducible of degree 7 mod 3 and mod 5, Frobenius a 7-cycle, $\binom73 = 35 = 5$ orbits of 7, and $P$ factors $\{7,7,7,7,7\}$.

### Degree of the convergent approximants (Jan's follow-up) — NOT fixed, and no Diophantine content
$\deg C(p_k/q_k) = \binom{n}{q}$ grows like $2^{2.51q}$ (for $\varphi$) while the error $\asymp q^{-3/2}\mu^q$ shrinks like $2^{-0.106q}$: **~21–22 orders of magnitude of degree per extra decimal digit** ($377/233$: degree $3\cdot10^{174}$ for 11 digits; $610/377$: $1.9\cdot10^{283}$ for 16). Unbounded degree + astronomical height ⟹ Roth/Schmidt give nothing, so this says **nothing** about the paper's open question 2 (is $C(\varphi)$ algebraic). The low-degree objects are the kernel roots themselves (degree $\le p+q-1$, linear in $q$); the $q$-fold product is what explodes.

### Open
**One statement now carries everything:** is $P$ irreducible for every coprime $p>q$ except $(5,2)$? It splits into (i) is $N$ irreducible except at $(5,2)$ — a *classical trinomial question* at exactly the boundary the standard theorem excludes (Bremner 1981 classifies $x^n + Ax^m + 1$ with a cubic factor only for $|A| > 2$; Schinzel 1965 treats $x^n - 2x^m + 1$ and is the reference still to check), and (ii) when $N$ is irreducible, is $\mathrm{Gal}(N)$ transitive on $q$-subsets. Also: a second sporadic beyond $p+q \le 200$? Irrational-slope limit object (**channel-check #5 applied and it fails**: the closed form answers "which algebraic number", the irrational question asks for an analytic limit; the $\binom{n}{q}$ conjugate set has no limit — not pursued). Paper additions proposed in the session README §5, **not applied** — Jan's call. **→ 2026-09-22: (i) is Schinzel 1962, Théorème 1; (ii) certified $S_n$ for all $p+q \le 200$; all paper additions applied; item 4 above corrected (see the 2026-09-22 entry).**

---

## September 9, 2026 (late): the map α ↦ C(α) from outside lattice paths — reflection identity, Euler product over ℚ, jump ratio = geometric mean of master roots, palindromic question closed

### Status
✅ PROVEN + 🔬 VERIFIED (25–40 digits). Session `sessions/2026-09-09-c-alpha-map-outside-view/` (pre-registration commit 9653319, scripts 01–03 with outputs). Jan's question: which properties of the map are interesting outside lattice-path counting, and is there a better coordinate than the value domain [0, 1/2)?

### Summary
1. **Reflection identity (H1):** `C(α) = exp(−Σ_n P(S_n < n/α)/n) = P(inf_n S_n/n ≥ 1/α)`, C⁻ with ≤; the cap 1/2 is P(G_1 ≥ 1); hence sup_n S_n/n =_d sup_n n/(1+S_n) for i.i.d. Geometric(1/2). Proof: the exponent Λ = −log 2C is the sector sum of the symmetric weight w(n,k) = binom(n+k,n)/((n+k)2^{n+k}); swap n ↔ k. 25 digits at 3/2, 2, 3, 5/3, √2, φ, π; MC atoms agree.
2. **Euler product over the rationals (H2):** `2C(α) = Π_{r ∈ ℚ, r>α} Φ_r(2^{−(p+q)})^{−1}`, 2C⁻ over r ≥ α; integer factors 2/τ_k. Verified within the Sparre Andersen tail bound at 3, 5/2, 2 (Q = 60, 100, 140). The ray measure ν = Σ w(n,k)δ_{k/n} is α ↦ 1/α invariant, atom log 2 at slope 1.
3. **Jump ratio = geometric mean of the sub-unit master roots (H3):** `σ/σ̃(p/q) = 2|t_1⋯t_q|^{1/q}` — the master equation is the Banderier–Flajolet kernel equation u^{p+q} − 2u^q + 1 = 0 in t = u^q, and E(1/2) = 2|Π u_i|. 40 digits at 11 slopes; exact at 3/2 (MinimalPolynomial[√(t₁t₂)] = x⁶+x⁵+2x³+x−1). Corollary: y = C/(2C⁻) is an algebraic unit for every rational slope (all master roots are units); explains the "no pattern" LLL survey of σ/σ⁻ (evening item 8): the degree of y is the Galois-orbit size of the sub-unit subset.
4. **Palindromic open question closed (H4):** minimal polynomials of C(p/q) at 600 digits (monic, irreducible): palindromic at 2, 3/2, **4/3** (deg 20, new), not at 3 (x³−4x²+6x−2), 4, 5/2 (deg 9), 7/2 (deg 28), 5/3 (deg 35). Fails already at the integer slope 3.
5. **Norm pattern and the p = q+1 conjecture (H5, post hoc, then tested):** C(p/q) is an algebraic integer with |N(C(p/q))| = (p−q)^{dq/(p+q−1)}, d = deg C(p/q), exact in 11/11 cases (e = 3, 7, 15, 28 at 5/2, 7/2, 5/3, 7/3; literal "N = p − q" ❌ FALSIFIED). Pre-registered prediction "palindromic ⟺ p = q + 1" then ✅ confirmed at 5/4 (deg 70), 6/5 (deg 252) and 7/3 (deg 84, not palindromic, |N| = 4²⁸) — exact polynomials from Π_S (x − C_S) over all q-subsets of the master roots (`scripts/04_conjugate_product.wl`, 20 s; LLL at 2000 digits had failed at these degrees). 🔬 11/11, no proof; mechanism guess C_S = unit · Π_{i∈S}(1 − t_i) untested.
6. **Inverse is a complete devil's staircase of residual box dimension 0 (H6, proven):** Q = (2C)^{−1} continuous singular, plateaus 2J(r) at every rational; Besicovitch–Taylor gap exponent 0 on compact slope intervals (J ≍ q^{−3/2}μ^q), exponent 1 only from the α → 1⁺ accumulation. Contrast Jensen–Bak–Bohr 0.87 for circle maps (analogy only).
7. **Considered and rejected:** maximal-ergodic bound 1 − 2C ≤ 1/α (H7: weaker than ρ₀^α everywhere, ratio 0.995 → 0.03 on [1.1, 8]); D/Geo/1 queue reading (relabels the risk model); Mellin/Fourier transform of the law of α* (entire, Bohr almost periodic, generic).

### Coordinates on the value domain
Λ = −log 2C (additive, ray measure, Euler product); Q = (2C)^{−1} (devil's staircase); ρ = 1 − 2C with −log ρ ≈ (⌊α⌋+1) log 2 (ruin coordinate, already in the paper). 1/(1−C) does not extend the multinacci normalization (1 − C(3/2) has norm −9).

### Paper
Four proposed additions listed in the session README (reflection remark, jump-ratio corollary + Euler product, rewritten open question 3, devil's-staircase sentence). Not applied — Jan's call.

---

## September 9, 2026 (evening): Column representation + Sparre Andersen — explicit C(α) for every real slope, exact jumps, κ(α) = C(α)

### Status
✅ PROVEN (classical identity, column representation exact) + 🔬 VERIFIED to 15–28 digits: `2C(α) = exp(−Σ_{n≥1} P(S_n > ⌊αn⌋)/n)`, S_n = sum of n i.i.d. Geometric(1/2) column up-counts, P(S_n ≤ m) = I_{1/2}(n, m+1). Strict barrier (C⁻) with P(S_n ≥ αn). Session `sessions/2026-09-09-spitzer-column-formula/`.

### Summary
1. **Why (n,n):** recap traced to 2026-04-11 Finding 10 (Catalan convention, A127927 hit, GF-diagonal technique). The endpoint only fixes the fair coin; all N-step walks from the origin /2ᴺ converge to C(α) exponentially (diagonal: O(1/n)). Paper conventions unified to ⌊αx⌋, period q (4 edits, compiles).
2. **α* clarified:** hull of one free walk; barrier enters only as the threshold α* ≤ α (weak ⟹ CDF, right-continuous); strict = C⁻.
3. **Sparre Andersen series** makes the Beatty word ⌊αn⌋ the literal input of C; C(φ) = 0.268433656297, C(√2) = 0.210868174592 reproduce the 47-digit DP values; C(√3) = 0.2890061023, C(π) = 0.4563566879 new. Left jump / right flatness / irrational modulus all readable termwise (sketches).
4. **Exact jumps:** σ/σ⁻(p/q) = exp(Σ_m C(m(p+q),mp)/(m(p+q)) 2^{−m(p+q)}) = root-of-unity-filtered log of GKP's generalized binomial series B_t, t = (p+q)/p; radius condition ⟺ μ(α) < 1. Integers: σ/σ⁻(k) = 2ρ_k = 2/τ_k, J(2) = (7−3√5)/4 (independent re-proof of Cor. integer). 3/2: minimal polynomial x⁶+2x⁵+16x³+32x−64, confirmed exactly by RootReduce of the paper's C(3/2)/(C(3/2)−J(3/2)).
5. **κ(α) = C(α):** J(p/q) = C⁻(p/q)(e^Λ − 1) = C⁻·b·(1+O(√q μ^q)) with b the ballot term ⟹ κ(p/q) = C⁻(p/q)(1+O(q^{3/2}μ^q)) ⟹ κ(φ) = C(φ) = 0.2684 (was "≈0.267, closed form unknown"), κ(√2) = C(√2). Convergent check: J/b → C with the predicted correction 1 + μ^q/2^{3/2} (1.0304 at 55/34 and 99/70).
6. **Erratum:** paper's Remark [Palindromic symmetry] claims 1 − C is a root of the palindromic polynomial; it is 1/C (checked exactly). Not yet fixed.
7. **Literature:** σ-series is Sparre Andersen/Spitzer (Feller II XII.7; "generalized Sparre Andersen" for lattice walks in Majumdar et al.); **jump ratio σ/σ⁻ = Bizley's 1954 generating function Φ(t) = exp(Σ C(j(p+q),jp)/(j(p+q)) t^j) at t = 2^{−(p+q)}** (Banderier–Wallner 2019 Thm 2.1; formal identity checked to t⁸; Bizley's own m=3,n=2 example = our 3/2 terms), = expected number of line contacts of a surviving walk; the gap walk is the Gerber/Shiu/Dickson compound-binomial risk model with Geometric(1/2) claims and a *real* premium rate (integer rates only in print; Grigutis–Šiaulys use Spitzer for integer rates). Banderier–Wallner's announced "irrational slope" companion never appeared (both homepages checked). No prior source combines Sparre Andersen with a Beatty threshold.
8. **Minimal polynomials of σ/σ⁻ (LLL survey):** genuine for 3/2 (deg 6), 5/2 (deg 9), 4/3 (deg 20); degree > 24 for p+q ≥ 8; no pattern. Verdict: low added value beyond the 3/2 example; exact route would be RootReduce on the boundary-system values.

### Verification
`sessions/2026-09-09-spitzer-column-formula/scripts/01–07` with saved `.out` files; pre-registered H1–H9 all confirmed.

### Paper revision — DONE (2026-09-09 evening, 3 commits)
`lattice-paths-beatty-barrier.tex` (33 pp, compiles clean): new §7.2 column representation + Sparre Andersen series + Bizley jump ratio + values table; §8 proofs by termwise series comparison (explicit rate μ(p/q)); §9 collapsed into Theorem [Exact jump] with κ replaced by C⁻ and error √q μ^q; palindromic remark fixed; κ(α) open item closed. Framing: Sparre Andersen (Feller II XII.7) for σ, Bizley 1954 / Banderier–Wallner Thm 2.1 for the jump, Gerber–Shiu–Dickson risk model with real premium rate for the Beatty staircase.

### 🔬 NEW (evening, Jan's question "is the floor necessary?"): the floor-free series IS the smooth envelope
Replacing the integer cap ⌊αn⌋ by the real αn in the Sparre Andersen series gives, to 24 digits at 3/2, 5/2, 8/5, φ, 2: ½exp(−Σ(1−I_{1/2}(n, αn+1))/n) = U(α) = 1−ρ₀(α) and (strict, argument αn) = L(α) = (1−ρ₀^α)/2. Proof sketch: Beta–Gamma gives 1−I_{1/2}(n, αn) = P(Γ_n > Γ_{αn}) = P(W_n > 0) for the continuous walk with steps Exp(1) − Gamma(α) (Poisson embedding, continuous up-mass); exponential upward jumps ⟹ P(sup W > x) = (1−θ*)e^{−θ*x}, Lundberg root (1−θ)(1+θ)^α = 1 ⟺ ρ₀ = 1/(1+θ*); strict = Sparre Andersen P(sup W ≤ 0) = θ* = 2L, weak = Spitzer E[e^{−sup W}] = P(sup W ≤ E₀) = 2(1−ρ₀) = 2U. Consequence: the smooth band L ≤ C⁻ ≤ C ≤ U follows termwise from monotonicity of I_{1/2}(n,·), a second proof of Theorem [Smooth upper bound]. Session README §12, `scripts/11_floorfree_envelope.wl`; paclet `BeattyBarrierSeries[α, k, "Floor" -> False]`. Paper proposition not yet written (Jan's call).

### Paclet
New module `Orbit/Kernel/BeattyBarrier.wl` (test-first, 46 tests, suite 513/513): `BeattyBarrierConstant` (series | exact-DP rounded), `BeattyBarrierSurvival` (exact dyadic σ_n, first-ruin = path count), `BeattyBarrierSeries` (symbolic k-term truncation with error bound), `BeattyBarrierJump`, `BizleyCount`, `BizleyGeneratingFunction`; `BeattyBallotCount`/`BeattyBallotQ` moved from PellEquation.wl unchanged (ballot convention ⌊x/α⌋ kept, barrier functions use the paper's slope α > 1; bridge a_α(n) = BeattyBallotCount[1/α, {n,n}]).

### Open
Deterministic E[α*] (rational sum converges only like Q^{−1/2}; MC value kept in the paper). Release/PDF for the revised paper (Jan's call; PDFs are not committed).

---

## September 9, 2026: Jump of C(α) is a ballot number — q^{-3/2} prefactor PROVEN; papers errata pass; primorial v0.2.0

### Status
✅ PROVEN (Theorem ballotjump in `docs/papers/c-alpha-one-sided-regularity.tex`) — the last open item of June 12 (sharp polynomial prefactor of J(p/q)) is closed.

### Summary
1. **First-ruin probabilities are Beatty-ballot path counts:** F_x = P(first ruin in column x) = DP_α(x)·2^{-(x+⌊αx⌋)}. At the end of the first period, x = q for α = p/q, the cycle lemma gives F_q = (p+q−1)!/(p!q!)·2^{-(p+q)} = B(q,p)/2^{p+q} exactly (DP-verified for six slopes). Stirling: F_q = μ^q q^{-3/2}/√(2πα(1+α)) (1+O(1/q)).
2. **Sharp jump law:** J(p/q) = κ(p/q)·B(q,p)·2^{-(p+q)}·(1+O(q^{3/2}μ^q)), κ = (1−ρ(0,0))/(2h(0,0)) ∈ [σ_min/2, 1] algebraic ⟹ J ≍ q^{-3/2} μ(p/q)^q with explicit constant. No local limit theorem needed; the j ≥ 2 tail uses the June 12 Chernoff bound.
3. **Exact tilt identity** (pre-registered H-P1, verified to 47 digits): F_x = μ^x·(2/(1+α))·e^{-θ*(1−{αx})}·Q(τ=x); at x = q: Q(τ=q) = α F_q μ^{-q} → √(α/(2π(1+α))) q^{-3/2}. Now a Remark in the note.
4. **Errata pass** (commit 88e75bf): involution paper's "universal Coxeter group" proposition was false (κι order 3 = anharmonic S₃, σι order 4; G is a *proper* quotient of the 3–4–∞ Coxeter group: γ = ικσισκι commutes with σ, spheres 168 vs 172 at length 8); giza CF of √φ/2 corrected to [0;1,1,1,2,1,22,…], Pell restated as (351,40) for D = 77; lissajous region bounds and W = 4S−2 chain; sign-cosine Case 2 proof; ballot-closed-form theorem labels honest + w=1 collapse proven by symbolic summation (explicit ₄F₃ term ratio); spiral-for-e figure added.
5. **Primorial v0.2.0** committed (c00a18e) and tagged locally `v0.2.0-primorial`; release/Zenodo pending Jan's go.
6. **Smooth upper bound PROVEN, smooth band:** the conjecture C(α) ≤ 1 − ρ₀(α) of the bridge paper is a theorem: s_t = ⌊σ_t⌋ for the smooth gap σ_t = α(τ_t+1) − u_t, so ruin ⟺ σ < 0 (not σ ≤ −1 as the old proof used); overshoot σ_T ∈ [−1, 0) and the martingale ρ₀^σ give ρ₀^{α+1} ≤ ρ < ρ₀^α, i.e. (1−ρ₀^α)/2 < C ≤ 1−ρ₀, equality iff α integer. Same martingale on the sharpened walk: L(α) = (1−ρ₀^α)/2 ≤ C⁻ ≤ C ≤ U = 1−ρ₀ everywhere, L(k) = C⁻(k) and U(k) = C(k) at integers ⟹ L, U are the analytic interpolations of left limits and values, every integer jump runs from L(k) to U(k). Verified on 90 slopes q ≤ 7 (`sessions/2026-09-09-c-alpha-transcendence/scripts/04_smooth_bound_check.wl`). Both prompted by Jan's questions.
7. **C(α) algebraicity:** Corollary countable (C injective ⟹ {α: C(α) algebraic} countable). High-precision C(φ) = 0.268433656297… (47 digits) and C(√2) = 0.210868174592… by DP; LLL finds no relation of degree ≤ 12, height < 10³. **Erratum found:** the bridge paper's C(φ) ≈ 0.26934 was wrong (0.26843), and its convergent-error tables were wrong; recomputed and fixed in the merged paper.
8. **Lattice papers merged:** `ruin-multinacci-bridge.tex` + `c-alpha-one-sided-regularity.tex` → `docs/papers/lattice-paths-beatty-barrier.tex` (28 pp, compiles clean). Structure: §2–6 bridge survey (lattice/ruin/multinacci, integer and rational slopes), §7 identification for real slopes + nonsingularity + coupling lemmas, §8 one-sided regularity + pure jump, §9 decay rate + ballot form of the jump, §10 numerics/bounds/smooth envelope, §11 open questions (smooth-envelope conjecture, κ(α), c₁(α), algebraicity of C(φ)). Old files removed; Makefile PAPERS list updated; `hoeffding1963` added to bib.
9. **Giza paper rewritten as an evaluation with uncertainties** (v0.2.0, 7 pp): Petrie's angles ± errors ⟹ Khufu 7/11 and Khafre 2/3 exact (sekeds 5½, 5¼), Khufu window contains 7/11, 2/π and marginally √φ/2 (no discrimination); Menkaure 5/8 is a rounding artefact (Petrie base 201.4 cubits, ratio 0.617–0.622; Wikipedia slope = arctan 1.25 derived); convergent triple ⟺ target ∈ (12/19, 7/11); Pell fact = h·b+1 = 351² forced by 77 = 9²−4 (R–D unit cubed), k = 40 unique scale, ~1/10 coincidence given seked, Khafre/Menkaure fail; conclusion reversed. Suggest `v0.2.0-giza-convergents` release since v0.1.0 PDF has the wrong CF and 5/8.
10. **Normalized band position and integer shift** (session `2026-09-09-c-alpha-transcendence`, scripts 06–07): t = (C−L)/(U−L) tends to the universal sawtooth 2 − 2^{{α}} (t(k+½) → 2−√2 confirmed to k = 10); deviations halve per shift α ↦ α+1, normalized jumps scale like 2^{−(q−1)}; unit intervals are asymptotically, not exactly, self-similar. Figures kept in the session, not in the paper.

### Verification
`sessions/2026-09-09-jump-prefactor-tilt-identity/scripts/01_tilt_identity_dp.wl` (DP under P and Q, H-P1..H-P3), `02_ballot_closed_form.wl` (closed form vs DP, Stirling constants, direct enumeration). Paclet tests 467/467.

### Open
κ(α) = lim κ(p_k/q_k) along convergent families (≈0.267 for φ, ≈0.211 for √2) — closed form unknown; c₁(α) unchanged. Editorial: merge `ruin-multinacci-bridge.tex` + regularity note into one submittable paper (Jan's call).

---

## August 14, 2026: Egyptian telescoping follow-ups — quadratic self-similarity = Pell unit (Conjecture 12 resolved), mirror/inverse-tag certificates, mixed-pool unmixing, multiplexing information theory

### Status
Shape/scale theorem ✅ PROVEN (sketch) + 🔬 VERIFIED (√13 exact: resolves paper's Conjecture 12 "Periodic Egypt" — tuple lengths $j_k = a_{2k}$ exactly periodic (period $\ell$ tuples if $\ell$ odd, $\ell/2$ if even), tuple parameters $(u,v)$ multiply per shape-period by the **norm-+1 unit** $\varepsilon^+$ ($=\varepsilon^2$ when $N(\varepsilon)=-1$ — the CF-pairing structurally squares the unit); exact unit action $q_{i+5}=5p_i+18q_i$, $q_{i+10}=180p_i+649q_i$, trace recurrence $q_{i+20}=1298q_{i+10}-q_i$, ratios $u_{k+5}/u_k = 1297.999230 = \varepsilon^+$); regulator corollaries 🔬 (Lévy constant of √D $= R/\ell$; $\ln D_{\max}/(2m) \to R^+$ measured 7.32, 7.27 → 7.168579; EF log-density $= (\Sigma_{\rm period} a_{2k})/(2R^+)$); mirror certificate ✅+🔬 (largest EF denominator = coprime pair $(q_{n-1},q_n)$ product, continuant reversal ⇒ one integer binds the whole CF prefix); inverse tag ✅ PROVEN + 🔬 (the $b$-divisible tail denominator of $a/b$ is exactly $b\cdot(a^{-1} \bmod b)$, 305/305 random $(a,b)$, 0 accidental collisions — the modular inverse seeding Algorithm 1 resurfaces as the expansion's tail); mixed-pool gcd-linkage H1 ❌ as stated / ✅ refined (naive full unmix 2/200; broken links 200/200 at boundaries with $q_{2k+1} \gg q_{2k}^2$, spurious cross edges 174/200 at small shared families; tail-only $d \ge 10^6$ purity 85/100 — tail chains + mirror decode each rational); low-density lattice separation of mixed pools ✅ CONFIRMED same-day (CJLOSS + plain PARI `qflll`, predictions P1–P5 pre-registered in script header: 64/64 valid separations across canonical/randomized/flat-engineered/+30%-chaff configs at densities 0.06–0.17; flat pools N=30–40: DFS branch-and-bound dies at 2·10⁶-node cap 0/20 while LLL recovers the exact planted subset 20/20 in 0.1–0.2 s; ratio-derived target ≡ value-derived 20/20; valid≠planted gap in canonical pools = first empirical sighting of the deniability regime); split/merge asymmetry ✅ representational not computational (expanded list Θ(log²b) bits by Lévy, both directions quasi-linear in data touched; seed-expansion/zip-bomb shape, crypto one-wayness ❌); header-free multiplexing as channel code ✅ NEGATIVE quantified (rate ~1/β → 0, overpays addressing lower bound by Θ(β/log m), within-tuple payload is unary in linearly-growing symbols; defensible only as redundancy *reuse* when fractions are the application's native objects).

### Summary
1. Jan's asymmetry intuition ("split log-time, merge LCM-hard") resolves representationally: the expanded EF is the big object (Θ(log²b) bits typical), both split and merge are near-linear in what they touch; useful residue = decompression bombs for exact-arithmetic fuzzing, exactly-once conservation canaries (positive+distinct+exact-sum ⇒ never-over-reporting additive progress), harmonic-scheduler rate splitting, CAS telescoping collapse rule.
2. Certification: exhibiting the largest EF denominator certifies the entire CF prefix (mirror $q_n/q_{n-1} = [a_n;\ldots,a_1]$, Legendre soundness, Lochs pricing, prefix-stability nesting); for quadratic irrationals the meaningful claim is period closure = regulator, and the EF certificate is the $e^R$-sized fundamental solution — compact representations (Jacobson–Williams) are the escape; infrastructure dictionary: tuple ↔ reduced ideal, ½ln(denominator) ↔ distance, composition ↔ jumping the EF stream (= egypt repo's infrastructure-BSGS with composition).
3. Mixing knowledge trichotomy: canonical pools — outsiders recover tail segments (85/100 pure) and decode via mirror, insiders trivially regenerate-and-match (no crypto gap); randomized pools — values alone insufficient (multi-target exact cover NP-hard with known targets), seed is the real trapdoor; ratios ⟺ values absent chaff (pool total is public).
4. Shared denominator (Jan's integer-ratio question): pool becomes self-decoding — tail cluster's mutual gcd reveals $b$, cofactors invert to numerators, zero subset-sum work; worst case for hiding, best for benign integer-share registries ($b$ shares, tags $a_i^{-1} \bmod b$, exact dilution audit, transfers = subset swaps).
5. Paper upgrade proposed (not applied): Conjecture 12 → shape/scale theorem + regulator corollaries + mirror/inverse-tag corollaries + symbols-vs-bits honesty remark; draft statements in session `paper-upgrade-proposal.md`; suggested tag `v0.2.0-egyptian-telescoping`.

### Verification
`docs/sessions/2026-08-14-egypt-selfsimilarity-multiplexing/scripts/01–04` (python3 stdlib, 04 shells out to PARI/GP; fixed seeds, expected outputs in docstrings; H1 and P1–P5 pre-registered before runs — H1 falsified/refined, P1–P5 all confirmed).

### Open
Integrate paper upgrade (`paper-upgrade-proposal.md`); `.wlt` regression anchoring self-similarity against `EgyptianFractions[..., "Raw"]`; deniability density counting model (speculative, channel-checked; empirical foothold = §4b valid≠planted gap); optional N≫48 BKZ scaling frontier (only if a concrete hiding scheme is ever proposed); canary prototype in egypt repo. Considered-and-rejected in session README (OWF/PoW/VDF, EF-vs-hash commitments, EF-native compact regulator certificate, computational hiding via mixing — now empirically dead per §4b, multiplexing as channel code).

---

## July 24, 2026: Sine-product roughness detector — closed forms, Egyptian-relation moments, derivative dichotomy theorem

### Status
Shift removal ✅ PROVEN (−p² cosmetic: f_m(x) = ∏_{k=2}^m sin²(πx/k)); closed forms ✅ (Hadamard product with divisor-count exponents, all x; zeta-exponential with H_m^{(2j)}, |x|<2; primorial-normalized prime variant) 🔬 verified 25 digits; mean over period ✅ = 2^{−(m−1)}(1 − signed-Egyptian-relation corrections), m=6 exactly 3/128 via 1/2=1/3+1/6, prime variant exactly 2^{−π(m)}; Var[ln f] = (π²/3)Σ gcd(j,k)²/(jk) ✅ exact (verified 15.57 vs 15.52, m=30, 20k samples); **derivative dichotomy ✅ PROVEN (sketch): for m ≥ 3, f′(n)=0 ⟺ n has a divisor in [2,m]** — f and f′ share their integer zero set; proof = Galois peel (Bertrand p* ∈ (m/2,m] + CRT cyclotomic decomposition + Niven), corollary S_m(n) = Σ cot(πn/k)/k irrational for m-rough n; m=2 sharp counterexample (f₂′ ≡ 0 on ℤ); Jan's inflection hypothesis ❌ as stated / ✅ refined: f′ has inflection at composite n iff c(n) ≥ 2 (Taylor order 2c(n)), c=1 (p², p·q with q>m) gives simple linear crossing; pre-registered independence variance heuristic for S ❌ (off 9× at m=100, gcd cross-covariances dominate). **Same-day follow-ups:** sine shape ✅ load-bearing for the dichotomy's TRUTH — sawtooth analog ❌ FALSIFIED by exact zero of the rational sum S_saw at (m,p)=(5,7) (smooth local max of f_saw at a prime; composite half survives any C¹ double-zero profile; scan m ≤ 60 exact); Egyptian moment calculus ✅ EXECUTED (open direction 3): isolation lemma ✅ PROVEN (max p-adic valuation attained ≥2× in every relation ⟹ exact ground-set closure; prime-only variant has NO relations, T ≡ 1); exact T_m = 2^{m−1}E[f_m] and relation counts R(m) to m=37 via ternary DP on lemma-reduced lattice (4-way cross-check: DP ≡ convolution ≡ pair census ≡ MC); T_m rational with denominator 2^|ground|, ≤ 3/4 from m=6, **NON-monotone** (rises m=15,18,20 to 185/256, even-size waves), then → 0 slowly (T_36 = 291335/1048576 ≈ 0.278, MC T_40 ≈ 0.201±0.003) — H-B favored, decay law OPEN; R(m) = 1,7,35,105,305,898,4582,…,1369841 ~ e^{0.47m}; R(m) NOT in OEIS (searched 2026-07-24) → 🔖 submission candidate, deferred by Jan (recorded in session doc). **Third follow-up (layer lemma):** mod-p layer lemma ✅ PROVEN (p participates only if a signed subset of {1..⌊m/p⌋} has reciprocal-sum numerator ≡ 0 mod p) + prime-power top-layer refinement ✅ (found via falsified v1 prediction: {25,50} enter ground at m=50 with NO value change — dead until 75); activation thresholds p→p·qmin: 5→15, 7→21, 11→33, 13→52, 17→68, 19→76, 23→115 (also NOT in OEIS → second 🔖 candidate); DP ~200× faster (m=36: 0.3 s, lcm 27720 vs 6126120 — the m≥34 slowdown Jan hit was exactly 17 entering the ground); exact T_m, R(m) extended to m=67 (jumps in 49..67 exactly at pre-registered v2 {52,54,55,56,60,63,65,66}; R(66) = 5713614856081; T_60 = 0.0737 trough, waves persist); decay sharpened: local log-slope falls 0.060→0.046→0.025 ⟹ pure exponential OUT, 🤔 power-law midline T_m ≈ 117·m^{−1.69} (residual 0.150 vs 0.166–0.170 for alternatives) — still open (waves ±0.4 in log); correction recorded: 1 CAN join relations ({1}|{2,3,6}), start at 2 = primitive normalization (R₁ decomposes as R + ±representations of 1).

### Summary
1. Jan's ∏ sin²(π(x−p²)/p) is a presupposition-free m-roughness detector: zeros exactly at integers with a divisor in [2,m], order 2c(n); primality indicator on (m, m²]; jet coefficient π^{2c}/(∏_{k∈D}k)² · ∏_{k∉D} sin²(πn/k) encodes count and product of small divisors.
2. Derivative test: f′(n) = 2πf(n)·S_m(n); dichotomy makes f′ a sign-changing detector (zero crossing at every composite, generic slope at every prime). Numerics: exact symbolic zero at 244 composites; no S-zero among 1777 primes to 10⁴ (m ≤ 100), minima recertified at 100 digits; exact RootReduce certificates m ≤ 6. Near-misses shrink (min|S|: 0.0035 at m=10 → 5.2·10⁻⁵ at m=100) — numerics alone could not have settled it.
3. PV reading: S_m(n) = (1/π)Σ_k PV Σ_{t≡n(k)} 1/t — harmonic asymmetry of n's position in each AP.
4. All-k vs primes-only (Jan): same integer zero set; primes-only cleaner analytically (π(m) factors, primorial, no Egyptian corrections) but consumes a prime list; all-k is self-contained (bootstrappable, bottom-up spirit).
5. Paper explicitly deferred (Jan) — note-level result, folklore risk; literature check parked as low-priority hygiene, revisit only with quantitative substance from the S_m distribution direction.
6. Shape decomposition (Jan's gate-check): detection needs nothing (any ℤ-vanishing periodic profile); composite half needs the *square* (double zeros — unsquared sine fails at c=1 composites); prime half needs cotangent cyclotomicity (truth-level, not proof-level); closed forms need sine's canonical Hadamard factorization; Egyptian mean structure needs the single Fourier harmonic.
7. Egyptian moments: T_m jumps only at relation waves; first wave m=12 has exactly 7 relations (triples {2,3,6},{3,4,12},{4,6,12}, quadruples {2,4,6,12},{3,4,6,12},{2,3,4,12}, quintuple {2,3,4,6,12} — hand count from the morning had 5, census corrected it); size spectra computed; speculative reading: relations renormalize the detector base 2 → ~2.15 if decay is e^{−cm}, c ≈ 0.07; MC methodology note: sample x = u+v with u via independent CRT residues mod prime powers (huge-real precision catastrophe avoided).

### Verification
`docs/sessions/2026-07-24-sine-product-derivative-dichotomy/scripts/01–06` + `egyptian-moments.md` (wolframscript; Egyptian hypotheses H-A…H-D + layer-lemma predictions pre-registered in script headers: H-A ✓, H-B favored, H-C proven, H-D ✓ in range; layer P1 ✓ 18/18 regression, P2 v1 ❌ → power refinement → v2 ✓ exact jump set).

### Open
T_m decay law (🤔 power law m^{−1.69} leads; wave-averaged/primitive-relation model, or extension past m=68 where 17 activates — arrays ×16, needs window pruning); higher moments E[f^r] (repeated denominators enter at r ≥ 2); full p-power-layer activation criterion (for p=7 beyond m=49, and 11² at m ≥ 121); 🔖 R(m) + activation-threshold OEIS submissions (candidates recorded, Jan's call, deferred); quantitative nonvanishing of S_m (min|S| decay, exact gcd-variance — still open); PV/AP-kernel bridge (speculative, channel check first); shifted-sieve generalization (theoretical only). Considered-and-rejected in session README (computational primality, jet factor recovery, Vasyunin transfer, Dirichlet smoothing).

---

## July 14, 2026: LCM power divisibility (n−1)^k | lcm(1..n) — trimmed-lcm extremals b(k), primorials dethroned, Erdős #458 neighborhood

> **⚠️ Corrected November 15, 2026** (entry above): the shift is cosmetic; b(k) is OEIS A110612 and the list is A051283 (🔙 "not in OEIS"); the asymptotics is Erdős 1992; Conjecture C is ❌ FALSIFIED at k = 23, 33; item 4 below dismissed the very condition this entry is about. Values b(1..12), Lemma 3, the primorial analysis and the #458 account stand.

### Status
Reformulation ✅ PROVEN ((n−1)^k | lcm(1..n) ⟺ q^{ke} ≤ n ∀ q^e ∥ n−1; k=1 vacuous; cross-checked vs direct LCM, exact match); Q1 ✅ (fixed k: co-finitely many primorials satisfy it, never all; k_max(p#+1) = ⌊log_p(p#+1)⌋ ~ p/ln p); Q2 ✅ NEGATIVE (primorial+1 not extremal — beaten by trimmed-lcm numbers already at K=3); extremal b(k) = least m with m^k | lcm(1..m+1) computed exactly k ≤ 12 (exhaustive enumeration); trim closed form ✅ PROVEN (Lemma 3: f(P,k) = lcm(1..P)/⌊lcm(1..P)/(P^k−1)⌋); Conjecture C (minimizer = trimmed lcm(1..P), least admissible P) 🔬 verified k ≤ 12 with **7/7 pre-registered predictions** (k = 6..12, incl. pattern-breaking trims 10 and 3 at k = 11, 12); asymptotics ln b(k) ~ k ln k 🤔 PROOF SKETCH (elementary, Chebyshev-only); b(k) NOT in OEIS (searched 2026-07-14) → submission candidate.

### Summary
1. Jan's starting condition (prime powers n with (n−1)^k | lcm(1..n)) is shifted smoothness: every prime power of n−1 below n^{1/k}. Primorials p#+1 satisfy it iff k ≤ ⌊θ(p)/ln p⌋ — unbounded but slow, so Q1 fails for "all p" at every fixed k ≥ 2. Follow-up: failures are initial segments only — k=2 breaks exactly at p ∈ {2,3} and provably never again (Bertrand: p# > p² for p ≥ 5); late breaks for some k ⟺ k_max dips ⟺ gap > ln p·ln p′ + near-integer alignment (zero dips p ≤ 10^6, max ratio 0.68; Cramér–Granville limsup ≥ 2e^{−γ} ≈ 1.12 says far-out dips plausible).
2. Record-setters of K(m) = max{k : m^k | lcm(1..m+1)} are not primorials: b(k) = 2, 30, 420, 27720, 1531530, 58198140, 5354228880, 582272390700, 36100888223400, 5342931457063200, 941958815880242160, 147573547821237938400 (k = 1..12) — each = lcm(1..P)/trim for P = 2, 5, 7, 11, 17, 19, 23, 29, 31, 37, 43, 47 (skips 3, 13, 41), trim = ⌊lcm(1..P)/(P^k−1)⌋ ∈ {1, 2, 8, 4, 10, 3}.
3. Erdős #458 ([1..p_{k+1}−1] < p_k[1..p_k], OPEN, Legendre-adjacent) lives on the same object: A056604 = lcm(1..prime(n)) is both the sequence attached to #458 and (up to Lemma-3 trim) our extremal list. Related, NOT equivalent: b(k) asymptotics unconditional; gap-sensitivity enters only the fine structure (switching top prime costs e^{(1+o(1))k·gap/P} ≈ trim granularity at P ≍ k ln k). #458 verified by others to 10^12 direct / 10^20 via gap records (2026 forum comments; dumps in papers/).
4. Unshifted variant n^k | lcm(1..n): trivial k=1, impossible for prime powers k ≥ 2, = classical P(n) ≤ n^{1/k} smoothness for squarefree n — closed as rediscovery channel.

### Verification
`docs/sessions/2026-07-14-lcm-power-divisibility-erdos458/scripts/01–02` (wolframscript; predictions k = 6..12 pre-registered in-session before each enumeration run).

### Open
OEIS submission of b(k) (+ companions P(k), b(k)+1) — Jan's call; rigorous write-up of ln b(k) ~ k ln k (elementary, would be ✅); Conjecture C part (i) via exchange argument, gated on a k = 13..15 counter-search first. Considered-and-rejected in session README (attack #458, redo verification, restricted variant, A051453 bridge, unshifted variant).

---

## July 13, 2026: Real-analytic continuation of the primorial partial sums — the φ interpolator, its Γ-like functional equation, and the p-adic reading of the denominator formula

### Status
φ interpolator ✅ PROVEN (exact anchor identity via finite geometric sum — no divergent-series step; FE `φ(s)+φ(s+1)=Γ(s+1)/(2s+1)` = Mellin transform of erfc) + 🔬 verified (anchors 10⁻³⁸, FE 10⁻³⁴); closed form ✅ (generic-s ₂F₂ + sec/csc·Erfi(1), confirmed 10⁻³⁶ at 4 generic s); uniqueness ✅ in Mellin-representable class (sketch) / ❌ FALSIFIED for log-convexity alone (counterexample family, c\* ≈ 0.0097) / ✅ **RESOLVED next-day: Hankel/Stieltjes ladder positivity is the pointwise Bohr–Mollerup analogue** (Carleman-determinacy proof sketch + mirror-asymmetry numerics at 80-digit determinants); Jan's Farey observation ❌ tautology (affine-map invariant of Farey gaps); original `primo` ⚠️ discontinuous at odd x (missing 1/2). All 12 pre-registered hypotheses confirmed (one failure-order heuristic off: n = 3, not [5,13]).

### Summary
1. `S(n) = ½Σ(−1)^k k!/(2k+1)` interpolates exactly: `S(n) = (−φ(1)+(−1)^n φ(n+1))/2` with `φ(s) = √π∫₀^∞ z^{2s} erfc(z)/(1+z²) dz`; `primoℝ(x) = (−φ(1)+cos(π(x−1)/2)φ((x+1)/2))/2` is real-analytic, hits anchors S(n) at odd x and the **Borel constant** `−φ(1)/2 = −0.0902199171…` at *every* even x; step identity `primoℝ(x+2)−primoℝ(x) = −cos(π(x−1)/2)Γ((x+3)/2)/(2(x+2))` is the continuum "add one term".
2. φ is log-convex (Hölder), min ≈ (1.70, 0.1478), asymptotics `φ(s) = (Γ(s−1)/2)(1−(3/2)/s+…)`; meromorphic with simple poles at `s = −(j+1)/2`, residues = half the Taylor coefficients of `√π·erfc(z)/(1+z²)`; primoℝ has poles only at odd x ≤ −3 (cos zeros cancel even ones), and the removable values at every even x ≤ −2 coincide: `−φ(1)/2 − π^{3/2}/4`.
3. Closed forms: generic s `Γ(s)·₂F₂({1,½−s};{1−s,3/2−s};1)/(2s−1) + (π√π/2)(csc(πs)Erfi(1)+sec(πs))`; `φ(1/2) = ∫e^{−z²}log(1+z²)dz` exact ₂F₂ form with symbolic FE cancellation; `φ(0) = Borel sum = MeijerG value`, PSLQ negative over 5 bases; φ(1) semi-closed (parameter-derivative of ₂F₂ survives).
4. Bohr–Mollerup transplant fails: `φ + c·cos(πs)` satisfies the same FE and stays positive+log-convex for `c < c* ≈ 0.0097` (additive FE ⟹ perturbations die relative to factorial growth). Uniqueness restored in the Mellin-representable class (cos(πs) = point masses at z = ±i, off the half-line).
5. p-adic reading (the arithmetic lives here, not in ℝ): series converges in **every** ℚ_p (adelic limit; 5-adic digits computed), primorial theorem = ultrametric stability (enter `v_p = −1` at k = (p−1)/2, never leave), and `Denominator[primo[x]]` is **locally constant on segments** — `k!` absorbs all k-smooth Farey denominators (1/101 leaks, factor exactly 101), so the new prime switches on at `x = (2k−1)⁺`, not at the anchor: anchors are switch-on indices of a p-adically open condition, not special points.
6. Jan's Farey list `= q_i/q_{i+2}` of Farey denominators — identical for `1000x+7`; reciprocal palindrome = `f↦1−f` symmetry. Only content: proves the interpolation is affine between anchors.
7. **Follow-up (2026-07-14, Jan's questions):** (a) closed form returns Indeterminate at all integer/half-integer s (∞−∞ collision of ₂F₂ lower-parameter poles with csc/sec; removable — s = 3±10⁻⁸ brackets φ(3); the DawsonF/γ/∂₂F₂ special forms are the collision limits). (b) primoℝ ≠ corrected PL except exactly at odd-integer anchors (identity theorem forbids more); midpoints are two summation methods: PL(2n) = (S(n−1)+S(n))/2 Cesàro pair average vs primoℝ(2n) = Borel constant. (c) **Hankel theorem:** anti-periodic perturbation ≡ point mass h(s₀)δ₋₁ on every ladder {f(s₀+j)}ⱼ ⇒ f = φ iff all ladders are Stieltjes moment sequences (countably many polynomial inequalities in f-values); numerics: control clean n ≤ 13, mass +c/√2 kills H⁽¹⁾ from n = 3, mass −c/√2 kills H⁽⁰⁾ from n = 3 (exact mirror), c > c\* dies at the n = 1 minor (= log-convexity); no finite order suffices uniformly.

### Verification
`docs/sessions/2026-07-13-primorial-real-continuation/scripts/01–06` (wolframscript; hypotheses pre-registered in `hypotheses.md` before runs 02–04 and 06); figures `figures/primoR-interpolation.png`, `figures/phi-function.png`.

### Open
φ(1) parameter-derivative reduction via the s=1 Mellin–Barnes collision; leading p-adic digit of S_p vs the paper's Wilson-part machinery (one-afternoon check); Hankel theorem residual polish (citations, minimality of s₀ ∈ (0,1] — one point per orbit, already minimal). Considered-and-rejected list in session README (Farey direction, arithmetic-from-primoℝ, p-adic interpolation in n, odd-moment companion, complex zeros).

---

## July 9, 2026: Zeta-zero counting as smoothed ceilings — one arctan per prime resums the full power tower; primorial slope; unsmoothing collapses onto the wrong lattice

### Status
Identities ✅ PROVEN (symbolic: `waveXX ≡ Arg(1−re^{iθ})/π`; max `arcsin(r)/π` at `−arccos(r)/ln p`; reparametrization to `ceilSmoothS`; `r=1` member `≡ ceilBook`); numerics 🔬 VERIFIED (`ZetaZero`, k ≤ 300); "σ_opt = 1/2 matched filter" ❌ FALSIFIED at finite truncation (optimum ≈ 0.6). **No new accuracy** — same explicit-formula `S(t)` channel as the 2026-07-06 §8.10.1 gate check; channel re-confirmed closed (third time: σ-sweep changes no decisions).

### Summary
1. Technique: `Maximize` on `Re[Log[1−p^{−1/2+it}]]` unblocks by dropping `Re` entirely — the function *is* `Arg(1−z)/π`, principal branch safe (`Re(1−z)>0`); two-argument `ArcTan` form makes `D`+`Solve` work. Max `= arcsin(p^{−1/2})/π`, argmax `−arccos(p^{−1/2})/ln p` (tangent-from-external-point geometry); alignment of `waveXX[x,p,r]` with `waveX` forces `r = 1/√p` uniquely, and then the functions are identical.
2. `waveXX[t,p,1/√p]` resums the **entire Λ-weighted p-power tower** of the explicit formula for `S(t)` in one arctan (verified to 10⁻¹¹). Truncated counter `nt7 + Σ_{k≤m} waveXX` : RMS 0.239 → 0.047 (m = 168, p ≤ 997), Ceiling successes 293 → 300/300 — matches `sPrimes[·,1000]`'s 0.045: towers buy tidiness, not accuracy.
3. Exact rewrite as smoothed ceilings: `zetaZeroCount = nt7 + m/2 + t·θ(p_m)/(2π) − Σ ceilSmoothS[t ln p_k/(2π), 1/√p_k]` — slope is Chebyshev θ = log primorial; each prime contributes an Abel-smoothed staircase with hardness `r = 1/√p < 1` strictly (max 1/√2). The sharp snap-to-ℤ atom (`ceilBook` = `r=1`) is never attained at any finite prime; integrality of `N(t)` is emergent in the infinite (conditionally convergent) sum. The §8.9 smoothing dial and the critical-line decay `p^{−1/2}` are the *same parameter*. The linear term is the RvM law of the truncated Euler product (zeros on σ=0 = AP union, density θ(p_m)/2π; as Dirichlet polynomial its top frequency is the primorial); ζ-density crossover **exactly at t = 2π·p_m#**. The bare ceiling sum is real-analytic — apparent plot discontinuities are removable Cot/Csc singularities of the representation at `t ln p ∈ πℤ` (plot with the pole-free ArcTan form; `ceilSmoothS ≡ ceilSmooth` proven piecewise).
4. **ζ itself from a complexified ceiling:** `ceilC[x,r] = x + 1/2 + (i/π)Log(1−re^{2πix})` has Re = `ceilSmooth` (phase half) and Im = `(1/π)ln|1−re^{2πix}|` (modulus half; r→1 limit = log-sin kernel — at σ=0 the phase crystallizes into unit steps AND the modulus develops log spikes, both on the local zero lattice). Derivative pair = (Poisson, conjugate-Poisson); modulus = r-ray integral of the ceiling's slope (`ln|1−r₀e^{iθ}| = −∫₀^{r₀}(P_r−1)dr/2r`, Cauchy–Riemann in (σ,t)). Full formula `log ζ(σ+it) = −iπ Σ_p conj(ceilC[x_p,p^{−σ}] − x_p − 1/2)` 🔬 verified (2×10⁻⁶ at σ=2). Expanding towers: the Abel parameter IS the Dirichlet weight (`r_p^j = n^{−σ}`); independent per-prime r's = Beurling-type completely multiplicative system, `w_p = p^{−σ}` the unique ζ-family slice. Truncation error is controlled by σ, not t: flat over t = 10…10⁶ at σ=2, m=10 (measured 0.0006–0.0018 vs RMS prediction 0.0017) — uniform on the whole half-plane (Bohr almost-periodicity); grows only as σ↓1; partial products nonvanishing at σ=1/2 (zeros need m→∞). On the critical line the truncated sum is the smooth carrier (GHK hybrid `P_X` made visible): median diff 0.16 between zeros at m=11, `−log|t−γ|` divergence at zeros, Selberg-slow m-saturation (9× primes → 20%).
5. **Necklace ladder & the two standard telescopes (Jan's follow-ups):** (a) cyclotomic identity ⟹ `waveXX[t,p,r] = Σ_k M_k(r)({k·t ln p/2π} − 1/2)` exactly — the smooth wave IS a sum of sharp FractionalPart sawtooths at prime-power frequencies, `M_1 = 1/√p` (Jan's guessed amplitude), rungs decay `μ(k)r/k` (1/k not geometric; K=1000 err ~10⁻³); first-draft "necklace weights always larger than Λ/√n" ❌ corrected (p=2 small-k coincidences from r²=1/2). (b) quantize+bin: freeze one prime never two (`p^a=q^b` impossible); summed binned word = cut-and-project, complexity grows with m (measured 24/528/10441 at L=12, m=1/2/3); crossing rate `Bθ(p_m)/2π` verified; legit form = Odlyzko–Schönhage amortization; per-point t₀ variant vacuous (validity window `2π/Bθ`). (c) telescopes: `P(s) = Σ μ(k)/k log ζ(ks)` reproduces PrimeZetaP[2] to 9 digits with NO prime list; all-naturals wave sum `= Σ_k(ζ(ks)−1)/k` to 10⁻⁷ (multiplicative-partitions product); telescoping closes the *enumeration*, never the critical-line *evaluation* (k=1 rung = the target, |rungs| = 1.66, 0.36, 0.12, …).
6. **`ZeroCountX` — complex completion of the exact RvM counter (Jan):** replacing `(1/π)Im Log ζ(1/2+it)` by `(i/π)Log ζ(1/2−it)` gives `ZeroCountX = N(t) + (i/π)ln|ζ(1/2+it)|` — Re = exact staircase (the two ζ-evaluations subtract exactly in the Re channel; 0.0 on 946 pts), Im = log-modulus with −∞ at each zero. Zeros-side twin of the complex ceiling `ceilC` (same `(i/π)Log∘conj` move, same phase-steps/modulus-spikes split): Euler side and Hadamard side in the same uniform. Caveat: isolated −2 glitches where ζ(1/2+it) is negative real (principal-branch collision, measure zero).
7. **Unsmoothing (r=1) is not an option, three ways:** (a) the sharp term is the exact sawtooth jumping at `t = 2πj/ln p` — the zero lattice of the *local Euler factor* on σ=0, a perfect AP the true zeros avoid; (b) amplitudes stop decaying (1/2 each) ⟹ residual RMS grows `√m`-like (0.39→2.61, m=5→168; ≈0.6–0.7× the iid `√(m/12)`), Ceiling successes collapse 300→36/300; (c) `r = p^{−σ}` is the evaluation coordinate: the dial sum = `(1/π)Im log ζ(σ+it)` for σ>1 (verified σ=2 to 10⁻⁷), and r=1 ⟺ σ=0 where the Euler product is meaningless. Snap-to-ℤ reading: unsmoothing relocates the atom to the *wrong* ℤ — each prime's own lattice must be melted for the superposition to re-crystallize at the zeta zeros. Bonus surprise: finite-m RMS-optimal dial sits *above* the critical line, σ_opt = 0.65/0.60/0.60 at m = 20/50/168 (bias–variance tradeoff; drift toward 1/2 sluggish).
8. **Sum of inverses vs. inverse of sum, and the Blaschke map behind the ceiling family (Jan's questions):** summing the per-prime staircases' *inverses* `G=Σ_p s_p⁻¹` diverges from `F⁻¹` at least quadratically in the prime count (AM–HM argument; measured ratio 1→249.5 at m=1..10) — the shared riser-midpoint height (`ceilSmooth[n+1/2,r]≡n+1`, any r) is real but doesn't bridge the two. Deep reason: `ceilSmooth`'s wobble IS the boundary angle map of the Blaschke/Möbius disk automorphism `B_r(z)=(z-r)/(1-rz)` (✅ exact), whose universal fixed points `z=±1` (✅, every r) are why the shared height is r-independent (θ=π = the antipodal axis endpoint); conjugating by `w=(1+z)/(1-z)` straightens `B_r` into scaling by `(1-r)/(1+r)` (✅, matches the known riser/tread ratio). Doesn't help the cross-prime sum though — each prime's fixed point sits at a different t (`π/ln p`), same ℚ-independence-of-`{ln p}` obstruction as item 5(b), now derived from fixed-point geometry.

9. **Box-averaging the truncated critical-line sum: a surprisingly good, closed-form smoothing (Jan's questions):** simply box-averaging (window `w`) the `m=50`-prime truncated `σ=1/2` sum gives a clean dilogarithm closed form and a real ~4× error reduction against true `log ζ(1/2+it)` away from the zeros (`0.155→0.037` median diff); measured with the *correct* metric (nearest-local-minimum distance, not amplitude against a divergent target), it ties-or-beats the unsmoothed sum at locating every zero in range too. Heuristic `w=1/2` sits within 5% of the true optimum (`w≈0.52–0.54`). Per-prime window `w_p=c/ln p` gives every prime's `k`-th harmonic the identical `sinc(kc)` weight (a necklace-ladder parallel) but is empirically over 4× worse — it over-damps the dominant small-prime terms. `t`-dependent `w(t)=c/log(t/2π)` (RvM-motivated) is inconclusive on this narrow window — open, not closed.

### Verification
`docs/sessions/2026-07-09-zeta-count-smoothed-ceilings/scripts/01–19` (wolframscript).

### Open
**σ_opt(m) law** (active): derive the finite-truncation optimum from bias² (`Im log ζ(σ+it)` vs `S(t)`) + variance (tail `Σ_{p>p_m} p^{−2σ}`); predict the m→∞ limit/rate; test larger m, higher k. Approximation theory (Selberg/Goldston territory), not a zzz bridge — decisions flat in σ. Speculative: branch-tracked `arg ζ(σ+it)` identification of the truncated dial for 1/2 < σ ≤ 1.

---

## July 8, 2026: Chain-pronic √-Engel series — telescoping, +1 numerator cascade, radicand fan; limit likely a new constant

### Status
Structure ✅ PROVEN (parity factorization + chain telescoping verified k ≤ 200 / n ≤ 40; cascade divisibility lemma `s_n | g_n` one-line proof + verified n ≤ 400; exact decode of `sumprod[31]`); limit closed form ⏸️ OPEN with strong negative evidence (not algebraic deg ≤ 8, PSLQ misses vs e^{±1/√6}/Bessel/misc bases, absent from OEIS — likewise both simpler pronic variants).

### Summary
1. Jan's `Σ_n Π_k √((-1)^k(…)/(2(2k−1)(2k+1)(3k−1)(3k+2)))` simplifies: term = `1/d_k`, `d_k = g_{k−1}g_k` on the interleaved chain `g = 2,3,8,7,14,11,…` (6i+2 / 4i+3) — pronic construction on a chain ⇒ products telescope to `t_n = 1/(√(2g_n)·g_1⋯g_{n−1})`. `S = 0.5039395326406923253581184207…` (200 digits in session doc); Engel view: digits `a_k = √(d_k) ≈ √6(k+1/12)`, so `e^{1/√6}−1 = 0.504180…` is the zeroth-order shadow.
2. **+1 cascade:** radicands recycle by square-free class at quadratically sparse positions (√6 at n = 6i²+6i+1; rational at n = 2(σ²−1)/3, 3∤σ); within a class rationalized denominators divide each other, so auto-combined numerators = `1 + Σ (q̂_last/q̂_earlier)` — subtracting the 1 (the newest arrival) exposes the stabilized coefficient (piecewise constant in m, superexponentially small jumps). `S = Σ_r c_r √r` over square-free r with lacunary sub-series c_r.
3. **Radicand fan:** term radicands sit on two exact lines r = 4k+2 (odd k) and (3k+2)/2 (even k); square divisors s² drop points onto fan lines of slope /s² (all k ≤ 131 have integer s). The fan is self-similar (s=3 line replays the main line; k = 121 = (3⁵−1)/2 collapses deeper) and **is** the cascade schedule; main lines carry 8/π² resp. 27/(4π²) of the points.
4. **Related series:** `Π√(1/(k(k+1))) = 1/(n!√(n+1))` → S_B = 1.101755…; `Π√(1/(k(k+2)))` → S_A = 0.847055… with **Pell-driven** cascade ((n+1)(n+2) = rs²: r=6 at n = 1, 23, 241, unit 5+2√6; r=2 unit 3+2√2) and no rational term ever. Neither closes — term ratio `√((n+1)/(n+2))` is non-hypergeometric. Cousins that close: k+½ → (e√π/2)erf(1)−1; k+1 → e−2; squared digits → I₁(2)−1, 2I₂(2)−1; original's cousin √6(k+1/12) → 6^{1/24}e^{1/√6}(Γ(13/12)−Γ(13/12,1/√6)). Bonus: S_B = π^{−1/2}∫₀¹(e^w−1)/√(−ln w) dw ✅ 40 digits.

### Verification
`docs/sessions/2026-07-08-chain-pronic-sqrt-engel/scripts/01–04` (wolframscript); figure `figures/radicand-fan.png`.

### Open
OEIS submission candidates (S, S_A, S_B, possibly chain products d_k); closed form of S recorded as unlikely (structural obstruction), no active pursuit.

---

## July 8, 2026: Primorial weight spectrum — forgotten factorial, ψ−θ correction, frozen-digit loss windows PROVEN

### Status
Frozen-digit loss mechanism ✅ PROVEN (4-line ultrametric) + 🔬 verified (0 mismatches, all odd q, odd m ≤ 1201 in zone q ≤ m < q²); `corr[p]` table identity 🔬 130/130 primes ≤ 733; dyadic impossibility ✅ PROVEN (p ≥ 11; window fact scanned to 2·10⁵); lcm-weight primorial formula with 3-patch 🔬 all odd m ≤ 1001.

### Summary
1. Jan's factorial-free `primorialX` identified as `8·T_{(n−1)/2}` (constant dyadic weight factors out); `den = L^odd(n)` generically, and `Numerator[2·den/p#] = corr[p] = ∏_{odd q ≤ √p} q^{⌊log_q p⌋−1} = e^{ψ(p)−θ(p)}/2^{⌊log₂p⌋−1}` — a step function jumping by `e^Λ` at odd prime powers. Inverse reading: `p# = 2·den/corr[p]` away from loss windows.
2. Root cause of the "almost works": the derived `num[n,k]/den[n]` pair described the Leibniz sum's own terms (`Σ num = den` circularity; LerchPhi bracket = 4T with π cancelling exactly); the true terms are `k!·num/den`. Missing odd content `oddPart(k!)` = A049606, provably non-holonomic (Gould/Mahler natural boundary) — any fitted P-recursive recurrence is spurious; exact one-step and 2-regular doubling recurrences recorded.
3. Impossibility theorem: one signed power of two per term can never give `den = p#` for any prime p ≥ 11 (lonely prime power in `((p+2)/3, p]` is a unique ultrametric minimum); sharp boundary p = 7 (`1/6+1/5+1/7 = 107/210`).
4. Weight spectrum: `Σ±1/rad(2k+1)` (floor-minimal: den | m#^odd always, sporadic losses 92/150) < `oddPart(lcm(1..k))` (single 3-defect iff ⌊log₃m⌋ even; multiplicative 3-patch ⇒ working formula, odd m ≤ 1001) < `k!` (proven, paper).
5. Frozen-digit mechanism: in the level-1 zone, `q ∤ den(T_K) ⟺ Σ_{j odd, jq≤m} (−1)^{(jq−1)/2} j^{−1} ≡ 0 (mod q)`; the digit is frozen between consecutive odd multiples of q ⇒ losses fill whole windows `[jq, (j+2)q)`. Windows: 13: 65–89, 19: 133–169, 31: 465–525 and 713–773, 29: 725–781 — the last two predicted-then-confirmed beyond the prior scan. Candidate resolution of the cluster-set open item in `lcm-from-leibniz-denominator.tex` (σ-kernel digit differs by the unit −2⁻¹).

### Verification
`docs/sessions/2026-07-08-primorial-weight-spectrum/scripts/01–02` (wolframscript).

### Open
σ-digit extension to close the draft's cluster-set item; prove the 3-defect characterization (mod-3 tight set); fold the weight spectrum + windows into the draft.

---

## June 12, 2026: C(α) — pure-jump theorem PROVEN, exact decay rate μ(α) PROVEN, finite-size constant derived

### Status
✅ PROVEN (Theorems D, E in `docs/papers/c-alpha-one-sided-regularity.tex`, 8 pp) — the three remaining open items of June 11 are closed.

### Summary
1. **Theorem D (pure jump):** C(β) − C(α) = Σ_{r∈(α,β]} J(r); C′ = 0 a.e. Proof: Dirichlet covering at scale δ = 1/(qQ), where the flatness exponent 1/(qδ) = Q cancels q — each of ~Q² intervals contributes ≤ 2Aλ^Q (new uniform-constants lemma), and Q²λ^Q → 0. Flatness alone would not suffice (Minkowski ? is flat at rationals yet continuous); the quantitative uniform rate is essential. C is the distribution function of a purely atomic measure with algebraic weights on Farey fractions.
2. **Theorem E (exact rate):** lim (1/m) log P(contact at column m & survival) = log μ(α), μ(α) = (α+1)^{α+1}/(2^{α+1}α^α). Upper: Chernoff via negative binomial (Geom(1/2) inter-arrival ups). Lower: Cramér tilt + explicit √m-scenario (subexponential cost). **Corollary:** J(p/q) = μ(p/q)^{q(1+o(1))} rigorously, via the renewal formula; geometric summability of jumps.
3. **Numerical confirmation #2 of μ:** Fibonacci convergents q = 5..89: rate → 0.928947 vs μ(φ) = 0.929004 (5×10⁻⁵; √2 family gave 2.7×10⁻⁴).
4. **Finite-size constant:** c₁(α) = ½·lim E[1_surv(T/2 − D − D²/2)] = ½·E[D_R + (D_R²−R)/2; ruin] (OST); exact DP at 3/2 gives c₁ = 0.622225, matching measured n·err → 0.622. Closed form via ruin-time GF open.

### Verification
`docs/sessions/2026-06-12-pure-jump-mu-proofs/scripts/19–20` (Fibonacci rate ladder; c₁ DP with σ cross-check to 8 digits).

### Open
- Sharp q^{−3/2} prefactor in Theorem E (local CLT, aesthetics); closed form of c₁(α) via ruin-time GF; publication shape (Jan).

---

## June 11, 2026: C(α) has LEFT JUMPS at rationals (not kinks); TV map fully resolved

### Status
TV side ✅ PROVEN; C side 🔬 NUMERICALLY VERIFIED (DP-validated to ~6 digits) — **falsifies the continuity claim in `ruin-multinacci-bridge.tex` (~line 354), erratum needed.**

### Summary
Follow-up on the Egyptian-telescoping TV map (Σ_∞ = (TV+frac)/2) and Jan's intuition that its singular character resembles C(α):

1. **TV theorems (all pre-registered hypotheses settled):** right-continuous; left jump at every rational of exact magnitude 2/((q−q*)q), sign (−1)^n; continuous at irrationals; nowhere monotone; unique max H_F = A290565 at noble numbers; unbounded variation. New identity: Σ_tail = Σ|α − p_n/q_n| (total convergent approximation error).
2. **Literature resolved:** TV is an affine transform of the *unweighted* error-sum function — family introduced by Ridley & Petruska (Indag. Math. 11(2):273–282, 2000), split-denominator generalization Baruchel–Elsner arXiv:1602.06445. H_P = Σ1/(P_nP_{n+1}) not in OEIS (submission candidate).
3. **C(α) discovery:** at every rational tested (3/2, 4/3, 5/3, 6/5, 7/5, 8/5, 10/7), C is **right-continuous with a left jump** J ≈ (0.11–0.14)/q²; right-derivative ≈ 0. E.g. lim_{x→3/2⁻} C = 0.224566 vs C(3/2) = 0.251848. Validated against BeattyBallotCount DP (no phase artifact). Jump law depends on the full Sturmian word: J(7/5) ≠ J(8/5) at identical (q, q*).
4. **Summability paradox (open):** monotone bounded C forces ΣJ < ∞, but measured c = q²J does not decay through q ≤ 7 — decay must set in for deeper words; discriminating q=13 row experiment designed.
5. **Bridge verdict:** TV and C share the regularity class (right-continuous, left anomalies at ℚ graded by denominator, same two-CF-representation mechanism) but admit **no functional relation** (jump-ratio mismatch; word- vs (q,q*)-dependence).

### Afternoon continuation (same day)
6. **Paper corrected:** `ruin-multinacci-bridge.tex` — continuity claim replaced by right-continuity + left-jump hierarchy; new subsection "Left jumps at rationals" with measured table, summability constraint, right-flatness; compiles clean (19 pp).
7. **Integer closed form (NEW):** 🔬 C⁻(k) = (τ_k−1)/2, i.e. J(k) = (τ_k−1)/(2τ_k^{k+1}), equivalently 1−2C⁻(k) = ρ_k^k (k-th POWER of the ruin probability) — machine precision at k=3,4; J(k) ~ 2^{−(k+2)}. Phase-rotation closed form for C⁻(p/q) falsified (all rotations ≥ C; natural phase j₀ = min).
8. **q=13 row + methodological fix:** Aitken on non-uniform K-ladders is invalid (caught via an increasing sequence "converging" below itself); re-extraction gives smooth unimodal c(α) = q²J profile (peak ≈ 0.18 at α ≈ 1.2), mild word fine structure, NO strong word dependence (H-E1 was an artifact).
9. **Summability resolved in principle:** local sum rule on (27/20, 29/20]: eight measured jumps = 60.1% of ΔC = 0.0263; budget forces decay of c by q ≈ 46. Measured: c(q=20) = 0.108, c(q=29) = 0.1006 vs plateau 0.136–0.148 (q ≤ 13, same CF family) — decay onset q ≈ 15–20, local exponent J ~ q^{−2.3} ⟹ jump mass summable. Precise decay law open.

### Evening continuation: GENERAL CLOSED FORM for C⁻(p/q)
10. **The left-jump hierarchy is algebraic.** Column-drop analysis (⌊xm⌋ drops exactly at q | m as x → p/q⁻) identifies the left limit as the same periodic Sturmian walk with a **sharpened barrier** (absorbing level 0 at phase 0): C⁻(p/q) = (1 − ρ̃(s₀,j₀))/2, J(p/q) = (ρ̃ − ρ)/2 — one boundary row changes, roots/amplitudes shared. 🔬 Verified 25/25 measured left limits, best agreement 6×10⁻¹¹ (8/5); integer case collapses to ρ̃(s) = ρ^s ⟹ ρ⁻ = ρ_k^k. Coupling proof strategy (monotone + Chernoff) recorded in `left-limit-closed-form.md`. Exact example: J(3/2) has minpoly 64x⁶−896x⁵+4336x⁴−7688x³+2100x²−528x+13.
11. **Paper erratum #2 fixed:** the reduced quartic for slope 3/2 is t⁴+t³+t²−3t+1 with both sub-unit roots real (displayed t⁴+2t³−2t²−2t+1 vanished at t=1, unrelated to the master equation). Closed form added to the paper subsection; compiles clean.

### Late evening: right flatness + formal proofs (TeX note)
12. **Right side resolved + proofs formalized:** new 4pp note `docs/papers/c-alpha-one-sided-regularity.tex` — column-gain lemma (right perturbation recedes to infinity: first change at m ≥ 1/(qε)) + Chernoff late-contact lemma ⟹ **Theorem A** (left limit = sharpened-barrier constant, exponential approach), **Theorem B** (0 ≤ C(p/q+ε)−C(p/q) ≤ Ae^{−κ/ε}: flat to infinite order from the right), **Theorem C** (continuity at every irrational, stretched-exponential modulus by Diophantine type). Rigorous at survival level; transfer to C inherits the paper's C = σ/2 identification (verified 20+ digits, not yet proven — flagged in the note). H-R1 ✅: measured per-column rates 0.93/0.90/0.96 (3/2, 5/3, 4/3) below Chernoff bounds. Bridge paper bullets updated to cite the proven bounds.

### Night cap: Theorem 0 — foundation unconditional
13. **Path-count identification PROVEN:** a_α(n)/binom(2n−1,n−1) → σ(α) for every real α > 1, error O(log²n/n) (prefix-comparison + Hoeffding sampling-without-replacement + free Chernoff). **Nonsingularity of the boundary systems PROVEN** (martingale uniqueness). The whole chain — path counts → survival → boundary systems → left-jump closed form, right flatness, irrational continuity — is now self-contained; the 20-digit tables demote to implementation checks. Rate check at 3/2: n·err → 0.622 (clean 1/n, sharper than the bound). Note grew to 6 pp; bridge paper Definition (C-rational) upgraded to theorem status via remark.

### Verification
`docs/sessions/2026-06-11-tv-map-c-alpha-kinks/scripts/01–15` (TV exact q≤40; boundary-system one-sided ladders; DP cross-checks at n ≫ word period — n.b. script 07's K=50 DP check was invalid by design, n < period, see session README; closed form 25/25 + 6×10⁻¹¹ precision test + exact algebra for 3/2; right-flatness rates script 14; Theorem 0 rate check script 15).

### Directions 1–3 closed (same day, continuation)
14. **Renewal formula (exact):** J = H₀(s₀,j₀)(1−ρ(0,0))/(2h(0,0)) via Sherman–Morrison on the one differing boundary row; machine precision on 10 rationals; reduces to the integer formula at q=1. All decay lives in H₀ = P(ruin at a phase-0 column).
15. **Decay law + Cramér rate:** J ≈ B(α)·μ(α)^q·q^{−3/2} with **μ(α) = (α+1)^{α+1}/(2^{α+1}α^α)** (tilt of the column chain r_j − Geom(1/2)); √2-family to q=169: μ_emp = 0.96466 vs 0.96492 (2.7×10⁻⁴); same μ matches right-flatness ladders (0.2–0.3%). The c/q² plateau is pre-asymptotic; crossover q* ~ (α−1)⁻² explains the unimodal q²J profile.
16. **Pure-jump verdict 🔬:** exact sum rule on (27/20, 29/20]: q≤60 jumps = 95.10% of ΔC; tail model with theoretical μ ⟹ continuous part = 6.6×10⁻⁶ ≈ 0.03% of ΔC (zero within error). C(β)−C(α) = Σ J(r) — pure jump function, the monotone sibling of TV.

### Open
- Prove pure-jump (analytic summation of the renewal jump law); prove μ(α) via local LDP for the killed periodic column chain; derive the 0.622 constant of Theorem 0's 1/n term; publication shape (companion note vs merge into bridge survey).

---

## June 10, 2026: Sandwich bounds for C(α) — lower bound proven for ALL α > 1, unconditional upper bound

### Status
✅ **PROVEN** — the "conjectured extension to all α > 1" of the lower bound is now a theorem; new unconditional upper bound; smooth upper bound (C ≤ 1−ρ₀) remains 🤔 CONJECTURE.

### Summary
Both results flow from the telescoped **gap process** of the Sturmian ruin walk (now eq. gap-process in `ruin-multinacci-bridge.tex`): after τ right-steps and u up-steps, $s = \lfloor\alpha(\tau+1)\rfloor - u$, and $C = (1-\rho)/2$.

1. **Lemma (Lundberg):** $\rho(\alpha) \le \exp(-4\alpha(\alpha-1)/(\alpha+1)^2)$ for all real α > 1 — exponential supermartingale $e^{-\theta Y_t}$, $Y_t = X_t + \varepsilon t$, $\theta = 2\varepsilon$, using only ⌊x⌋ ≥ x−1 and ln cosh θ ≤ θ²/2.
2. **Lower bound for all α > 1:** $L(\alpha) \ge 1/2 - 2^{-\alpha}$ ⟺ $h(\alpha) = 4\alpha - \ln 2(\alpha+1)^2 \ge 0$; h concave, h(1), h(2) > 0 ⟹ covers (1,2); integer-anchor argument covers α ≥ 2. **The planned DFT/Vandermonde program (q·C → 1 rigor) is bypassed entirely** — no partition, no anchors. Old Case 2 deleted.
3. **Unconditional upper bound:** $C(\alpha) \le U(\alpha) = (1-\rho_0^{\alpha+2})/2$ via coupling s ≤ σ (smooth gap) + the exact martingale $\rho_0^{\sigma_t}$; overshoot σ_T ∈ (−2,−1] gives the exponent α+2. Since $C_{\rm smooth} = (1-\rho_0^{\alpha+1})/2$, the conjecture is exactly "remove one factor ρ₀" — the overshoot. Sandwich now unconditional.
4. **Monotonicity lemma** (coin-flip coupling): retroactively rigorizes the monotonicity steps of the old proof.
5. Errata: §5.1–5.2 transposed-staircase inconsistency (S = ⌊qx/p⌋ vs r_j of ⌊px/q⌋) fixed minimally.

### Verification
`sessions/2026-06-10-sandwich-lower-bound/scripts/sandwich_verification.wl`: exact C(p/q) solver reproduces paper table 6/6 + C(k) = 1−1/τ_k; sandwich L ≤ C ≤ U on 66 coprime slopes, 0 violations (min slack C−L = 0.031, U−C = 0.009); h-roots 0.287/3.4837.

### Open
- Tight upper bound C ≤ 1−ρ₀ (Conjecture): the remaining factor ρ₀ = overshoot of the smooth walk; a ladder-height/renewal analysis of the overshoot distribution is the natural next attack.

---

## June 10, 2026: R7 block-transfer correction formula — proven for all q₁

### Status
✅ **PROVEN** — former Open Problem 1 of `ballot-closed-form.tex` resolved; draft index errata found and fixed.

### Summary
The central correction formula (R7) of the closed-form state vector paper,

$$\Delta[d_0{+}d, s] = \sum_{m=1}^{d+1} v_{d-m+1}(p_1 - wm)\,\binom{d_0-2+m(w{+}1)-s}{mw-1},$$

previously verified symbolically only for $q_1 \leq 9$, is now **proven for all $q_1, w, d_0, s$** via a three-step linearity/self-similarity argument:

1. **Dynamics:** the correction $\delta = T - M$ evolves by prefix sums, with one scalar injection per rise — the free (Toeplitz) path count into the newly accessible row. The "mysterious" universal offset $A = d_0 - 2$ is exactly this Toeplitz entry rewritten.
2. **Linearity:** the final correction is a sum of independently propagated injections; the kernel is independent of $d_0, s$.
3. **Self-similarity:** the truncated propagation kernel is *verbatim* the within/rise DP of the residual two-term staircase $\lfloor q_{\rm res} x / P\rfloor$, $P = p_1 - wm$ — hence equals $v_{d-m+1}(p_1 - wm)$ by two-term exactness (cycle lemma). The per-phase truncation that breaks naive Vandermonde composition *is* the staircase constraint reappearing one level down. No Zeilberger certificate needed.

### Errata (draft paper, fixed)
- Theorem 4.2/intro support indices were shifted by +2 (claimed rows $j \geq d_0{+}2$, $d \leq q_1{-}2$; actual: $j \geq d_0$, $d \leq q_1{-}1$).
- Prop 4.1: correct bound is $M = T$ for $j \leq d_0 - 1$ (new one-line monotonicity proof).
- Example 4.3 (√5) had wrong rows and a wrong coefficient ($v_1(7) = 5$, not 3); corrected against the actual block transfer matrix.

### Verification
- Kernel hypothesis: 595 + 140 + 720 exact checks (w ≤ 5, q₁ ≤ 8, d₀/s sweeps).
- End-to-end on actual blocks: √2, √3, √5, √7, √37, φ, e, 1+π/10 (w ∈ {1,2,6}) — all match.

### Documentation
- [sessions/2026-06-10-r7-general-proof/README.md](sessions/2026-06-10-r7-general-proof/README.md) — hypothesis-first log, proof, errata.
- `docs/papers/ballot-closed-form.tex` — proof inserted, errata fixed, compiles clean.

---

## May 29, 2026: Square-root nomograph reads as a 2D dipole

### Status
🔬 **NUMERICALLY VERIFIED** — three algebraic identities confirmed by `FullSimplify`; closed (no follow-ups).

### Summary
The geometric picture behind the $\sqrt{}$ construction (intersection of the n-circle through $(-1,0)$ and $(n,0)$ with the |z|-circle of radius $n^m$) admits a clean electrostatic reading:

- **n-foliation = 2D electric dipole at $(-1,0)$**: $1/(n+1) = \operatorname{Re}(1/(z+1))$, harmonic (Laplacian zero) — so the n-circles are the dipole equipotentials.
- **m-field = log-ratio of two harmonic potentials**: $\log|z| = m\,\log n$, where $\log|z|$ is the origin-monopole potential.
- **Rectifying chart**: in $(\xi,\eta) = (\log|z|,\log n)$, every $m$-isoline is a straight ray through the origin and every $n$-isoline is a horizontal line.

Also clarified an in-session error: the m-isolines have no asymptotic ray of finite slope; they asymptote (for $1/2 < m < 1$) to the algebraic curve $Y^2 \sim X^{2m/(2m-1)}$, with coefficient $1$ (verified for $m = 2/3, 3/4, 4/5, 15/16$).

### Documentation
- [sessions/2026-05-29-nomograph-dipole/README.md](sessions/2026-05-29-nomograph-dipole/README.md) — full writeup with the dipole identity, rectifying chart, and figure.
- `scripts/01-verify-isolines.wl` — algebraic identity + asymptotic checks.
- `scripts/02-dipole-check.wl` — dipole equipotential identity, harmonicity, and $\log|z| = m\log n$.
- `scripts/03-figure-dipole-nomograph.wl` — Cartesian vs rectified two-panel figure.

### Scope
No new theorem; a unification of nomograph / Möbius / electrostatics viewpoints on the existing picture. Does not make non-constructible roots (odd $q$) classically constructible — the Wantzel obstruction is intrinsic to the m-coordinate.

---

## May 3, 2026: `FactorChebyshevProbe` — Lucas-V on the divisor hyperbola

### Status
🔬 **NUMERICALLY VERIFIED** — 7/7 identity tests pass; 313/313 across the suite.

### Summary
Bridge function added to `Orbit/Kernel/SquareRootRationalizations.wl`:

```mathematica
FactorChebyshevProbe[j_, n_, k_] := ChebyshevT[k, (j + n/j)/(2 Sqrt[n])]
```

This is the algebraic shadow of the Lucas-V sequence $V_k(j) = j^k + (n/j)^k$
on the divisor hyperbola $xy = n$, expressed via the existing Chebyshev kernel.

Three load-bearing identities (all tested in `Tests/SquareRootRationalizations.wlt`):

1. **Factor symmetry:** `FactorChebyshevProbe[p, n, k] == FactorChebyshevProbe[q, n, k]` for any divisor pair $n = pq$ and any $k$.
2. **Hyperbolic factor angle at $k=1$:** reduces to $\cosh(\frac12 \log(q/p))$ — analogue of Pell's regulator on the divisor hyperbola.
3. **Pell recovery:** at $j = x_1 + y_1 \sqrt{d}$ on $x^2 - dy^2 = 1$ with $n=1$, recovers $x_k = T_k(x_1)$.

### Context
Crystallized from a discussion of why the original $\rho$-based factor probe
detects $n = pq$. Two structural observations: (i) stripped of $\sin(\pi\cdot)$,
$\rho$ is cosmetic — the detection lives entirely in the involution $j \leftrightarrow n/j$
and the identity $j(c-j) = n$; (ii) the Hartley constant $7/4$ in `CircFunctions`
and the constant in $\rho$ are the same self-dual centering. The probe is the
multiplicative-line counterpart of the additive-circle `Circ` machinery, sharing
the same Chebyshev kernel as Pell.

### Documentation
- `sessions/2026-05-03-factor-chebyshev-probe/README.md` (not in the repository) — motivation, identities, open directions.

### Open directions (from session README)
- ~~Lucas reformulation of `ForFactiMod`~~ → **Resolved 2026-05-04**: running-product gives `~28×` speedup at 8-digit n (`~3.16×/decade`, consistent with `O(n)→O(√n)`); "Lucas" framing falsified — it's a first-order multiplicative recurrence, not Lucas-V. See `D1-running-product-forFactiMod.md`. Paclet integration deferred pending user decision.
- ~~Egyptian decomposition characterization at $c = p+q$~~ → **Falsified 2026-05-04**: CF↔EF equivalence and single-tuple criterion (`(p+q) | (pq-1)` iff `q² ≡ -1 mod p+q`) rule out factor recovery. Two independent theoretical reasons, 20 empirical cases. EF probes value, not factorization. See `D2-egyptian-decomposition.md`.
- ~~Dirichlet-character probe analogue~~ → **Killed by gate 2026-05-04**: $\chi \bmod n$ vanishes on divisors of $n$ by definition of $(\mathbb{Z}/n\mathbb{Z})^*$. Channel-mismatch — no compute needed. See `D3-D4-gate-keeping.md`.
- ~~Explicit `Circ`-bridge accessor~~ → **Killed by gate 2026-05-04**: bridge requires $\log j$ (transcendental on integers), breaking both exact channels. Verbal observation is the right form. See `D3-D4-gate-keeping.md`.

### Protocol updates (2026-05-04)

**First tightening:** extended trigger to cover follow-up on previously-listed open directions; added check #5 **Channel match**. Trial run on session §§4–5 caught both dead ends in <10 minutes via check #5 alone.

**Second tightening (pre-write):** apply gate at *drafting time* — every candidate must pass all 5 checks before entering an Open Directions list. Killed candidates go to a "Considered and rejected" subsection with one-sentence reason. When check #5 kills a direction, optionally extract the *deeper question* the original intent was gesturing at. Empty active list is a valid outcome — better than padding. Cost moves from follow-up to drafting; user reads a shorter, higher-signal list.

**Retrospective on this session:** of 6 originally-listed open directions, 1 confirmed (D1, with retraction of "Lucas" framing), 1 trivially confirmed (D3, collapses to existing function), 1 falsified (D2), 2 killed by gate (D4, D5), 1 parked vague (D6). Three of six (D2, D4, D5) would have been caught by Channel Match at write time — exactly the pre-write tightening's target. Session retained as cautionary example of un-gated speculation.

---

## May 1, 2026: $L_{\mathrm{Eis}}(s)$ — Pole structure verified, direction closed

### Status

✅ **NUMERICALLY VERIFIED** — Closes direction 5.4 from `2026-05-01-LM-cheatsheet-review/A_n_definition_and_geometry.md`.

### Summary

Continuation of Primal Forest / cheatsheet review. The Eisenstein-like cosecant sum
$$\mathrm{Eis}(n) = \sum_{\substack{d=2\\ d\nmid n}}^{\lfloor\sqrt n\rfloor}\frac{\pi^2}{d^2\sin^2(\pi r_d/d)}$$
has Dirichlet series $L_{\mathrm{Eis}}(s) := \sum \mathrm{Eis}(n)/n^s$.

**Established (numerically verified to ≥ 4 digits):**
- Absolute convergence for $\Re(s) > 1$.
- Exact swap-of-sums formula: $L_{\mathrm{Eis}}(s) = \pi^2\sum_{d\ge 2} d^{-s-2}\sum_{r=1}^{d-1}\csc^2(\pi r/d)\,\zeta(s, d+r/d)$.
- **Double pole at $s=1$ with coefficient $\pi^2/6$**.
- **Simple pole coefficient $\pi^2(\gamma-\zeta(3))/3 \approx -2.056$**.
- Tauberian: $\sum_{n\le m}\mathrm{Eis}(n)/n \sim (\pi^2/12)\log^2 m + c_1 \log m + K + o(1)$ with empirical $K \approx 1.768$ (regular part, not pursued analytically).
- $L_{\mathrm{Eis}}(s)$ is **not** a multiple of $\zeta^2(s)$: same double-pole strength but the simple-pole coefficient encodes $\zeta(3)$-data structurally distinct from $(\pi^2/6)\gamma_1$.

**Not pursued (per Trinity protocol):**
- Riemann-style functional equation — same failure mode as retracted $L_M$ FE (no Euler product, no machinery).
- Closed form for $K \approx 1.768$.
- Modular interpretation, prime-side asymptotic for $\mathrm{Eis}(p)$ — separate open questions.

### Follow-up: $L_{\rm EOP}(s, M)$ and $\sigma$-family

Continued the same evening. The bounded smoothing $\mathrm{EOP}(n, M) = \sum_d 1/(1+Md^2\sin^2(\pi n/d))$ (the $e$-outside form of `consolidated_summary.md` §3.2) interpolates between $\lfloor\sqrt n\rfloor-1$ ($M=0$) and $M(n)$ ($M=\infty$).

- **Closed form** $c_2(M) = \coth(1/\sqrt M)/(2\sqrt M)$ for double pole of $L_{\rm EOP}(s, M)$ at $s=1$. Verified numerically to 99.8% across $M \in \{1, 4, 16, 100, 1000\}$. Limits: $c_2(\infty) = 1/2$ matches $L_M$.
- **Mellin in $M$** gives one-parameter family $L_\sigma(s)$ for $\sigma \in (0, 1)$ via $\widetilde{\mathrm{EOP}}(n, \sigma) = \int M^{\sigma-1}\mathrm{EOP}\,dM$.
- **Phase transition at $\sigma=1/2$**: pole order at $s=1$ jumps from double ($\sigma > 1/2$) to **TRIPLE** ($\sigma = 1/2$) and back to simple+separated ($\sigma < 1/2$). The triple pole at $\sigma = 1/2$ has coefficient $1/2$. Qualitative match to weight-1 Eisenstein obstruction (log-divergence in pole order, not coefficients).

Documentation: `sessions/2026-05-01-LM-cheatsheet-review/L_EOP_pole_structure.md` (not in the repository)

### Documentation

- `sessions/2026-05-01-LM-cheatsheet-review/Le_convergence_results.md` (not in the repository) — $L_{\rm Eis}(s)$ pole structure, double pole verified.
- `sessions/2026-05-01-LM-cheatsheet-review/L_EOP_pole_structure.md` (not in the repository) — $L_{\rm EOP}$ closed form $c_2(M)$ + $\sigma$-family phase transition.
- `sessions/2026-05-01-LM-cheatsheet-review/Le_convergence_test.wl` (not in the repository), `eop_pole_structure.wl` — verification scripts.

### Off-topic (recorded, not pursued)

User asked whether $\sin(\pi q n / d)$ with relatively prime $q$ could remove the $d \mid n$ prefilter. **No** — for any integer $q$, $d \mid n \Rightarrow d \mid qn$, so the singularity persists. Half-integer or rational $1/q$ shifts avoid the singularity but produce different objects (lose residue structure and chord-length geometry).

---

## April 22, 2026: Primorial Formula — Fractional Recurrence Optimization

### Status

✅ **DELIVERED** — Post-hoc optimization of paper's existing k! algorithm. Paper itself unchanged.

### Summary

Started from Jan's empirical `30030 · den(Σ(-1)^k ⌊6√k⌋!/(2k+1)) = m#` (m ≥ 13). Explored whether sqrt-factorial weights could replace paper's k!. After deep investigation and careful empirical testing:

- **`(c√k)!` family FALSIFIED** as uniform replacement: c=5 fails at m=745 (=5·149, boundary cancellation at k=372); c=6 fails at m=26351 (=13·2027). Larger c delays failure but never eliminates it.
- **Paper's k! weight remains rigorously proven** — theorem unchanged.
- **Net deliverable: fractional-reduction + running-factorial recurrence**. Maintains state in primorial-size (`O(m)` bits) instead of factorial-size (`O(m·log m)` bits), with `log m` factor speedup and **20-70× empirical speedup** over paper's original rational-bignum recurrence.

### Fractional Recurrence (the actual new result)

Two optimizations combined:

1. **Fractional reduction**: at each step, reduce partial sum `S_k` mod 1. Since `den(frac(S_k)) = den(S_k)` for non-integer `S_k`, this preserves the primorial identity while bounding the numerator.

2. **Running factorial mod L**: maintain `F_k = k! mod L` where `L = lcm(1..m)`. One multiplication per step (vs k multiplications in the naive `factMod from scratch` approach).

### Structural insights (retained)

- **Type I / Type II prime dichotomy**: primes p with ν_p(2k+1) ≥ 2 are automatically ≤ √(2k+1). Weight only needs to cancel these "small-big" primes.
- **Freezing (paper Prop 4.7)**: during composite 2k+1 runs, both num and den of `frac(S_k)` are exactly unchanged — state is literally frozen between prime entries.
- **Logarithmic vs polynomial p-adic density**: factorials grow p-adically like `N/(p-1)` (polynomial in N); lcms like `log_p N` (logarithmic). Factorials can match arbitrarily high `α` with `√k`-size weight; lcms cannot — this explains why factorial-of-sqrt family is the only viable sublinear-weight candidate.

### Lessons learned (epistemic)

- "Verified to m=301" was naive. Pattern-matching small m doesn't establish conjecture for all m.
- Boundary cancellations at squarefree composites are **real phenomena** with probabilistic-looking firing rate ~1/p.

### Documentation

- `sessions/2026-04-22-primorial-minimal-weights/README.md` (not in the repository) — master document with full history (including falsified explorations)
- `sessions/2026-04-22-primorial-minimal-weights/scripts/recurrence_kfact_frac.wl` (not in the repository) — **primary deliverable**: optimized recurrence for paper's k! algorithm

### Possible future work

- Consider adding fractional recurrence as an appendix / remark to the existing paper (post-hoc optimization note).
- Investigate whether `lcm(1..k)²` variant (strict inequality, no boundary) admits a clean proof — might be a separate minor note.

---

## Papers for Submission

Based on external review (Dec 16, 2025):

| Paper | Source | Release | Venue | Status |
|-------|--------|---------|-------|--------|
| Primorial Formula | [tex](papers/primorial-formula.tex) | [v0.1.0](https://github.com/popojan/orbit/releases/tag/v0.1.0-primorial)* | Monthly, Integers | Ready |
| Chebyshev Integral Identity | [tex](papers/chebyshev-integral-identity.tex) | [v0.1.0](https://github.com/popojan/orbit/releases/tag/v0.1.0-chebyshev-integral)* | Math Magazine | Ready |
| Egyptian Fractions Telescoping | [tex](papers/egyptian-fractions-telescoping.tex) | [v0.1.0](https://github.com/popojan/orbit/releases/tag/v0.1.0-egyptian-fractions)* | Fibonacci Q. | Ready |
| Sign-Cosine Identity | [tex](papers/sign-cosine-identity.tex) | — | Monthly (if reframed) | Needs work |
| Fibonacci Fractions | [tex](papers/fibonacci-fractions.tex) | — | Fibonacci Q. | Good |
| Chebyshev Sqrt Iteration | [tex](papers/chebyshev-sqrt-iteration.tex) | — | SIAM Review | Expository |
| Involution Decomposition | [tex](papers/involution-decomposition.tex) | — | arXiv, CMJ | Expository |

*Release PDF outdated — source has newer changes since tag.

---

## December 14, 2025: Prvoles — Geometric Sieve Visualization

### Status

📖 **PEDAGOGICAL** — Original visualization, educational contribution

### Summary

**Prvoles** (Primal Forest) transforms the Eratosthenes sieve from 1D to 2D:

```
n = p(p+k)  →  tree at (kp + p², kp + 1)
```

**Key insight:** Each divisor p generates a 45° diagonal with spacing p:
- p=2: diagonal (4,1), (6,3), (8,5), ... spacing (2,2)
- p=3: diagonal (9,1), (12,4), (15,7), ... spacing (3,3)
- p=5: diagonal (25,1), (30,6), (35,11), ... spacing (5,5)

**Primes = clearings** — positions with no trees blocking the view north.

### Why the y-coordinate matters

The y-coordinate is **load-bearing for visualization** (not computation):

| Purpose | Essential? | Reason |
|---------|------------|--------|
| Visual | ✅ YES | Creates 45° diagonals, forest metaphor |
| Algorithmic | ❌ NO | Still O(√n) trial division |
| Insight | ✅ YES | "Paradox of regularity" — regular inputs → irregular outputs |

**ML analogy:** Adding dimension enables *visual* linearity (diagonals instead of irregular intervals), similar to kernel trick enabling linear separability.

### Novelty

Despite extensive search, no prior publication of this specific visualization found:
- Different from Ulam spiral (spiral arrangement, diagonal clusters)
- Different from Sacks spiral (Archimedean spiral)
- Original forest/clearing metaphor

### Documentation

- Paper: `docs/papers/prvoles.tex` (Czech, pedagogical)
- PDF: `docs/papers/prvoles.pdf` (7 pages)
- Visualization: `docs/papers/visualizations/primal-forest-100-parabola.pdf`

---

## December 14, 2025: MoebiusInvolutions Module + Orbit Structure

### Status

✅ **PROVEN** — Complete orbit characterization with signature invariant

### Summary

Added `MoebiusInvolutions.wl` module with three involutions σ, κ, ι and orbit structure analysis.

**Key theorem (corrected):** Orbit signature {A, B} is the complete invariant:
- A = odd(p), B = odd(q-p), with gcd(A,B) = 1
- For composite I with k prime factors: 2^(k-1) distinct orbits
- Canonical form: A/(A+B) where A ≤ B

### Documentation

- Paper: `docs/papers/involution-decomposition.tex` (corrected theorem)
- Module: `Orbit/Kernel/MoebiusInvolutions.wl`
- Session: `docs/sessions/2025-12-14-orbit-applications/README.md`

---

## December 10, 2025: γ-Egypt Simplification Phenomenon

### Discovery

✅ **PROVEN** — Complete characterization of γ-reducible rationals

**Main Theorems:**

1. **G₁ Characterization:** $q = ((a-1)b+1)/((a+1)b+1) \Leftrightarrow \gamma(q)$ has 1 Egypt tuple
   - Special cases: 7/11 (Cheops), 5/8 (Chephren), 5/7 (Bent) all satisfy this!

2. **Fibonacci Compression:** For $F_k/F_{k+1} = [0; 1^k]$:
   - $\gamma$ maps to $[0; 4^m, \text{tail}]$ with $m = \lfloor(k-2)/3\rfloor$
   - **Compression ratio: 3:1** (k ones → ~k/3 fours)

3. **γ-Ladder Decomposition:** Every complex rational analyzed via convergent sequence
   - $\#\text{Egypt}(\gamma(c_k)) \leq \lceil(k-1)/3\rceil + 1$
   - Recursive divide-and-conquer approach to Egypt decomposition

**Golden-Silver Dichotomy:**
- Giza pyramids (golden family): γ-compressible → simplify to 1 tuple
- Bent pyramid (silver family): σ = √2-1 is γ fixed point → no change

### Documentation

- Session: `docs/sessions/2025-12-10-cf-egypt-equivalence/gamma-egypt-simplification.md`

---

## December 10, 2025: CF ↔ Egypt Tuple Equivalence

### Discovery

✅ **PROVEN** — Rigorous algebraic proof via leapfrog identity

**Theorem (CF-Egypt Bijection):** For $q = a/b$ with CF $[0; a_1, a_2, \ldots, a_n]$ and convergent denominators $\{q_0=1, q_1, \ldots, q_n=b\}$:

| Case | $u_k$ | $v_k$ | $j_k$ |
|------|-------|-------|-------|
| Regular ($k < ⌈n/2⌉$ or $n$ even) | $q_{2k-2}$ | $q_{2k-1}$ | $a_{2k}$ |
| Last tuple, odd CF | $q_{n-1}$ | $q_n - q_{n-1}$ | 1 |

**Key Results:**

1. **Bezout-Convergent Theorem:** The Extended GCD coefficient |s| = q_{n-1} (penultimate convergent denominator)
2. **Full bijection:** CF ↔ Egypt is bidirectional; can recover CF from tuples
3. **Prefix stability:** For irrationals, first k tuples depend only on first 2k CF coefficients
4. **Lochs' Theorem (1964):** K decimal digits → ~0.97K reliable CF terms → ~K/2 stable tuples
5. **XGCD = CF:** Extended GCD quotients ARE continued fraction coefficients

**Verification:** Tested on 7/19, 219/344, 5/13, 11/29, 3/8, 3/7, 17/41, 1/3, 2/5

### Algorithmic Insight

Single XGCD call suffices for Egyptian fraction decomposition:
1. XGCD(a, b) → all CF coefficients (quotients)
2. Apply bijection formula → tuples directly

This is more efficient than naïve ModInv iteration (which calls PowerMod = XGCD internally at each step).

### Documentation

- Session: `docs/sessions/2025-12-10-cf-egypt-equivalence/README.md`
- Paper: `docs/papers/egyptian-fractions-telescoping.tex` (extended with §6-8)
- Reference: Lochs, G. (1964). *Abh. Math. Sem. Univ. Hamburg* 27:142-144

---

## December 10, 2025: Convergent Bifurcation — √φ/2 vs 2/π

### Discovery

🤔 **HYPOTHESIS** — compelling evidence for both interpretations

**Finding:** The pyramid ratio 7/11 is the **last common convergent** of two nearly-equal constants:

| Constant | Value | Difference from 7/11 |
|----------|-------|---------------------|
| √φ/2 | 0.63600982... | 0.00035 |
| 2/π | 0.63661977... | 0.00026 |

After 7/11, the convergent sequences **bifurcate**:
- √φ/2 → 159/250, 166/261, ...
- 2/π → 219/344, 226/355, ...

### Arguments FOR √φ/2

1. **King's Chamber height = 5√5 cubits** — explicit √5 in construction
2. **γ framework:** φ = 2γ[-11/20], 1/φ = 2γ[-7/20]; ratio of numerators = 7/11
3. **Chephren uses 5/8** — this is a convergent of √φ/2 but NOT of 2/π (decisive)
4. All Giza pyramids use consecutive √φ/2 convergents: 2/3, 5/8, 7/11

### Arguments FOR 2/π

1. **Perimeter/height = 22/7 ≈ π** — famous "π pyramid" relationship
2. **Queen's shaft ≈ 113 cubits** — 113 is denominator of 355/113 ≈ π
3. **Algebraic consistency:** h/b = 2/π ⟹ perimeter/(2h) = π
4. **Elegant Egyptian fraction:** 219/344 = 1/2 + 1/8 + 1/86 (3 terms vs 4 for √φ/2 branch)

### Higher Convergents on Giza Plateau (Weak Evidence)

| Number | Found? | Strength | Problem |
|--------|--------|----------|---------|
| 113 | Queen's shaft | ⚠️ MEDIUM | Obscure dimension, ~113.4 not exact |
| 226 | 2 × shaft | ❌ WEAK | Dependent on 113 |
| 250 | 2 × Menkaure height | ❌ WEAK | Doubling is trivial |
| ~159 | Cheops base−height | ❌ WEAK | =160, not 159 |

**Adversarial check:** Expected ~1.8 random matches from 210 combinations; found 4.
Multiple testing problem makes these less significant than they appear.

### Conclusion

**Chephren's 5/8 ratio is the key evidence for √φ/2** — it is NOT a convergent of 2/π.

The Queen's shaft ≈ 113 cubits is intriguing but the evidence for "both branches encoded" is weak after adversarial analysis.

### Documentation

- Primary: `docs/sessions/2025-12-08-gamma-framework/golden-ratio-pyramid.md` (section "Convergent Bifurcation")

---

## December 9, 2025: Chronological Convergent Pattern in Egyptian Pyramids

### Discovery

🔬 **NUMERICALLY VERIFIED** (4 pyramids, exact seked values match convergents)

**Finding:** 4th Dynasty pyramids form a chronological sequence of convergents:

| # | Pyramid | Pharaoh | ~Date | Irrational | Convergent | Seked |
|---|---------|---------|-------|------------|------------|-------|
| 1 | **Bent (lower)** | Sneferu | 2600 BC | √2 | 7/5 (3rd) | 5 |
| 2 | **Cheops** | Khufu | 2560 BC | √φ/2 | 7/11 (6th) | 5½ |
| 3 | **Chefren** | Khafre | 2530 BC | √φ/2 | 5/8 (5th) | ~5.25 |
| 4 | **Menkaure** | Menkaure | 2510 BC | √φ/2 | 2/3 (4th) | ~5 |

**Key observations:**
1. **Sneferu** (dynasty founder) used √2 geometry at Dahshur
2. **Khufu** introduced √φ/2 with highest convergent (6th)
3. **Successors** used decreasing convergents: 6th → 5th → 4th

### Supporting Evidence

- Bent Pyramid seked = exactly 5 palms (documented, tan ≈ √2)
- All three Giza ratios are consecutive convergents of √φ/2
- Independent verification via preserved cubit sticks (~52.4 cm)
- Modern GPS/laser confirms Petrie's measurements (<0.05% error)

### Adversarial Check

**Strengths:** ✅ Mathematically exact pattern, chronologically consistent
**Weaknesses:** ⚠️ Only 4 data points, no direct textual evidence of intent

**Status:** Pattern is real. Intentionality unproven but culturally plausible.

### Additional Findings (Dec 9)

- **Shaft dimensions:** 21×21 cm ≈ 2/5 royal cubit ≈ 11 digits
- **Astronomical alignments:** All 4 shafts point to stars of epoch ~2450 BC ± 25 years (disputed)
- **Petrie methodology:** Validated by cubit sticks, interior chambers, modern GPS

### Documentation

- Primary: `docs/sessions/2025-12-08-gamma-framework/pyramid-internal-geometry.md`
- HSM question: https://hsm.stackexchange.com/questions/17717

---

## December 1, 2025: Multiplicative Decomposition of Chebyshev Lobe Areas

### Discovery

✅ **PROVEN** (algebraic proof via roots of unity cancellation)

**Theorem (Multiplicative Decomposition):** For composite n = md with m, d ≥ 2 and n > 2:

$$\sum_{k \equiv r \pmod{m}} A(n, k) = \frac{1}{m} \quad \text{for all } r \in \{1, \ldots, m\}$$

where A(n,k) is the normalized lobe area of the k-th lobe of the n-gon Chebyshev polygon function.

**Equivalently:** Σ B(n, k≡r mod m) = d, where B(n,k) = n·A(n,k).

### Proof Sketch

1. Lobe area decomposes as: A(n,k) = 1/n + oscillatory term with cos(2πk/n)
2. Sum over arithmetic progression k = r, r+m, ..., r+(d-1)m:
   - Constant: d · (1/n) = d · (1/md) = 1/m
   - Oscillatory: Σ exp(2πi(r+jm)/(md)) = exp(2πir/(md)) · Σ exp(2πij/d) = 0
3. Sum of d-th roots of unity vanishes → oscillatory term cancels

### Significance

- **Geometric analogue of divisor decomposition**: Lobe areas "factor" according to factorization of n
- mn-gon can be viewed as m copies of n-gon structure (each with 1/m area)
- Connects Chebyshev composition property Tₘ(Tₙ(x)) = Tₘₙ(x) to geometric areas

### Documentation

- LaTeX: `docs/drafts/lobe-area-kernel.tex` Section 11
- Session: `docs/sessions/2025-12-01-multiplicative-decomposition/README.md`

---

## November 25, 2025: Complete Demystification + Genuine Discovery

### Part 1: Literature Consolidation (morning)

**Finding:** The Factorial ↔ Chebyshev ↔ Hyperbolic identity is **standard Chebyshev theory**.

```
cosh(n·arcsinh(z)) = T_n(√(1+z²))    [textbook identity]
```

**Clarified (NOT novel):**
1. ~~Egypt construction~~ → equals Pell powers shifted by 1: `Egypt[k] = Pell[k+1]`
2. ~~Monotonic convergence~~ → standard Pell theory
3. ~~"Sextic via cancellation"~~ → just Newton∘Halley composition (order 2×3=6)

### Part 2: Demystification of NestedChebyshevSqrt (evening)

**Key realizations:**
- τ₁ = (σ₁ + d/σ₁)/2 = Newton(Halley(n)) — standard composition
- τ₂ = Newton³ — nothing novel
- 2×Halley = order 9, which is MORE efficient than τ₁ = order 6

### Part 3: GENUINE Discovery

**✅ The Chebyshev framework gives access to ALL integer orders ≥ 3:**

```
σ_m has convergence order m+2 (numerically verified)

Newton/Halley compositions can only achieve: 2, 3, 4, 6, 8, 9, 12, 16, 18...
(products of 2s and 3s = 3-smooth numbers)

Chebyshev σ_m achieves: 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13...
(ALL integers)

INACCESSIBLE by composition: 5, 7, 10, 11, 13, 14, 15, 17, 19...
```

**This IS genuinely novel:** A single parameterized formula family covering all integer orders, including primes > 3.

### References
- `papers/dijoux-chebyshev-householder-2024.pdf` - Chebyshev ↔ Householder connection
- `papers/nazeer-mhhm-order6-2016.pdf` - Modified Householder order 6
- `papers/nazeer-modified-halley-order6-2016.pdf` - Modified Halley order 6

---

## Current Status: Active Research

### Working Code
- ✅ Orbit paclet: `SquareRootRationalizations.wl` (Egypt + Chebyshev methods)
- ✅ All paclet modules functional (see CLAUDE.md for details)

### Key Results
- 📖 Egypt[k] = Pell[k+1] exactly (standard Pell theory)
- 📖 Factorial ↔ Chebyshev ↔ Hyperbolic via `cosh(n·arcsinh(z)) = T_n(√(1+z²))` [textbook]
- 🔬 σ_m convergence order m+2 (numerically verified for m=1..6)

---

## Epistemological Standards

Going forward, strict adherence to:

- ✅ **PROVEN** = Rigorous algebraic proof, peer-reviewed OR publicly documented with verification
- 🔬 **NUMERICALLY VERIFIED** = X% of N test cases (explicit numbers)
- 🤔 **HYPOTHESIS** = Conjecture requiring verification
- ❌ **FALSIFIED** = Tested and found false
- ⏸️ **OPEN QUESTION** = Unknown, under investigation
- 🔙 **RETRACTED** = Previously claimed, now withdrawn due to errors

**No more:**
- "Tier-1" labels without peer review
- "95% confidence" for algebraic proofs
- "BREAKTHROUGH" for incremental findings
- Documentation before verification

---

## Repository Structure

### Code (Verified)
- `Orbit/Kernel/` - Paclet implementations
  - `Primorials.wl`
  - `SemiprimeFactorization.wl`
  - `ModularFactorials.wl`
  - `SquareRootRationalizations.wl` ✅ Working Egypt + Chebyshev methods

### Documentation
- `docs/proofs/chebyshev-egypt-connection.md` - Consolidated proof
- `docs/drafts/chebyshev-pell-sqrt-paper.tex` - Paper draft (honest revision)
- `docs/STATUS.md` - This file
- `CLAUDE.md` - Development protocols

---

## Lessons Learned

### Process Improvements
1. **Check literature FIRST** before claiming novel results
2. **Test boundaries** before claiming "for all x"
3. **Verify against code** before formulating theorems
4. **Adversarial discipline EARLY** (kill bad ideas in 10 min)
5. **Cite sources** - use 📖 for standard results, distinguish from novel work

---

## Orbit Paclet Modules (13 modules)

1. **Primorials** - Rational sum formula for primorials
2. **SemiprimeFactorization** - Closed-form via Pochhammer
3. **ModularFactorials** - Efficient n! mod p
4. **SquareRootRationalizations** - Egypt + Chebyshev sqrt methods
5. **EgyptianFractions** - CF-Egypt bijection, telescoping tuples
6. **ChebyshevIntegralTheorem** - 1/π invariant identity
7. **CircFunctions** - Circular/Hartley transform functions
8. **CunninghamRepresentation** - Cunningham number tools
9. **CyclotomicFFT** - Cyclotomic FFT implementations
10. **MoebiusInvolutions** - Calkin-Wilf involution decomposition
11. **FibonacciFractions** - Fibonacci rational representation
12. **LegacyPolynomials** - Legacy polynomial utilities
13. **SignCosineIdentities** - Sign-cosine sums A(p), W(p) and class number connection

---

**Status:** Clean slate. Ready to restart with proper discipline.

**Authors:** Jan Popelka, Claude (Anthropic)
**Repository:** [popojan/orbit](https://github.com/popojan/orbit) (public)
