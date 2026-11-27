# Control study: what is generic for a change of basis, what is specific to {p/(p − 1)}

**Date:** 2026-11-27 (control (1) of the plan in README section 35; README section 36 added while this was written)
**Status:** D1 (symbolic classification) written and checked; D2 run (pre-registration e3ecf1c): H66–H69, H71, H73, H74, H76,
H79–H81 ✅, H77, H78 ❌, H70, H72, H75, H82 ⏸️; verdict table in section 3
**Scope:** every statement of the session is re-read in two other bases of (ℚ>0, ·): which proofs use only "a basis",
which use more, and which statements fail. Then the measured numbers (0.7, pencil growth, the side g = 1 − a, the size of
the meet) are recomputed in the controls. Scripts `scripts/twin-*.wl`, outputs `data/twin-*`.

## 0. The three systems and four properties

A *system* is a basis (λ_p)_p of the free abelian group ℚ>0, one generator per prime: coordinates e_p(r), order r ≼ s iff
e(r) ≤ e(s), ∧, ∨, med coordinatewise, T(λ_p) = p, f = T⁻¹ (completely multiplicative, f(p) = λ_p), A = f(ℕ) = {e ≥ 0}, ψ = f − 1.

| | generators | f(n) = A_n/B_n in lowest terms |
|---|---|---|
| **P** (Pratt) | p/(p − 1) | A_n \| n, B_n \| ∏(p − 1)^{v_p(n)} |
| **R** (random triangular, one seed) | p/n_p, n_2 = 1, n_p uniform in [⌈p/2⌉, p − 1] (seed 20261127, primes in increasing order): n_3, n_5, … = 2, 3, 4, 8, 11, 10, 18, 20, 15, 16, 23, 34, 38, 35 | A_n \| n, B_n \| ∏ n_p^{v_p(n)} |
| **W** (twin) | (p + 1)/p; triangular for p ≥ 5, the block {3/2, 4/3} for {2, 3} | B_n \| n, A_n \| ∏(p + 1)^{v_p(n)} |

Four properties, in the order in which the proofs of the session use them:

- **G0** a basis (nothing else);
- **G1** every generator is > 1 (then r ≼ s ⟹ r ≤ s, A ⊂ [1, ∞));
- **G2** "prime over integer": λ_p = p/n_p with n_p a positive integer all of whose primes are < p. Then
  v_p(r) = e_p(r) − Σ_{q>p} e_q(r) v_p(n_q): every valuation is one coordinate *minus* a nonnegative combination of the others;
- **G3** superparticular generators, λ_p = (n + 1)/n.

P has G1, G2, G3 and is the only basis with G2 and G3 (n_p = p − 1). R has G1, G2. W has G1, G3 and not G2: its valuations are
v_p = −e_p + (nonnegative combination of the other coordinates) — for p ≥ 5 from (q + 1)/q, and in the block
v_2 = −e_2 + 2e_3 + …, v_3 = e_2 − e_3 + …. So W is the *mirror* of G2, and its natural integral operation is the join.

**Lemma 0 (cone lemma).** ✅ PROVEN. If v_p = e_p − Σ_{q≠p} c_{pq} e_q with all c_{pq} ≥ 0 (G2), the set {e : v(e) ≥ 0} of coordinates
of integers is closed under coordinatewise minimum. If v_p = −e_p + Σ_{q≠p} c_{pq} e_q (W), it is closed under maximum.
*Proof.* Σ_q c_{pq} min(e_q, e′_q) ≤ Σ_q c_{pq} e_q = e_p − v_p(e) ≤ e_p, and likewise ≤ e′_p; so it is ≤ min(e_p, e′_p). Mirror for W. ∎

**Lemma 0′ (twin integers).** ✅ PROVEN (n ≤ 20000). In W, e(2) = (1, 1), e(3) = (2, 1) and e(p) = −δ_p + e(p + 1) for p ≥ 5. Hence every
integer n ≥ 2 has e_2, e_3 > 0 and e_p ≤ 0 for p ≥ 5: n = S(n)/D(n) with S(n) = (3/2)^{e_2}(4/3)^{e_3} the 3-smooth integer obtained by
replacing every prime ℓ ≥ 5 by ℓ + 1 until none is left, and D(n) ∈ A a product of factors (p + 1)/p, p ≥ 5. ℕ ∩ A = {2^i 3^j}.

Implementation: `scripts/twin-lib.wl` (coordinates from the table e(prime), block primes by the inverse 2 × 2 matrix).
Test `scripts/twin-test-lib.wl`: fed with the Pratt basis it agrees with the paclet (coordinates, T, f, ∧, ∨, med) on 1000
rationals; round trips and meet · join = product in all three systems.

## 1. D1 — classification, statement by statement

Checks: `scripts/twin-d1-checks.wl`, output `data/twin-d1-checks-output.txt` (each statement once, to try to refute it; integers
≤ 300, F_60, n ≤ 20000). "Generic" means: the proof uses only the property named.

### 1.1 Table

| | Statement (Pratt) | R | W | needs |
|---|---|---|---|---|
| a | ∧, ∨ = T-conjugated gcd, lcm; homogeneity; (r ∧ s)(r ∨ s) = rs; median identities; metric betweenness | ✅ | ✅ | G0 |
| a′ | r ∧ s ≤ min(r, s) | ✅ | ✅ | G1 |
| b1 | ℕ ⊂ A (integers have e ≥ 0) | ✅ | ❌ only 2^i 3^j; 5 = (3, 2, −1) | G2 |
| b2 | the meet of two integers is an integer | ✅ | ❌ 2 ∧ 5 = 5/3; dual ✅: the *join* of two integers is an integer | Lemma 0 |
| b3 | gcd(a, b) \| a ∧ b ≤ min(a, b) | ✅ | ❌ (b2); a ∧ b ≤ min holds; dual: gcd(a, b) \| a ∨ b ≥ max(a, b) | b2, G1 |
| b4 | a ∧ b = gcd(a, b) ⟺ a \| b or b \| a, else ≥ 2 gcd | ✅ (other proof) | ❌ (b2) | G2 and n_p ≥ 2 for odd p |
| b5 | (ℕ, ≼) is a lattice | ✅ | ❌ 2 and 5 have no common lower bound in ℕ; 5 is minimal; join-semilattice only | G2 |
| c1 | g = med(a, 1 − a, 1), m = a ∧ (1 − a), m ≼ g; integer forms med(k, b, q)/q, (k ∧ b)/q | ✅ | ✅ | G0 |
| c2 | T(k/b) = X/Y, a = f(X)/(f(X) + f(Y)), m = 1/(f(X) + f(Y)), bijection with coprime pairs | ✅ | ✅ | G0 |
| c3 | m ≤ min(a, 1 − a) | ✅ | ✅ | G1 |
| c4 | q·m(a) is an integer (L1: k ∧ b = lcm(B_X, B_Y)) | ✅ | ❌ k ∧ b = B_X B_Y/gcd(A_X, A_Y), integral for 183 of 1101 points of F_60; the join k ∨ b = lcm(A_X, A_Y) is integral | A_n \| n (G2) |
| d1 | n ≼ n + 1 ⟺ n + 1 prime | ❌ ⟺ n + 1 = p prime **and n_p = p − 1** (6 cases ≤ 6000) | ✅ mirrored: n ≼ n + 1 ⟺ n prime or n = 1 | G3 + triangular |
| d2 | 1/q on the side g = 1 − a ⟺ q prime | ❌ ⟺ q prime with n_q = q − 1 (q = 2, 3, 19, 73 ≤ 300) | ❌ no primality statement (2, 3, 4, 5, 7, 10, 13, 19, 25, 37, …); instead 1/(p + 1) lies on the side **g = 1** for every prime p ≥ 5 | d1 and b1 |
| e | rigidity L4 | ✅ | ✅ | G0 |
| f1 | normal form 32.2 item 1 (u = u₁u₂, w = w₁w₂), balance v_ℓ(ψ(Y)) = v_ℓ(ψ(X)) + v_ℓ(c), L2 (B_X/g \| u₁) | ✅ | ✅ | G0 |
| f2 | Lemma 32.1(a), 32.2 items 2–3, "(0, 0) never occurs", "ℓ \| u − w: no S_0" | ✅ | ❌ mirrored: (∞, ∞) never occurs, B_X \| u, B_Y \| w | A_n \| n |
| f3 | primes lie only in S_∞ and S_∗ (ψ(p) is a unit fraction) | ❌ ψ(p) = (p − n_p)/n_p, numerator ≠ 1 for 424 of 430 primes ≤ 3000 | ✅ ψ(p) = 1/p | G3 |
| f4 | 2-adic statements 32.3, 32.4 (odd n > 1 has v_2(ψ(n)) < 0) | ❌ 318 odd n ≤ 3000 with v_2(ψ(n)) ≥ 0, first n = 5 (ψ = 2/3) | ❌ in the meet chart (all odd n > 1 have v_2(ψ) ≥ 0); ✅ verbatim in the join chart | all n_p even |
| g | prime points of the pencil are linear relations between p − 1 and q − 1; Dickson rays | ❌ no linear relation; heuristically finitely many prime pairs per ratio | meet chart: ❌ one prime pair per line, and **every generic line is finite**; join chart: ✅ q + 1 = r(p + 1) | ψ(p) = 1/(p ∓ 1) (G3) |
| h1 | the wedge above the tip is the corner {x ≤ λ, y ≤ λ} | ✅ | ✅ | G0 |
| h2 | A ∩ [1, λ_p] = {λ_p} ∪ {f(X) < λ_p : all primes of X exceed p} | ❌ λ_5 = 5/3 < λ_7 = 7/4 | ✅ | G1, λ_p decreasing |
| h3 | Diophantine bound D2/D5, h ≥ (p − 1)/(2pq) | ✅ as h ≥ 1/(2pq) | ❌ in the meet chart (q·m not integral) | c4 |
| h4 | one-sidedness: x₀ approached from above by x₀λ_P, P → ∞ | ❌ λ_P does not tend to 1 | ✅ | λ_p → 1 |
| t | tripod form (README 36): (k, b, q)/med = (α, β, γ), med(α, β, γ) = 1 | ✅ | ✅ | G0 |
| s | k ∧ b ≥ 2^{min(F(k), F(b))} ≥ min(k, b)^{log 2/log 3} (README 36) | first inequality ✅, second ❌: F(n) ≥ 1 only (F(5) = 1) | ❌ no lower bound at all: 2 ∧ 5^j = 2(5/6)^j → 0; dual ✅ for the join (1.2 s) | G2; all n_p even |

### 1.2 Proofs and counterexamples

**(a), (c1), (c2), (e), (f1), (h1), (t) — G0.** These are statements about ℤ^(primes) with the coordinatewise order, transported by the
group isomorphism e; the proofs of README 21, 35, 36, L2, L4 and D1 (first sentence) never use which basis it is. For L4 the rank
Σ_p e_p is strictly ≼-monotone in any basis. For L2 in general: u₁A_X B_Y + u₂A_Y B_X = wB_X B_Y, divide by g = gcd(B_X, B_Y).
🔬 Backtracking over the classes q = 7, 9, 11, 13, 16: exactly one admissible arrangement in each system.

**General L1.** ✅ PROVEN (F_60, three systems). For a = k/q with pair (X, Y), in any basis:
k ∧ b = lcm(B_X, B_Y)/gcd(A_X, A_Y) and k ∨ b = lcm(A_X, A_Y)/gcd(B_X, B_Y).
*Proof.* (k, b, k ∧ b) ∝ (A_X B_Y, A_Y B_X, B_X B_Y) with gcd(k, b) = 1, and prime by prime
gcd(A_X B_Y, A_Y B_X) = gcd(A_X, A_Y)·gcd(B_X, B_Y) because gcd(A_X, B_X) = gcd(A_Y, B_Y) = 1. ∎
In P and R, A_n | n kills gcd(A_X, A_Y): the meet is integral (c4). In W, B_n | n kills gcd(B_X, B_Y): the join is integral, the meet is
not. **The integrality of the meet chart is the property "the numerator of f(n) divides n", i.e. G2.**

**(b) in R.** b1: e(p) = δ_p + e(n_p), induction. b2: Lemma 0. b3: homogeneity and G1. b4: every n ≥ 2 has e_2(n) ≥ 1 (induction:
e_2(p) = e_2(n_p) and n_p ≥ 2 for odd p), so for coprime a′, b′ ≥ 2 the integer a′ ∧ b′ has e_2 ≥ 1 and is ≥ 2. (The Pratt proof used
v_2(q − 1) ≥ 1, which R does not have; a basis with some n_p = 1, p odd, would violate b4: p ∧ 2 = 1.) b5: the meet is b2; for the join
the integer upper bounds of a, b form a nonempty set (ab is one) closed under ∧ and bounded below, as in README 31.1.
🔬 19701 pairs 2 ≤ a < b ≤ 200: all meets integral, multiples of the gcd, no exception to b4.

**(b) in W.** e(2) = (1, 1), e(5) = (3, 2, −1): 2 ∧ 5 = (1, 1, −1) = 5/3. An integer n ≼ 5 is ≤ 5 and needs 5/n ∈ A, and 5/1, 5/2, 5/3, 5/4 all
have coordinate −1 at 5: 5 is minimal in (ℕ, ≼), and 2 ⋠ 5, 1 ⋠ 5. The join of two integers is an integer by Lemma 0 (2 ∨ 5 = 6,
2 ∨ 625 = 1296 > 2·625). 🔬 Pairs ≤ 200: 2636 of 19701 meets integral, all joins integral.

**(d1).** *Claim.* In a basis with G1 and G2 (so n_p ≤ p − 1, λ_p ≥ p/(p − 1)): if n ≼ n + 1 then n + 1 is a prime p and n_p = p − 1.
*Proof.* (n + 1)/n ∈ A ∖ {1}; let P be the largest prime with nonzero coordinate. By G2, v_P((n + 1)/n) = e_P > 0, so
P | n + 1 and λ_P ≥ P/(P − 1) ≥ (n + 1)/n. The other factors are ≥ 1, so all inequalities are equalities. ∎
In P this is Proposition 5.1; in R it leaves the primes with n_p = p − 1 (🔬 n = 1, 2, 18, 72, 372, 690 up to 6000 = the six such primes).
In W the mirrored proof (P ≥ 5 the largest prime with e_P > 0 now divides n, and (P + 1)/P ≥ (n + 1)/n) gives n = P; if only 2 and 3
carry positive coordinates, (n + 1)/n = (3/2)^i(4/3)^j with i, j ≥ 0 is a ratio of consecutive 3-smooth integers, 2/1, 3/2, 4/3 or 9/8,
and 9/8 = (3/2)(4/3)⁻¹ is excluded. So in W: **n ≼ n + 1 ⟺ n is prime or n = 1** (✅; 🔬 784 = π(6000) + 1 cases to 6000).

**(d2).** In P and R, b1 turns "q − 1 between 1 and q" into q − 1 ≼ q, and d1 finishes. In W integers have coordinates of both signs:
1/q is on the side g = 1 − a iff e_p(q − 1)·e_p(q/(q − 1)) ≥ 0 for all p. For q = p + 1, p ≥ 5 prime, this fails at p (−1 · 1), and
instead med(1, p, p + 1) = p + 1 (at p the coordinates are 0, −1, 0; elsewhere 0, e, e): g(1/(p + 1)) = 1. The converse fails (65
values q ≤ 300 with g(1/q) = 1, 60 of the form p + 1).

**(f2) and the finiteness of twin lines.** In R, Lemma 32.1(a) reads ℓ | A_n ⟹ ℓ | n and ψ(n) ≥ ψ(ℓ) ≥ 1/(ℓ − 1); 32.2 and the two
statements about S_0 follow verbatim with B_n | ∏ n_p^{v_p}. In W the roles are exchanged:

**Proposition 1 (twin lines are finite).** ✅ PROVEN. In the meet chart of W let (X, Y) be a point of the generic line u₁x + u₂y = w
(integers, u₁u₂ ≠ 0). Then B_X | u₁ and B_Y | u₂, and the line has at most C(u₁, u₂) points, a bound that does not depend on w or on N.
On the pencil line c = u/w: B_X | u, B_Y | w, and the only prime pair is (p, q) with c = p/q.
*Proof.* gcd(B_X, B_Y) | gcd(X, Y) = 1, so L2 gives B_X | u₁, B_Y | u₂. Let p ≥ 5 be the largest prime of X: no factor (q + 1)/q with
q | X, q ≠ p, contains p, so p^{v_p(X)} ∥ B_X. Going down the primes ℓ ≥ 5 of X, v_ℓ(B_X) ≥ v_ℓ(X) − Σ_{q>ℓ} v_q(X)v_ℓ(q + 1), so every
v_ℓ(X), ℓ ≥ 5, is bounded in terms of u₁. Write X = X₀2^i3^j; at 2 and 3 the conditions are i ≤ 2j + C and j ≤ i + C′. If 6 ∤ X one of
i, j is 0 and the other is bounded: X lies in a finite set 𝔛(u₁). The same for Y. If 6 | X then 6 ∤ Y (coprime), Y ∈ 𝔛(u₂), and each
Y has one partner (f is injective); likewise if 6 | Y. So the line has at most 2|𝔛(u₁)| + 2|𝔛(u₂)| points. ∎
🔬 All points of F_60 satisfy B_X | u, B_Y | w. Complete enumeration (X ≤ 10⁹): the lines c = 2, 3, 4, 6, 35/6 consist of the vertex
alone; c = 5 has (5, 6); c = 3/2, 5/2, 5/3, 7/5 have their prime pair and nothing else.
So in the twin meet chart there are no long generic lines at all, for a reason that has nothing to do with primes in progressions:
the denominators B_X, which in P are tied to p − 1 and can be shared (gcd(B_X, B_Y) is unrestricted), are in W tied to X itself.

**(f) in the twin join chart.** The join chart (a, (k ∨ b)/q) of W is the meet chart of the reciprocal basis {p/(p + 1)}, read in
x̃ = 1/x = n/∏(p + 1)^{v_p}: 1 − a = x̃/(x̃ + ỹ), (k ∨ b)/q = 1/(x̃ + ỹ). There the numerator of x̃ divides X, ψ̃(p) = −1/(p + 1) is a unit
fraction, p + 1 is even for odd p, and 32.1–32.4 hold with p + 1 for p − 1 and the sign of ψ reversed (the proofs use A_n | n, the
parity of n_p and Δ_p = ±1, nothing else). Its values lie *above* the triangle: (k ∨ b)/q ≥ max(a, 1 − a) (generators < 1), and its integers are not in a cone.
So W carries two charts: a meet chart in the triangle without integrality, and a join chart with the whole local structure
of the Pratt meet chart but with the support on the other side. Jan's chart (the median) is self-dual and is one chart.

**(f3), (f4).** In P and in both charts of W every ψ(p) is a unit fraction; in R almost none. The 2-adic lemma needs n_p even for
all odd p (then v_2(f(n)) = −α(n) < 0 for odd n > 1): true in P and in the join chart of W, false in R (n_5 = 3: ψ(5) = 2/3).

**(g) Dickson rays.** ✅ In any basis f(X₀u) − f(X₀) = f(X₀)ψ(u), so (X₀u, Y₀v) stays on a line through (f(X₀), f(Y₀)) iff
ψ(v)/ψ(u) is constant. With u, v prime: P: (q − 1) = r(p − 1); W join chart: (q + 1) = r(p + 1) — the same Dickson-type
families; W meet chart: q = p/r, one pair, and by Proposition 1 no infinite family of any kind. R: ψ(q) = rψ(p) forces
q = (numerator + denominator of rψ(p)) and n_q = that denominator; 🤔 heuristically (Σ_p 1/(p log p) < ∞, Borel–Cantelli for
independent n_q) finitely many prime pairs for each r; not proved for the fixed seed. Infinite families on generic lines:
P and W-join conjecturally (Dickson), W-meet provably none, R presumably none.

**(h).** h1 is algebra. h2 needs "ℓ ≤ p ⟹ λ_ℓ ≥ λ_p": true for p/(p − 1) and (p + 1)/p, false in R. h3 needs the integrality c4; in R
the numerator 2ps − n_p q is a nonzero integer, h ≥ 1/(2pq) (the factor 2 of D2 uses n_p even). The equality cases of D5,
(k, b) = (pt − 1, pt), are consecutive integers and use G3. h4: in R the λ_P are dense in [1, 2] and nothing is one-sided.

**(s) The size of the meet (README 36).** k ∧ b ≥ λ_2^{min(e_2(k), e_2(b))} needs G2 (all coordinates of the meet ≥ 0) and G1.
- P: F = e_2, F(p) = F(p − 1) = 1 + F((p − 1)/2): the forced factor 2 gives F(n) ≥ log₃ n.
- R: F(p) = F(n_p) and n_p need not be even: only F(n) ≥ 1 (F(5) = F(3) = 1; 🔬 min(F(n) − log₃ n) = −3.2 for n ≤ 20000). So
  k ∧ b ≥ 2, and no power of min(k, b) is guaranteed.
- W: the role of F is played by F′ = e_2 with **F′(p) = F′(p + 1)**, F′(2) = 1, F′(3) = 2, and by G′ = e_3 (G′(2) = G′(3) = 1,
  G′(p) = G′(p + 1)). ✅ F′(n) ≥ log₂ n and G′(n) ≥ log₃ n (same induction: p + 1 is even), i.e. n ≤ S(n); and
  ✅ S(n) ≤ n^{log 6/log 5} with equality at 5^j (induction: S(p) = 2^i S((p + 1)/2^i) ≤ p^θ for p ≥ 17, θ = log 6/log 5, small p
  directly). The meet of two integers is (3/2)^{min F′}(4/3)^{min G′} divided by ∏_{p≥5} λ_p^{max(c_p(k), c_p(b))}, c_p = −e_p ≥ 0:
  k ∧ b ≥ m^{0.847}/(kb)^{0.113}, m = min(k, b) (0.847 = log₂(3/2) + log₃(4/3), 0.113 = log₅(6/5)), and nothing better
  uniformly: 2 ∧ 5^j = 2(5/6)^j < 1 for j ≥ 4. The dual statement is clean: max(k, b) ≤ k ∨ b ≤ S(k) ∨ S(b), so the twin join of two
  integers exceeds the larger one by at most the factor that S exceeds n.
So "an integer is mostly its small coordinates and therefore the meet of two integers is nearly the smaller one" is not a
property of p − 1 alone: its proof needs G2 and a forced factor 2 in n_p, and it has a mirror image in W for the join. Whether the
typical size survives without the forced factor (R) is measured in D2 (H82).

### 1.3 What D1 says before any measurement

1. Everything that defines the objects (lattice, both charts, T, tripod, sides as betweenness, rigidity, types on a line,
   Dickson-ray algebra, wedges) is G0: true in every basis, no Pratt content.
2. One property separates the systems structurally: **G2, "numerator of f(n) divides n"**. It gives ℕ ⊂ A, integral meets, the lattice
   (ℕ, ≼), integral chart values, the Diophantine bound of the diamonds — and it is shared by every basis p/n_p. Its
   mirror image (W) moves all of this to the join and makes the generic lines of the meet chart finite.
3. Pratt-specific within G2 are exactly the statements that use n_p = p − 1: consecutive integers (d1, d2, D5), unit fractions
   ψ(p) and with them the prime rays (f3, g), the parity of n_p (f4, the bound F(n) ≥ log₃ n), and λ_p decreasing to 1 (h2, h4).
   Each of them is shared by the twin, in the join chart or mirrored; none is shared by R.
So the controls separate two questions: R tests "is it G2?", the join chart of W tests "is it the superparticular structure?".

## 2. D2 — pre-registration (H66–H82)

**Systems and charts.** P (anchor), R, W. Meet-type charts: P meet, R meet, W join (the integral chart of W, 1.2 f), W meet (non-integral,
reported, expected degenerate by Proposition 1). Median chart (g = med(k, b, q)/q) in all three. In every chart a point is
(k/q, v/q) with v rational; classes are the denominators q of a; null C permutes the values v inside a class of the half
a < 1/2 and mirrors; null S is the uniform permutation with v ≤ k (P, R, W meet: support m ≤ a) or with v ≥ q − k (W join: its
support (k ∨ b)/q ≥ 1 − a). The comparison is fair in the sense that every statistic is a count of collinear triples of
the same kind of object, invariant under projective maps of the chart, and every null keeps the multiset of values of each
class; it is not like-for-like in the support (W join lies above the triangle), which is why W meet is reported too.
Lines are found from all pairs with a two-modulus hash of the normalised cross product (`scripts/twin-lines.wl`; the
pair-code table of `collinear.wl` overflows for the values of W); ties among the 60 longest lines are all kept, which can change
the ten selected lines relative to probe 11 only inside a tie.

**Runs.**
- `twin-depletion.wl N`, N = 100, 140, 10 replicates per null. Seeds: P uses the seeds of probe 11
  (1100000000 + 10⁷·chart + 10⁶·null + 1000·N + r, r = 1 … 10), so its replicates are the first ten of probe 11; controls
  1200000000 + 10⁷·config + 10⁶·null + 1000·N + r (config 3 … 7 = R meet, R med, W join, W meet, W med; null 1 = C, 2 = S).
  ρ = longest generic line/median over replicates of the null's longest; T1 = median over replicates of the median of
  actual/exact expectation on the replicate's ten longest lines.
- `twin-pencil.wl 2000`: Λ(N) = longest generic line through the vertex, points keyed by max(c, 1/c), c = (b − v)/(k − v); snapshots
  N = 100, 250, 500, 1000, 2000; L_c and the exact null C expectation E_C for c = 2 … 10 at N = 2000; number of prime pairs on these lines.
- `twin-side.wl 400 100 300 1000 20000`: the three side counts for N = 50, 100, 200, 400; θ = log(k ∧ b)/log k over the coprime pairs
  100 ≤ k < b ≤ 300; mean of e_2(n)/log n and the share of log n carried by the 2-coordinate for 1000 ≤ n ≤ 20000.
- Evaluation `twin-eval.wl`, written before the runs.

**Anchors (the run is invalid if one fails).** P reproduces: longest lines 20, 26 (meet), 19, 25 (median); the null maxima of the
first ten replicates of probe 11 exactly, hence ρ; T1 within 0.02 of the archive's first ten replicates (tie rule); Λ = 20, 35, 65,
122, 222; L_c = 222, 218, 185, 178, 195, 154, 99, 157, 155 and E_C = 231.7, …, 60.8 (probe 7); |S_N| = 57, 137, 342, 828; sides 342, 342, 96;
θ quartiles 0.85, 0.91, 0.97; mean F/log n = 1.21.

| | Hypothesis | Confirmed if | Falsified if | Status |
|---|---|---|---|---|
| H66 | Depletion of the longest line is generic in G2: R, meet chart | ρ(C) ≤ 0.80 at N = 100 and 140 | ρ(C) ≥ 0.92 at both | ✅ |
| H67 | the same in the median chart of R | ρ(C) ≤ 0.80 at both N | ρ(C) ≥ 0.92 at both | ✅ |
| H68 | Per-line depletion is generic in G2 | T1(C) ≤ 0.80 at both N in both charts of R | T1(C) ≥ 0.95 at both N in both charts | ✅ |
| H69 | It survives the support-respecting null in R | ρ(S) ≤ 0.85 at both N | ρ(S) ≥ 0.95 at both | ✅ |
| H70 | Depletion in the integral chart of the twin (W join) | ρ(C) ≤ 0.80 and T1(C) ≤ 0.80 at both N | ρ(C) ≥ 0.92 at both | ⏸️ |
| H71 | W meet chart is degenerate (Proposition 1): short actual lines, far below the shuffle | longest generic line ≤ 8 and ρ(C) ≤ 0.5 at both N | longest generic line ≥ 15 at either N | ✅ |
| H72 | Depletion in the (self-dual) median chart of W | ρ(C) ≤ 0.80 at both N | ρ(C) ≥ 0.92 at both | ⏸️ |
| H73 | W meet chart: pencil lines stay bounded | Λ(2000) ≤ 12 and Λ(2000) − Λ(250) ≤ 6 | Λ(2000)/2000 ≥ 0.8 × Pratt's | ✅ |
| H74 | Linear growth of the longest pencil line is generic for integral charts | (Λ(2000)/2000)/(Λ(500)/500) ≥ 0.78 in R meet and in W join | ≤ 0.60 in either | ✅ |
| H75 | The structure of p − 1 (prime rays, unit fractions) sets the level: R is lower | Λ(2000)/2000 in R ≤ 0.5 × Pratt's 0.111 | ≥ 0.8 × Pratt's | ⏸️ |
| H76 | W join (same local structure, p + 1) reproduces the Pratt level | Λ(2000)/2000 ≥ 0.8 × Pratt's | ≤ 0.5 × Pratt's | ✅ |
| H77 | The weak line c = 8 is a 2-adic effect (needs all n_p even): D8 = L_8/√(L_7 L_9), Pratt 0.64 | D8 ≤ 0.78 in W join and D8 ≥ 0.90 in R | D8 ≤ 0.78 in R, or D8 ≥ 0.90 in W join | ❌ |
| H78 | The enrichment of pencil lines over null C (probe 7; Pratt geometric mean of L_c/E_C over c = 4 … 10 is 1.87) is generic | ≥ 1.4 in R | ≤ 1.1 in R | ❌ |
| H79 | \|S_N\| ~ N^{1.3} is generic: R | the three local exponents (50 → 100 → 200 → 400) lie in [1.05, 1.55] | overall exponent 50 → 400 outside [0.9, 1.7] | ✅ |
| H80 | the same in W | as H79 | as H79 | ✅ |
| H81 | g = 1 is the rarest side (the owner of the largest prime of k, b, q cannot be the middle one, and q is the largest number) | count(g = 1) < count(g = 1 − a) at N = 200 in R and in W | count(g = 1) > count(g = 1 − a) in one of them | ✅ |
| H82 | "The meet of two integers is nearly the smaller one" is generic | median θ ≥ 0.80 in R and in W | median θ ≤ 0.60 in R and in W | ⏸️ |

D8 is evaluated only if L_7, L_9 ≥ 30 in the chart. A chart whose null C median longest line at N = 100 is below 12 is flagged
"short lines" and its ρ is not interpreted. Reported without hypothesis: integrality share of the values, moved share, the
actual sets' own top lines against E_C, line families, Λ's winning c, the profile L_c/E_C and its rank correlation with Pratt's,
prime pairs on c = 2 … 10, θ in W (share of meets < 1), 2-coordinate shares.

**What "generic" and "Pratt-specific" would look like.** Depletion: generic = ρ, T1 in R and in W join within about 0.1 of Pratt's
0.67–0.72; Pratt-specific = ratios ≥ 0.92. Pencil growth: generic = Λ/N flat from 500 to 2000 in R; level tied to p − 1 = R at
most half of Pratt's with W join at Pratt's level; level generic = both ≥ 0.8 of it. Side: generic = exponent near 1.3 in both
controls. Size of the meet: generic = median θ ≥ 0.8 in both.

**Priors (from D1; and from the debug runs listed below, which I have seen).**
- H66–H70, H72: confirmed. By L4 (G0) the ratio measures how far a shuffle leaves the lattice support, and R, W have the same kind
  of support; I know no step in which p − 1 would enter. If R showed ρ ≥ 0.92 the session's 0.7 would be a Pratt fact — the
  outcome that would surprise me most.
- H71, H73: confirmed (Proposition 1; the open part is only how the bound grows with the height of the lines present at N).
- H74: confirmed (README 26: with integral values of size ≤ N a small-height line is hit with probability ≍ 1/N; G2 only).
- H75, H76: uncertain. Pratt lines exceed the null expectation up to 2.5-fold and prime pairs are part of them; I expect R below
  Pratt but not by half (inconclusive band), W join near Pratt.
- H77: 60 % confirmed. In R the prime 2 is like any other prime, so 8 should not be weaker than 7 and 9.
- H78: no firm prior.
- H79–H81: confirmed for R; W uncertain (integers have coordinates of both signs).
- H82: W ≥ 0.8 (S(n) ≥ n dominates), R between 0.6 and 0.8 (no forced factor 2, generators not tending to 1): inconclusive expected.

**Debug runs before this pre-registration (all below the test sizes; seen by me).**
- `twin-test-lines.wl`, N = 30, 40: the hash line table reproduces `collinear.wl` (maxima, histograms, top lines) on the Pratt
  charts for the actual set and one shuffle; general E_S and S sampler equal to the originals; join-chart S: exact expectation
  against 4000 draws (1.44 vs 1.43, 1.56 vs 1.54).
- `twin-depletion.wl 30 2` (2 replicates): longest actual/null C median: P meet 9/10, P med 8/11, R meet 7/9, R med 7/9.5, W join 9/12,
  W meet 3/8, W med 9/11.5. Again with 3 replicates at N = 30, 40 to test the evaluation script (depletion part, archive stubbed):
  ρ(C) = 1, 0.92 (P meet), 0.67, 0.91 (P med), 0.78, 0.75 (R meet), 0.70, 0.82 (R med), 0.75, 0.75 (W join), 0.43, 0.57 (W meet), 0.82, 0.73 (W med).
  The pencil and side parts of the evaluation script were not executed before the runs.
- `twin-pencil.wl 60`: Λ(60) = 11 (P), 9 (R), 12 (W join), 4 (W meet). A first version counted no prime pairs in the join chart
  (reciprocal convention), fixed.
- `twin-side.wl 30 10 30 100 300`: sides at N = 30: (31, 31, 4), (30, 30, 0), (36, 36, 20) for P, R, W; median θ for 10 ≤ k < b ≤ 30: 0.87, 0.76,
  0.94; share of the 2-coordinate (100 ≤ n ≤ 300): 0.84, 0.69, 0.67.
- D1 checks (`twin-d1-checks.wl`) as listed in section 1.
- Timing of the line table at N = 140 on synthetic data (random integer values on the half of F_140, no chart of any system):
  24 s and 1.8 GB per point set.
The thresholds of H66–H82 were fixed before these runs except H71's "ρ(C) ≤ 0.5", added after the N = 30 debug showed that the
shuffle of the W meet chart has much longer lines than the chart itself.

### Results (D2)

Outputs `data/twin-depletion-N100/N140.{m,txt}`, `data/twin-pencil-N2000.m`, `data/twin-pencil-output.txt`, `data/twin-side-N400.m`,
`data/twin-side-output.txt`, `data/twin-evaluation.txt` (the pre-registered evaluation, unchanged). No hash collision in any line table.

**Anchors ✓ (all).** P: longest lines 20, 26 and 19, 25; the null maxima of the first ten replicates of probe 11 are reproduced
exactly, and so are ρ and T1 (the tie rule changed nothing); Λ = 20, 35, 65, 122, 222; L_c and E_C equal to probe 7; \|S_N\| = 57, 137, 342,
828; sides 342, 342, 96; θ quartiles 0.848, 0.912, 0.967; mean F/log n = 1.213.

**Depletion** (pairs are N = 100, 140; 10 replicates; ρ, T1 as defined above).

| chart | integral values | longest actual | null C median | ρ(C) | T1(C) | ρ(S) | T1(S) | own top lines, actual/E_C |
|---|---|---|---|---|---|---|---|---|
| P meet | 1, 1 | 20, 26 | 28, 37.5 | 0.71, 0.69 | 0.69, 0.66 | 0.75, 0.72 | 0.77, 0.74 | 1.18, 1.31 |
| P median | 1, 1 | 19, 25 | 28.5, 37.5 | 0.67, 0.67 | 0.70, 0.66 | | | 1.19, 1.11 |
| R meet | 1, 1 | 18, 22 | 28.5, 37 | 0.63, 0.59 | 0.63, 0.61 | 0.67, 0.60 | 0.68, 0.66 | 0.88, 0.85 |
| R median | 0.998, 0.997 | 17, 22 | 24.5, 32.5 | 0.69, 0.68 | 0.56, 0.60 | | | 1.23, 1.24 |
| W join | 1, 1 | 31, 43 | 35.5, 51.5 | 0.87, 0.83 | 0.73, 0.71 | 0.78, 0.76 | 0.80, 0.78 | 1.15, 1.13 |
| W meet | 0.12, 0.09 | 5, 5 | 14, 17.5 | 0.36, 0.29 | 0.16, 0.13 | 0.48, 0.38 | 0.21, 0.14 | 3.7, 6.9 |
| W median | 0.98, 0.98 | 25, 36 | 30.5, 45 | 0.82, 0.80 | 0.78, 0.66 | | | 0.98, 1.00 |

- **H66 ✅, H67 ✅, H68 ✅, H69 ✅.** In the random basis the longest line is 0.59–0.69 of the shuffle's, the per-line ratio 0.56–0.63,
  and the support-respecting null changes little (0.60–0.67). The depletion is at least as strong as in the Pratt basis.
  🔬 one seed, two N, 10 replicates.
- **H70 ⏸️.** W join: ρ(C) = 0.87, 0.83 (between the thresholds), but T1(C) = 0.73, 0.71 and ρ(S) = 0.78, 0.76 are at the Pratt level. The
  per-line depletion is there; the longest line is less short. Its lines are much longer in absolute terms (43 against 26 at
  N = 140, nine of its ten longest lines are of family B).
- **H71 ✅.** W meet: the longest generic line has 5 points at both N, the shuffle's 14 and 17.5; no "short lines" flag was
  raised (the shuffles have long lines, the chart does not). This is Proposition 1 seen numerically: 88–91 % of the values are
  non-integral, and the actual arrangement puts no three points on a line of small height.
- **H72 ⏸️.** W median: ρ(C) = 0.82, 0.80, T1(C) = 0.78, 0.66; a depletion, weaker than Pratt's at N = 100.

**Pencil through a = 1/2** (N = 100, 250, 500, 1000, 2000).

| chart | Λ(N) | Λ/N | growth ratio 2000 : 500 | L_c, c = 2 … 10 (N = 2000) | L_c/E_C | prime pairs among the points, c = 2 … 10 |
|---|---|---|---|---|---|---|
| P meet | 20, 35, 65, 122, 222 | 0.200, 0.140, 0.130, 0.122, 0.111 | 0.85 | 222, 218, 185, 178, 195, 154, 99, 157, 155 | 0.96, 1.11, 1.53, 1.64, 1.97, 1.91, 1.48, 2.25, 2.55 | 21, 32, 22, 13, 23, 21, 6, 12, 15 |
| R meet | 11, 26, 51, 94, 177 | 0.110, 0.104, 0.102, 0.094, 0.088 | 0.87 | 167, 177, 125, 123, 93, 86, 57, 104, 85 | 0.70, 0.89, 0.99, 1.15, 0.86, 1.09, 0.83, 1.45, 1.35 | 2, 2, 1, 1, 1, 0, 1, 2, 0 |
| W join | 17, 45, 88, 163, 322 | 0.170, 0.180, 0.176, 0.163, 0.161 | 0.92 | 312, 322, 285, 257, 163, 179, 93, 100, 143 | 1.46, 1.88, 2.47, 2.62, 2.32, 2.58, 1.82, 2.04, 2.98 | 25, 32, 23, 14, 25, 15, 11, 12, 16 |
| W meet | 4, 5, 5, 6, 7 | 0.040, 0.020, 0.010, 0.006, 0.004 | 0.35 | 1, 1, 1, 2, 1, 2, 1, 1, 2 | 0.1–0.4 | 0 |

- **H73 ✅.** W meet: Λ = 4, 5, 5, 6, 7; the longest lines have c = 533/5, 1021/13 (large numerators, as Proposition 1 requires:
  B_X | u). The lines c = 2, 3, 4, 6, 8, 9 are the vertex alone, c = 5, 7, 10 have one more point each.
- **H74 ✅.** Growth ratios 0.87 (R) and 0.92 (W join) against 0.85 (P): linear growth of the longest pencil line needs only
  integral chart values. Without them (W meet) there is no growth at all.
- **H75 ⏸️.** R: Λ(2000)/2000 = 0.0885 = 0.797 × Pratt's, 0.003 below the "level generic" threshold 0.8 and far above 0.5. The
  longest lines (c = 2, 3) of R are 0.75–0.81 of Pratt's; for c ≥ 4 they are 0.48–0.69 of Pratt's.
- **H76 ✅.** W join: Λ(2000)/2000 = 0.161, 1.45 × Pratt's.
- **H77 ❌.** D8 = 0.64 (P), 0.60 (R), 0.70 (W join): the line c = 8 is weak in the random basis too, where 2 is not a special
  prime and odd n can have v_2(ψ(n)) ≥ 0. My prediction from D1 (f4) was wrong; the weakness of c = 8 is not a consequence
  of the 2-adic structure 32.3. (E_C has a shallow dip of its own, 0.89, 0.92, 0.88 of its neighbours.)
- **H78 ❌.** Geometric mean of L_c/E_C over c = 4 … 10: 1.87 (P), 2.38 (W join), **1.08 (R)**. In the random basis the pencil
  lines carry what a shuffle puts on them; in the two superparticular systems they carry about twice that. Prime pairs
  are 5–15 % of the points in P and W join and ≈ 1 % in R, so the excess is not the prime pairs themselves: without them
  P still has 1.3–2.3 times E_C on c = 4 … 10.
- Descriptive: rank correlation of the profile (L_2, …, L_10) with Pratt's: 0.87 (R), 0.78 (W join). R's longest non-integer
  lines are c = 3/2 (126) and 5/3 (119).

**Sides of the median triangle; size of the meet.**

| | \|S_N\|, N = 50, 100, 200, 400 | local exponents | sides g = a, 1 − a, 1 at N = 200 | θ quartiles (min) | meets < 1 | e_2(n)/log n | share of log n in the 2-coordinate |
|---|---|---|---|---|---|---|---|
| P | 57, 137, 342, 828 | 1.27, 1.32, 1.28 | 342, 342, 96 | 0.85, 0.91, 0.97 (0.63) | 0 | 1.21 | 0.84 |
| R | 57, 144, 420, 1094 | 1.34, 1.54, 1.38 | 420, 420, 36 | 0.70, 0.78, 0.85 (0.42) | 0 | 0.98 | 0.68 |
| W | 67, 153, 379, 914 | 1.19, 1.31, 1.27 | 379, 379, 222 | 0.93, 0.96, 0.98 (0.82) | 0 | 1.64 | 0.66 (as (3/2)^{e_2}) |

- **H79 ✅ by the letter** (1.544 against the bound 1.55), **H80 ✅.** Overall exponents 50 → 400: 1.29 (P), 1.42 (R), 1.26 (W).
- **H81 ✅.** g = 1 is the rarest side in both controls; in W it is much more frequent (222) than in P (96), in R rarer (36).
- **H82 ⏸️**, as expected: median θ = 0.78 (R), 0.96 (W), against 0.91 (P). The meet of two integers of comparable size is
  "nearly the smaller one" in all three systems; most so in the twin, least in the random basis, whose minimum over
  the range is 0.42 against the Pratt bound 0.63. In this range no twin meet is below 1 (the examples 2 ∧ 5^j need very
  unequal sizes).

**Reading.**
1. The depletion ("0.7") is generic for prime-over-integer bases: the random member has it, a little stronger. By L4 (G0) it
   measures how far a shuffle leaves the lattice support, and the support of R is of the same kind. Nothing about p − 1.
2. What the shuffle comparison measures at the other end is integrality: where the chart values are not integers (W meet)
   the actual set has no long lines at all (provably), while its shuffles have them.
3. The one measured quantity in which the random basis differs in kind from the Pratt basis is the **excess of the
   pencil lines over the shuffle** (probe 7): ≈ 1.9 in P, ≈ 2.4 in W join, ≈ 1.1 in R. Both systems that have it have ψ(p) a
   unit fraction and Dickson-type prime pairs; the system without it has neither. The prime pairs are a minority of the
   points, so "prime rays" is too narrow a name: the composite points on the same lines carry the excess too.
4. Linear growth, the shape of the profile in c including the weak c = 8, and the exponent of |S_N| are generic.

**Caveats.** One random seed; N ≤ 140 for the lines and ≤ 2000 for the pencil; "generic" means "also in one random member of
G2 and/or in the twin", not "in every basis". R keeps n_p ≥ p/2 (generators in (1, 2]); a family with small n_p would have
large generators and may differ. H75 landed 0.003 below a threshold. The weaker ρ(C) of W join is not explained (different
support, longer lines of family B). Probe 10's census (primes of u·w against u − w) and probe 11c (fixed lines to N = 1600)
were not repeated in the controls.

**Deviations.** (1) The evaluation script's pencil and side parts were executed for the first time on the test data; they ran
unchanged. (2) A debug run of the D1 checks (an exponential backtracking over the class q = 31, later reduced to q ≤ 16) survived a
first kill and ran for about a minute next to the two test runs, and before that next to debug and timing runs: three kernels
instead of two; it wrote nothing. (3) Scope reduced before the pre-registration at the coordinator's request: one random seed,
N = 100 and 140, 10 replicates, pencil to N = 2000, sides to N = 400.

## 3. D3 — verdict table

Evidence levels: ✅ proof in section 1; 🔬 numerical, with range; "untested" where neither.

| Finding of the session | Verdict | Evidence |
|---|---|---|
| Lattice, T-conjugated gcd, homogeneity, medians, metric (notes 2; README 14, 21) | generic (G0) | ✅ 1.2 a |
| Meet of integers is an integer, gcd \| a ∧ b ≤ min, equality iff divisibility, (ℕ, ≼) lattice (Prop. 2.1(iii), 31.1) | generic for prime-over-integer bases (G2); fails in the twin, where the join takes over | ✅ 1.2 b; 🔬 19701 pairs |
| Both charts as lattice polynomials; T(k/b) = X/Y; m = 1/(f(X) + f(Y)) (21, 35) | generic (G0) | ✅ |
| Tripod form (36) | generic (G0) | ✅; 🔬 F_60, three systems |
| n ≼ n + 1 ⟺ n + 1 prime; 1/q on the side ⟺ q prime (notes 5.1, README 35) | Pratt-specific (G2 with n_p = p − 1); mirrored in the twin (n prime), absent in R | ✅ 1.2 d; 🔬 n ≤ 6000 |
| Side predicate, forms 1–5 (35) | generic (G0) | ✅ |
| Rigidity L4; denominator matching L2; ray bound L3 | generic (G0); the numerator bound in L3 needs G2 | ✅ |
| Primitive triple L1, k ∧ b = lcm(B_X, B_Y) | G2; general form lcm(B)/gcd(A) | ✅ 1.2; 🔬 F_60 |
| Normal form and types on a pencil line (32.1) | item 1 generic; items 2–3 G2; "prime pairs are the type u₁ = w₁ = 1" needs unit fractions (P, W) | ✅ |
| Local balance, strata, "no S_0 at ℓ \| u − w" (32.2) | balance generic; exclusions G2 (mirrored in W meet: B_X \| u, finite lines) | ✅ Proposition 1 |
| 2-adic statements (32.3) | need all n_p even: P and W join; false in R | ✅; 🔬 318 odd n ≤ 3000 in R |
| Dickson rays (22) | algebra generic; infinite prime families only for ψ(p) = 1/(p ∓ 1) (conjecturally); none in W meet (proved) | ✅ / 🤔 for R |
| Diamonds: wedge = corner; description of A ∩ [1, λ_p]; bound D2/D5; equality cases | generic / needs λ_p decreasing (P, W) / G2 / G3 | ✅ 1.2 h; rates untested in the controls |
| Ionescu's order = ≼ on primes; non-distributivity of (ℕ, ≼) | statements about the Pratt basis itself | untested in the controls |
| "0.7": longest line against null C, both charts | **generic** (R: 0.59–0.69); W join 0.83–0.87, W median 0.80–0.82 | 🔬 N = 100, 140, 10 replicates, one seed |
| Per-line depletion on the null's top lines (T1), and against the support-respecting null | **generic** (R: 0.56–0.63; S: 0.60–0.68; W join 0.71–0.73, S 0.76–0.80) | 🔬 same |
| Depletion on fixed lines up to N = 1600 (probe 11c) | untested beyond N = 140 | — |
| Linear growth of the longest pencil line | **generic for integral charts** (R, W join); absent without integrality (W meet, bounded) | 🔬 N ≤ 2000; ✅ Proposition 1 |
| Pencil lines above the shuffle expectation (probe 7: up to 2.5×) | **specific to the superparticular systems** (P 1.87, W join 2.38; R 1.08) | 🔬 N = 2000, c = 4 … 10, one seed |
| Level Λ/N of the longest pencil line | mixed: R 0.80 of Pratt, W join 1.45 | 🔬 N = 2000 |
| Dependence of the lengths on the primes of u·w, not of u − w (probe 10) | untested directly; profile in c generic in shape (rank correlation with Pratt's 0.87, 0.78), weak c = 8 **generic** (0.60, 0.70 against 0.64), so not a 2-adic effect of p − 1 | 🔬 c = 2 … 10 only |
| \|S_N\| ~ N^{1.3} | **generic** (1.42 in R, 1.26 in W); levels within a factor 1.3 | 🔬 N ≤ 400 |
| Size of the meet (36): F(n) ≥ log₃ n, k ∧ b ≥ min(k, b)^{0.63} | bound: needs G2 and a forced factor 2 (P; mirrored for the join in W); typical size large in all three (θ = 0.91, 0.78, 0.96) | ✅ 1.2 s; 🔬 12259 pairs |

**Where the Pratt-specific content is.** (i) Consecutive integers: n ≼ n + 1 ⟺ n + 1 prime and what follows from it (the
primality corollary of section 35, K_p, the equality cases of D5). (ii) Unit fractions ψ(p) = 1/(p − 1): prime pairs as linear
relations, and — the only *number* that separates the systems — pencil lines at about twice the shuffle expectation, composite
points included. (iii) The forced factor 2 of p − 1: F(n) ≥ log₃ n and the lower bound for the meet. Each of the three is shared
by the twin basis in mirrored form; what only the Pratt basis has is these three together with ℕ ⊂ A and a chart inside the
triangle. Not Pratt-specific: the lattice and both charts, rigidity, the 0.7 against the shuffle, the linear growth of lines,
the weak line c = 8, the exponent 1.3.
