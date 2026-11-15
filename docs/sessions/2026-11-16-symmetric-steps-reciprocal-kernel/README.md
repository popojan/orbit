# 2026-11-16 — Symmetric step sets: reciprocal kernel, zero drift (direction D1)

**Provenance:** Jan, 2026-11-16: "Dnes chci začít směr D1 — symetrické kroky, palindromické jádro, nulový
drift — s předregistrací hypotéz před výpočtem." Direction D1 was written down in
[`../2026-11-15-beatty-paper-review/README.md`](../2026-11-15-beatty-paper-review/README.md) §3.
**State of this file:** PRE-REGISTRATION. Sections 1–5 were written before any script of this session
was run; section 6 (Results) is empty. What was known before the run is listed in §4.

---

## 1. Setting

A walk on ℤ with step set S = S⁺ ∪ (−S⁺), S⁺ ⊂ {1, …, c} finite, max S⁺ = c, gcd S⁺ = 1, all steps with
equal weight. k = |S⁺|, so |S| = 2k; S(u) = Σ_{s∈S⁺} (u^s + u^{−s}); m = c − 1.

The object is the constant K of the survival law

    P(S_1 ≥ 0, …, S_n ≥ 0) ~ K_weak / √(πn),      P(S_1 > 0, …, S_n > 0) ~ K_strict / √(πn).

There is no staircase and no slope here: the barrier is the horizontal line. The link to the paper is
the method (kernel polynomial, product over small roots, Galois group of the kernel), not the model.

**Correction to the D1 entry of 2026-11-15.** It says "palindromic kernel ⟺ S(u) = S(1/u) ⟺ zero
drift". Only ⟹ holds in the second step: +2 with probability 1/3 and −1 with probability 2/3 has zero
drift and a non-palindromic kernel. The symmetry of the step set is the hypothesis; zero drift is its
consequence.

## 2. Gate (before any computation)

1. **Dimension relevance.** *Weights:* not load-bearing. With symmetric weights w_s every formula of §3
   holds with Σ s² → Σ w_s s², #odd → Σ_{s odd} w_s, |S| → S(1); equal weights are fixed only to have a
   finite census. *Symmetry:* load-bearing (see the correction above). *The barrier:* fixed, horizontal.
2. **Simplicity.** The product over small roots is not needed for K²: by R2 below K² = |S|/M(Q_S), a
   Mahler measure. The "2^m conjugates" of the D1 entry are then immediate, and its predicted degree
   "2^m · (degree of trace part)" was wrong: S_m acts trivially on the product, the degree is 2^m or 2^{m+1}.
3. **Literature.** R1 is Banderier–Flajolet (2002), meanders at zero drift. K_weak·K_strict = 1 is
   Sparre Andersen / Spitzer for symmetric walks. R2 is these two with Jensen's formula; I have not seen it
   stated, and expect it is folklore. Groups of reciprocal polynomials: Davis–Duke–Sun (1998) and
   arXiv:2406.18970 — **both still unread**. The family Q_S of §3: not searched.
4. **Red flags.** K itself carries nothing beyond the Mahler measure of Q_S. The arithmetic content, if
   any, is in the family Q_S(u) = Σ u^{c−s}(1 + u + … + u^{s−1})². The expected outcome of a census is
   "generic inside the wreath product", i.e. a proving exercise of the kind rejected on 2026-11-15 for
   generic weights. It is worth running only because two mechanisms of exception are explicit and cheap
   to test (H2, H3).
5. **Channel match.** Question: where does genericity break for the kernel of a symmetric walk, and does
   the break mean anything for the walk? Discriminant characters detect index-2 subgroups: matches the
   first half. For the second half the candidate meaning is H3: Q_S = f·f* ⟺ the generator factors as
   |S| − S = h(u)·h(1/u) with h ∈ ℤ[u], a "perfect square Laplacian". Speculative; no probabilistic
   statement is claimed for it.

## 3. Derived by hand — 🤔 not yet machine-checked

**R1 (Banderier–Flajolet).** Critical kernel P(u) = u^c(|S| − S(u)), double root at u = 1, and c − 1 = m
further roots y_j inside the unit disk. With σ² = Σ_{s∈S⁺} s²/k:

    K_weak = √(2/σ²) · ∏_{j=1}^{m} (1 − y_j).

**R2 (Mahler measure).** From Sparre Andersen, K_weak = exp(½ Σ_n P(S_n = 0)/n) and
K_strict = exp(−½ Σ_n P(S_n = 0)/n), so K_weak·K_strict = 1; with P(S_n = 0) = ∫ (S(e^{iθ})/|S|)^n dθ/2π
and Jensen's formula,

    K_weak² = |S| / M(Q_S),

M = product of the moduli of the roots outside the unit circle.

**R3 (the reduced kernel).** 2 − u^s − u^{−s} = −(u^s − 1)²/u^s gives

    P(u) = −(u − 1)² Q_S(u),    Q_S(u) = Σ_{s∈S⁺} u^{c−s} (1 + u + … + u^{s−1})².

(a) Q_S is monic, reciprocal, of degree 2m, with positive coefficients, constant term 1 (its roots are
units), and no root on the unit circle: there Q_S/u^m = Σ (sin(sθ/2)/sin(θ/2))² > 0. Hence m roots
inside, m outside. Q_S(u) = u^m T_S(u + 1/u) with T_S(t) = Σ_s F_s(t), F_s = s·(Fejér kernel of order s)
in the variable t.
(b) T_S(2) = Σ_{s∈S⁺} s², T_S(−2) = #{s ∈ S⁺ odd}, and

    disc Q_S = (Σ s²) · #odd · disc(T_S)².

**Consequences for the group** G = Gal(Q_S) ⊂ W_m = S₂ ≀ S_m (order 2^m m!), for irreducible Q_S.
W_m has three subgroups of index 2 (m ≥ 2), cut out by the squareness of δ₁ = disc T_S (image in A_m),
δ₂ = Σ s² · #odd (G ⊂ A_{2m}), and δ₁δ₂.

**Hand examples.**
- S⁺ = {1, 2}: Q = u² + 3u + 1, small root −1/φ², K_weak = √5 − 1 = 2/φ.
- S⁺ = {3, 4}: Q = u⁶ + 3u⁵ + 5u⁴ + 7u³ + 5u² + 3u + 1 = (u³ + 2u² + u + 1)(u³ + u² + 2u + 1), root −ρ²
  with ρ the plastic number; M = ρ⁴, K_weak = 2/ρ². Trace polynomial t³ + 3t² + 2t + 1, discriminant −23.
- Two steps, type (b): Q_{a,b} = f·f* requires four signed monomials h with autocorrelation −1 at lags
  a, b and 0 elsewhere; going through the three sign patterns leaves only gaps (x, x, 2x), i.e.
  {a, b} = {3, 4}. So **{3, 4} is the only two-step set with Q = f·f*** (hand proof, unchecked).

## 4. What was known before the run (disclosure)

- Everything in §3, by hand.
- One leaked data point: while checking that PARI's `polgalois` handles degree 8, I ran it on
  u⁸ + 3u⁷ + 5u⁶ + 7u⁵ + 9u⁴ + 7u³ + 5u² + 3u + 1, which is Q_{4,5}. It returned order 384 = 2⁴·4!,
  the full W₄. This set is beyond the PARI cross-check range (c ≤ 6) but inside the census.
- No script of this session was run before the commit of this file; the scripts are committed with it
  as written, untested.

## 5. Hypotheses — 🤔 untested

Census = all S⁺ with c ≤ 8 (236 sets, 235 with m ≥ 1).

**H0. R1–R3 hold numerically.**
*Confirm:* for all 53 sets with c ≤ 6: algebraic identities of R3 exact; |K_BF − K_Mahler| < 10⁻⁴⁰;
K from the exact survival probabilities up to n = 2048 (Richardson) within 10⁻⁷ of R1; K_weak·K_strict = 1
within 10⁻⁷. *Falsify:* any disagreement beyond tolerance.

**H1. Irreducibility.** T_S is irreducible for all but at most 5 census sets with m ≥ 2. Q_S is reducible
only (a) through a factor of T_S, or (b) as f·f* with f not self-reciprocal, which needs Σ s² and #odd
both perfect squares. In the census I expect {3, 4} in class (b).
*Falsify:* more than 5 reducible T_S; or a reducible Q_S outside (a), (b) (impossible if R3 is right).

**H2. The group is as large as the square conditions allow.** For every irreducible Q_S of the census,
|G| = |W_m| / i with i = 1 if none of δ₁, δ₂, δ₁δ₂ is a square, i = 2 if exactly one is, i = 4 if all are.
*Confirm:* Frobenius certificates (cycle types of T_S mod p for the image; an element of odd weight, or of
even weight strictly between 0 and m, in G ∩ (ℤ/2)^m for the kernel) reach the bound for every set;
PARI `polgalois` agrees for c ≤ 6. *Falsify:* an irreducible Q_S whose group is smaller than the bound.
(A certificate not found up to p ≤ 3000 is "undetermined", to be looked at by hand, not a falsification.)

**H3. Class (b) beyond {3, 4}.** The condition "Σ s² and #odd both squares" is necessary, not sufficient.
*Predictions:* (i) among coprime pairs {a, b} with b ≤ 40, {3, 4} is the only reducible Q of class (b)
[hand proof]; (ii) at least one set with |S⁺| ≥ 3 and c ≤ 16 is of class (b) — my confidence about 60 %,
no structural argument; (iii) most candidates passing the necessary condition are *not* of class (b).
*Falsify (i):* another pair. *(ii), (iii)* are stated guesses, recorded either way.

**H4. Degrees.** For certified index 1: deg M(Q_S) = 2^m, and deg K_weak = 2^m if 2k·Σs² or 2k·#odd is a
perfect square, else 2^{m+1}. For index 2 through δ₂: deg M = 2^{m−1}, and deg K = 2^{m−1} if 2k·Σs² is
a square, else 2^m. (Reason: ∏(1 − y_j) lies in ℚ(M); ℚ(M) is the fixed field of S_m ⊂ W_m, whose only
quadratic subfield is ℚ(√δ₂).) Tested for m ≤ 6.
*Falsify:* any certified set whose degrees differ.

**H5. Named sets.** {1, 7} (Σs²·#odd = 100): Q irreducible, index exactly 2, |G| = 2⁵·6! = 23040.
The primitive Pythagorean pairs {5, 12}, {8, 15}, {7, 24}, {20, 21} (Σs² a square, one odd step):
Q irreducible, index exactly 2.
*Falsify:* reducible Q, or index ≠ 2.

**Honest expectation.** H0 and the forced halves of H1, H2 are consequences of §3 and should pass; a
failure there means an error in my algebra. The open content is: whether groups smaller than forced
occur (H2), whether class (b) has members other than {3, 4} (H3), and H4/H5. If all of it comes out as
predicted, the result is a tidy census with two exception mechanisms and one sporadic set — a remark,
not a theorem, until the literature of gate item 3 is read.

**Scripts** (`scripts/`): `common.wl`; `01_identities_and_constants.wl` (H0);
`02_census.wl` (H1–H5); `03_pari_crosscheck.gp` (H2, independent implementation, c ≤ 6).

## 6. Results

*(empty — to be filled after the run, in a separate commit)*
