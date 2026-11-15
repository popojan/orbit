# The descent limit of n/(n+1): a Sylvester analogue D^(M), and which rules have closed forms

**Date:** 2026-10-09
**Origin:** egypt branch `divisor-descent`, `--descent` after the divisor-residue step of OpenAI's
[*Short Egyptian fractions*](https://github.com/openai/math/blob/main/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf)
(2026; [Lean formalization](https://github.com/openai/math/blob/main/lean/docs/025.md)); egypt write-up in `doc/divisor-descent.md`.
**Question (Jan):** the `--descent` expansions of n/(n+1) are "almost the same": the leading terms stabilise one after another and then stop changing. Can the whole sequence n/(n+1), n → ∞, be formalised? Is the sum of the limit 1? How much freedom is there in the rules? Is there a closed form for some rule other than Sylvester's?

## Construction (established in the egypt session, before this folder)

The descent step: for a remainder u/(MQ) and t | M,
u/(MQ) = 1/((M/t)z) + h/(zMQ), z = ⌈Qt/u⌉, h = uz − Qt = (−Qt) mod u; take the t with the smallest h
(ties: smaller t). egypt uses M = lcm(p_K#, b), K = ⌈bits(a)/3⌉ ∈ [4, 16], so K = 16 for n ≥ 2⁴⁵.

**Limit object.** n/(n+1) = 1 − ε, ε = 1/(n+1). Write d = M/t. Candidates are either d | p_K# (a finite set
independent of n; t = d'·c gives M/t = p_K#/d') or d ≥ (n+1)/p_K# (h ≈ whole remainder, never minimal
for large n). The remainder is R_k − ε with exact rational R_k (the ε coefficient stays 1, every term is
ε-free), the normalised residue is h = (zR − 1/d) − zε with z = ⌈1/(dR)⌉, one more when 1/(dR) is an
integer, and the choice is the lexicographic argmin (leading part, then ε part, then larger d) of
finitely many affine functions of ε. So for fixed M:

- **Prefix convergence.** There is a sequence D₁, D₂, … (independent of n) and N_k such that for
  n ≥ N_k the descent of n/(n+1) starts with 1/D₁, …, 1/D_k. Rigorous up to two checks: the large-d
  exclusion, and that the distinctness test never changes the argmin.
- **The sequence is infinite.** h = 0 would need zε = 0.
- **Σ 1/D_k = 1, assuming the descent never stalls.** R_k decreases to some L ≥ 0. If L > 0, then
  D_k = z_k·d_k ≤ d_k(1/(d_k R_k) + 1) ≤ 1/L + M, so infinitely many distinct D_k would be bounded.
  Hence L = 0.
- **Values** (egypt's K = 16, M = p₁₆# = 53#): D^(16) = 2, 3, 7, 43, 1833, 122655, 315491000,
  2546233327458184, 15103821525005386115267, … (bits 2, 2, 3, 6, 11, 17, 29, 52, 74, 144, 287). After
  11 terms, 1 − Σ = 2^−573. The remainders are 1/2, 1/6, 1/42, 1/1806 (Sylvester's), then 3/367822.
- **Finite n** (n = 2^b + 12345, b = 46…196): the expansion is D₁ … D_{k−1}, then a transition term
  D_k(n) = D_k + D_k²/n·(1 + o(1)) (measured ratio 1.0000 for most b ≥ 88), then an n-dependent tail.
  k is the first index with D_k² ≳ n, so the stable prefix grows like log₂log₂ n. There are exceptions
  near the thresholds: b = 76, 82, 94 lose one term.
- **Other M** (min h): p₈# gives 2, 3, 7, 44, 935, 78546, …; 12! gives 2, 3, 7, 44, 945, 41600, …;
  lcm(1..30) gives 2, 3, 7, 44, 928, 214370, …. The tie-break never fired (0 ties in 9 steps, both rules).
  The rule "smallest new remainder h/z" instead of "smallest h" gives exactly Sylvester's sequence
  2, 3, 7, 43, 1807, 3263443, … for every M tested.

## Derived before the runs: where closed forms come from

**Unit-fraction invariant.** If the remainder is 1/m and the rule takes 1/(m+a), the new remainder is
a/(m(m+a)). It is again a unit fraction 1/m' exactly when a | m², with m' = m(m+a)/a. Three natural
choices give the three classical infinite expansions of 1:

| a | m' | terms | expansion of 1 |
|---|---|---|---|
| 1 | m² + m | m+1 = Sylvester s_k (s' = s² − s + 1) | 1/2 + 1/3 + 1/7 + 1/43 + … (greedy) |
| m | 2m | 2m | 1/2 + 1/4 + 1/8 + … |
| m² | m + 1 | m(m+1) | 1/2 + 1/6 + 1/12 + … = Σ 1/(k(k+1)) |

A constant a = c with c | m_k² for all k only rescales Sylvester (c = 2: m_k = 2·(s_k − 1)). Sylvester's
"closed form" is this recurrence. The Aho–Sloane form s_k = ⌊E^(2^k) + ½⌋ needs the constant E, which
is computed from the sequence itself. A rule has a closed form of this kind only if it preserves an
invariant such as "remainder = 1/m". min h breaks it at step 5 for M = 53# (written before the runs; result 2 shows that it returns and locks in).

**The family h/z^α.** With r' = h/z the new remainder, the score is h/z^α = r'·z^(1−α).

- **α ≥ 1.** d = 1 (the greedy candidate) has both the smallest r' (its term 1/⌈1/R⌉ is the largest
  admissible unit fraction) and the largest z, so it minimises r'·z^(1−α). The whole ray α ≥ 1 gives
  Sylvester.
- **α < 1, near 1.** While the sequence is Sylvester's (remainder 1/m − ε), a rival term m+j (j ≥ 2,
  rival d, Sylvester's own d') wins iff
  j(m+1)/(m+j) < ((m+1)·d / ((m+j)·d'))^(1−α) ≤ M^(1−α). The left side is ≥ 2(m+1)/(m+2) ≥ 4/3, so
  Sylvester is kept for every α ≥ α₀(M) = 1 − log₂(4/3)/log₂ M (0.9936 for 53#).
- **Below α₀.** Rivals need d > 2^(1/(1−α))·d'. Per step that happens with heuristic probability about
  Σ_{d | M, d > 2^(1/(1−α))} d^(−α), so deviations become generic once α < 1 − 1/log₂ M. At m = 1806
  (the step from 1/1806) the rivals are 1820 = 910·2 (d = 910 = 2·5·7·13, z = 2), which wins for α < 0.38,
  and 1833 (d = 1833, z = 1), which wins for α < 0.334. So at 53# the 5th term should switch from
  1807 to 1820 at α ≈ 0.38.
- **α → −∞.** The score prefers z = 1, so the rule is the divisor greedy over d | M with z = 1, until
  that is exhausted.

## Hypotheses (written before runs 01–02)

| | hypothesis | status |
|---|---|---|
| H1 | α ≥ 1 gives Sylvester's sequence for M = p₈# and 53# (checked at α = 1, 1.5, 2, 4) | ✅ p₈# and 53#, α = 1, 3/2, 2, 4: Sylvester for all 8 terms (run 01) |
| H2 | for 53#, α ∈ [0.995, 1) gives Sylvester for the first 8 terms (α₀ = 0.9936) | ✅ α = 0.995, 0.999: Sylvester for all 8 terms (run 01) |
| H3 | for 53#, the 5th term is 1807 for α > 0.38 and 1820 just below 0.38 (rival 910·2); α = 0 gives 1833 (the min-h sequence) | ✅ 5th term 1820 for α ∈ {0.2, 0.3, 0.33, 0.37}, 1807 at α = 0.39; α = 0 gives 1833, α = −1 also 1833 (run 01) |
| H4 | every tested α < 0.98 leaves Sylvester's sequence within 8 terms for 53#, and no tested α < α₀ keeps unit-fraction remainders for more than two steps after it leaves Sylvester's sequence (no new closed form in the family) | ❌ both parts. α = 0.9, 0.95, 0.98 keep Sylvester for 8 terms (the threshold 1 − 1/log₂M is necessary, not sufficient). Unit-fraction remainders do persist after leaving (3 of 3 at α = 1/2, 5 of 5 for p₈#, α = 0), and run 04 shows the sequences end in a Sylvester recurrence: closed forms exist (results 2–4) |
| H5 | egypt's default without bisection (`-l` ≥ n) on n/(n+1) is exactly the telescoping a = m² member: one CF tuple (1, 1, 1, n), terms k(k+1), k = 1..n | ✅ n = 1 … 1000: raw tuple (1, 1, 1, n), terms k(k+1) (run 02) |
| H6 | egypt `-l 2` on n/(n+1) starts with powers of two 2, 4, …, 2^j (the a = m member), and j grows without bound with n | ✅ powers of two 2 … 2^j, j = 1, 2, 2, 3, 4, 5, … 12 for n = 10¹ … 10³⁰, about log₂n/8 (linear in log n, not log log n) (run 02) |

### Added after run 03, before runs 04–05

Run 03 showed a_k = 1 from some step on (p₄#, p₆#, p₈#, 12!). Derivation: if the remainder is 1/m − ε and
M | m, then for every d | M the quotient m/d is an integer, so z = m/d + 1 and h = z/m − 1/d = 1/m: all
candidates tie on the leading part. The ε part (larger z) picks d = 1, so the term is m+1 and the new
remainder is 1/(m(m+1)), whose denominator is again divisible by M. By induction the tail is
D' = D² − D + 1 forever. For the score h/z^α the same tie gives (1/m)·z^(−α): α > 0 also picks d = 1,
while α < 0 picks d = M, the term m + M and m' = m(m+M)/M, i.e. y = m/M with y' = y² + y.

| | hypothesis | status |
|---|---|---|
| H7 | min h: for p₄#, p₆#, p₈#, p₁₀#, p₁₂#, 12!, lcm(1..30) and 53#, the remainder reaches 1/m − ε with M \| m within 13 terms; from then on D' = D² − D + 1, and D_{k+j} = ⌊θ^(2^j) + ½⌋ with θ = lim (D_{k+j} − ½)^(2^−j) | ✅ all eight, 53# after 9 terms (run 04) |
| H8 | α < 0 (−1, −½; p₄#, p₆#, p₈#): after lock-in the terms are M·(y_j + 1) with y' = y² + y | ✅ all six (run 05) |

## Results

1. **The ray α ≥ α₀(M) is a single sequence, Sylvester's** (H1, H2; derivation above). Below α₀ the 5th
   term at 53# switches to 1820 for α < 0.38 and to 1833 at α = 0 (H3), as computed by hand from the
   two rivals.
2. **Every tested rule ends in a Sylvester recurrence (lock-in).** Under min h the sequence D^(M) is a
   finite "kick" phase followed by D' = D² − D + 1 once M divides the reciprocal of the remainder:

   | M | kick phase | lock-in m (multiple of M) |
   |---|---|---|
   | p₄# | 2, 3, 7, 45 | 630 = 3M |
   | p₆# | 2, 3, 7, 44, 1001, 12015 | 1602M |
   | p₈# | 2, 3, 7, 44, 935, 78546 | 106M |
   | p₁₀# | 2, 3, 7, 46, 493, 24035, 2565420, 56070674661 | 485945847062M |
   | 12! | 2, 3, 7, 44, 945, 41600, 87091200 | 26M |
   | 53# (egypt's K = 16) | 2, 3, 7, 43, 1833, 122655, 315491000, 2546233327458184, 15103821525005386115267 | 411767080036911544545175M |

   Per step, a_k = D_k − m_k (when the remainder is 1/m_k): p₈# gives 1, 1, 1, 2, 11, 6, 1, 1, …;
   p₆# gives 1, 1, 1, 2, 77, 3, 1, …; 12! gives 1, 1, 1, 2, 21, 20, 604800, 1, …. 53# leaves the unit
   fractions at step 5 (a = 27 ∤ 1806²) and returns at step 8 (run 03).
3. **Closed form for the egypt limit D^(16).** The nine kick terms above, then for j ≥ 0:

   D_{10+j} = ⌊θ^(2^j) + ½⌋, θ = 1.3419142627012707498362056205215445755677751…·10⁴³,
   equivalently D_{10} = m + 1 = 13419142627012707498362056205215445755677751 and D' = D² − D + 1.

   The exact finite identity 1 = Σ_{k≤9} 1/D_k + 1/m holds with M | m (run 05). This is the same kind of
   closed form as Sylvester's, which is the case M ∈ {1, 2} (lock-in at once, θ = E² = 1.5979…, Vardi's
   E = 1.2640847353…). θ is computed from the sequence, as Vardi's constant is.
4. **α < 0** ends in M times a Sylvester sequence: y' = y² + y, terms M(y + 1). From y = 1 these are
   literally M·(2, 3, 7, 43, 1807, …) (p₄#, α = −1, run 05).
5. **egypt's CF modes realise the other two classical members** (H5, H6). Unbisected, n/(n+1) is the
   telescoping Σ 1/(k(k+1)) (a = m²). `-l 2` starts with the binary 1/2 + 1/4 + … (a = m), with a stable
   prefix that grows like log₂n/8, against log₂log₂n for the descent.

6. **Combining the steps gives closed forms that Sylvester lacks** (H9, H10). Sylvester's step is
   y ↦ y² + ¼ (c = ¼), which is not integrable. Doubling before or after it moves the conjugacy invariant
   to c = 0 (power map) or c = −2 (Chebyshev), the only quadratics with explicit iterates. Three new
   expansions of 1 with a direct formula for the k-th term:
   - B,S: 1 = Σ_{k≥0} [2/(5^(2^k) − 1) + 2/(5^(2^k) + 1)] = 1/2 + 1/3 + 1/12 + 1/13 + 1/312 + 1/313 + …
     (telescopes, since 2/(y−1) + 2/(y+1) = 4/(y−1) − 4/(y²−1));
   - S,B: 1/2 + 1/4 + 1/5 + 1/40 + 1/41 + 1/3280 + 1/3281 + …, with m_k = (3^(2^k) − 1)/2;
   - B,B,S: 1/2 + 1/4 + 1/5 + 1/40 + 1/80 + 1/81 + 1/12960 + 1/25920 + 1/25921 + …, with
     m_k = (L_(6·2^k) − 2)/16 (Lucas numbers, λ = φ⁶).

   All have doubly exponential terms like Sylvester's, but explicit ones.

7. **The defect in the limit** (H11–H15). Along the sequence the kick phase never heals: it is frozen
   into the rate constant E_M < E (ln E_M/ln E = 0.39–0.86 at lock-in for the moduli computed). As
   M = p_K# grows, it moves to later indices, at the first Sylvester number not dividing M:
   the 4th term for K ≤ 13, the 5th for 14 ≤ K ≤ 33, the 6th for 34 ≤ K < π(3263443). It also costs less:
   ln D₇/2⁷/ln E ≤ 0.86 for K ≤ 33 against 0.88–0.96 for K ≥ 34. The K → ∞ limit rule is "minimise
   (T − m)/rad(T)", which follows Sylvester exactly while the s_j are squarefree. So **if Sylvester's
   sequence is squarefree (open; true for s₀ … s₈), lim_K D^(p_K#) is Sylvester's sequence**. The converse
   needs one beating term T in s_j + 2 … s_j + p − 1; that holds unless that whole range is
   non-squarefree, which is not ruled out. The first
   deviation, if any, would sit at the first square factor. For lcm(1..N) and N! the limit is Sylvester
   unconditionally. This is a reformulation, not a tool: seeing the deviation at index j needs
   p_K ≥ the largest prime factor of s_j, i.e. factoring s_j.

**Answer to "is any other closed form excluded":** no. Closed forms of Sylvester's kind come from an
invariant (remainder 1/m with M | m) that the min-h and h/z^α rules eventually reach for every M tested.
The family a | m² (Sylvester a = 1, binary a = m, telescoping a = m²) shows that other invariants give
other closed forms. What is not closed is the kick phase (finitely many terms) and the constant θ.

**Open.** (i) Does lock-in occur for every M and every α? It was proved here only *after* it happens; the
kick phase is finite in all 8 + 6 + 2 runs. (ii) The rigour gaps of the prefix theorem (large-d
exclusion, distinctness). (iii) For finite n, the transition-term law D_k(n) = D_k + D_k²/n.

## Follow-up: combining the three steps (hypotheses written before run 06)

**Question (Jan):** the three sequences of unit fractions (telescoping, binary, Sylvester) all sum to 1,
each in its own regular way. Can combining them give a new object? Sylvester has only the recurrence,
not a direct formula for the k-th term, right?

**Steps on the unit-remainder invariant** (remainder 1/m → term 1/(m+a) → remainder 1/m'):
T: a = m², m' = m+1 (term m(m+1)); B: a = m, m' = 2m (term 2m); S: a = 1, m' = m² + m (term m+1).
Any word over {T, B, S} is an Egyptian expansion of 1/m₀ with distinct, increasing terms.

**Derivation.** A word with exactly one S per period has a quadratic period map P(m) = Am² + Bm + C,
affinely conjugate (v = Am + B/2) to v ↦ v² + c with c = AC + B/2 − B²/4. Among quadratics only
c = 0 (power map, v_k = v₀^(2^k)) and c = −2 (Chebyshev, v_k = λ^(2^k) + λ^(−2^k) with λ + 1/λ = v₀) have
iterates in closed form. S alone gives c = ¼ (Sylvester: y = m + ½, y' = y² + ¼, the cusp of the
Mandelbrot set), so Sylvester has none beyond the Aho–Sloane/Vardi form, whose constant is computed
from the sequence. Composing S with an affine step L(m) = pm + q first gives c = pq + p/2 − p²/4:

| word (left to right) | period map | c | closed form from m₀ = 1 |
|---|---|---|---|
| S | m² + m | ¼ | none (Vardi) |
| B, S | 2m(2m+1) | 0 | v = 4m+1 = 5^(2^k): m_k = (5^(2^k) − 1)/4 |
| S, B | 2m(m+1) | 0 | v = 2m+1 = 3^(2^k): m_k = (3^(2^k) − 1)/2 |
| B, B, S | 4m(4m+1) | −2 | v = 16m+2 = L_(6·2^k) (Lucas, λ = φ⁶ = 9 + 4√5): m_k = (L_(6·2^k) − 2)/16 |
| T, S | (m+1)(m+2) | 5/4 | none expected |
| B, B, B, S | 8m(8m+1) | −12 | none expected |

| | hypothesis | status |
|---|---|---|
| H9 | the words B,S, S,B and B,B,S from m₀ = 1 give distinct increasing terms with unit remainders, partial sums → 1, and match the closed forms above for k ≤ 8. Explicitly: B,S gives terms (5^(2^k) ∓ 1)/2, i.e. 1 = Σ_k [2/(5^(2^k) − 1) + 2/(5^(2^k) + 1)]; S,B gives 2, 4, 5, 40, 41, 3280, …; B,B,S gives 2, 4, 5, 40, 80, 81, 12960, 25920, 25921, … | ✅ all three, k ≤ 8; B,S also as the identity 1 − Σ_{k≤6} = 4/(5^(2^7) − 1) (run 06) |
| H10 | among the words of length ≤ 4 over {T, B, S} with exactly one S, c ∈ {0, −2} only for the rotations of B,S and B,B,S | ✅ 49 words, c ∈ {0, −2} exactly for B,S, S,B and B,B,S, B,S,B, S,B,B (run 06) |

## Follow-up: the kick phase as a defect, M → ∞ (hypotheses written before run 07)

**Question (Jan):** the finite prefix (kick phase) is a defect, but maybe an interesting one. What happens
to it in the limit? (Read here as M → ∞, and along the sequence.)

**Reformulation (derived).** With remainder R − ε, a term T > 1/R is reachable with divisor d iff
d | gcd(T, M) and d > T − 1/R; the normalised residue is (TR − 1)/d, so the best d is G = gcd(T, M).
min h therefore picks the T minimising (TR − 1)/gcd(T, M), subject to gcd(T, M) > T − 1/R; ties go to
the larger z = T/G. For R = 1/m this is (T − m)/(m·gcd(T, M)). Because gcd(T, M) ≤ T, the scan over T
can stop once (TR − 1)/T exceeds the best value, so huge M (no divisor list) are cheap.

**Consequences (derived).**
- If m+1 | M, then T = m+1 is the unique minimiser: every d ≤ m gives ≥ 1/d ≥ 1/m, and every d ≥ m+1
  gives (d − m)/d. So D^(M) follows Sylvester while s_j | M.
- **M = p_K#, K → ∞:** gcd(T, p_K#) → rad(T), so the limit rule minimises (T − m)/rad(T). That gives
  m+1 exactly when m+1 = s_j is squarefree. So if Sylvester's sequence is squarefree (open), then
  lim_K D^(p_K#) = Sylvester termwise (proved, given the prefix theorem). Conversely, at a non-squarefree
  s_j = p²·r (p ≥ 5), any T = m+i, 2 ≤ i < p, with i/rad(T) < 1/rad(m+1) beats it; a squarefree m+2 does
  (2/(m+2) < p/(m+1)). That such a T exists is near-certain but not proved (CRT allows long runs of
  non-squarefree numbers), so the converse holds only up to this gap. The defect is pushed to infinity,
  or it stops at the first square factor.
- **M = lcm(1..N) or N!:** gcd(T, M) = T for T ≤ N, so the limit is Sylvester unconditionally.
- **Along the sequence:** after lock-in D_N ≈ E_M^(2^N) with E_M = θ_M^(2^−L) (L the first tail index),
  and Curtiss's optimality of Sylvester gives E_M ≤ E. The kick phase is frozen into the rate constant and
  never heals. Measured so far: ln E_M/ln E = 0.86 (p₄#), 0.59 (p₆#), 0.69 (p₈#), 0.41 (p₁₀#),
  0.47 (p₁₂#), 0.39 (12!), 0.51 (lcm(1..30)), 0.41 (53#).

| | hypothesis | status |
|---|---|---|
| H11 | the gcd scan reproduces the exhaustive D^(M) for p₈#, 12! and 53# (9 terms) | ✅ p₈#, 12! fully; 53#: the scan agrees on the 7 terms it reaches and stops at the window cap once T ≫ M; the divisor path reproduces all 9 (run 07) |
| H12 | D^(p_K#) agrees with Sylvester exactly up to the first s_j ∤ p_K# and deviates there: j = 4 for K ≤ 13, j = 5 for 14 ≤ K ≤ 33 (139 = p₃₄), j = 6 for K = 34, 100, 1000 (s₆ = 3263443 is prime, p₂₃₄₉₄₀ or so) | ✅ prefix 3 (next 45/44/46) for K = 4, 8, 13; prefix 4 (next 1820/1833/1829/1817) for K = 14, 16, 20, 33; prefix 5 (next 3263477, 3263477, 3263477, 3263445) for K = 34, 50, 100, 1000 (run 07) |
| H13 | D^(lcm(1..N)) agrees with Sylvester up to the first s_j ∤ lcm(1..N): j = 5 for N = 50, j = 6 for N = 139 and N = 10⁴ | ✅ prefix 4 for N = 50 (next 1813), prefix 5 for N = 139 and 10⁴ (next 3263477, 3263445) (run 07) |
| H14 | s₀ … s₈ are squarefree (known factorizations), so the radical rule gives Sylvester for at least 9 terms | ✅ s₀ … s₈ squarefree (sympy factorint) (run 07) |
| H15 | the rate defect ln E_M/ln E (at the 12th term) is larger, i.e. closer to 1, when the kick comes later: K ≥ 34 above every K ≤ 33 value | ✅ in the computable form only. The 12th term cannot be reached for K ≥ 20 (T ≫ M needs all 2^K divisors), so the comparison is at N = 7: K ≤ 33 give 0.58–0.86, K ≥ 34 give 0.881, 0.881, 0.881, 0.963. N = 7 understates the final loss (53#: 0.65 at N = 7, 0.41 at lock-in) (run 07) |

## Notes

`descent-limit-notes.tex` → `descent-limit-notes.pdf` (OpTeX, 4 pages): a readable summary of this session, each statement labelled proved / sketch / numerical, with the literature check (OEIS: none of the kick sequences listed, searched again 2026-11-15 also from mid-sequence windows; of the explicit families only (3^(2^k) − 1)/2 is there, as A059918; Kamio 2025 for the generalized Sylvester tails; Vardi 1991 and later tables on squarefreeness; Odoni's bound confirmed in A000058). Compile with `for i in 1 2 3; do optex descent-limit-notes.tex; done`.

## Scripts

- `scripts/01_alpha_family.wl`: limit descent of 1 − ε with score h/z^α over the divisors of M.
- `scripts/02_cf_closed_forms.wl`: egypt's CF modes on n/(n+1) (needs the egypt binary).
- `scripts/03_unit_steps.wl`: each step as 1/m → 1/(m+a), a_k and a_k | m_k².
- `scripts/04_lock_in.wl`: lock-in step, seed m and Aho–Sloane constant θ for ten M.
- `scripts/05_tails.wl`: the exact identity for 53#, and the α < 0 tails.
- `scripts/06_combined_words.wl`: words over T, B, S; closed forms and the invariant c.
- `scripts/07_kick_limit.py`: min h as a gcd scan over terms T (huge M), and as a divisor scan (2^K ≤ 65536); the kick under M → ∞.

Every `.wl` has its `.out` next to it (wolframscript, 2026-10-09).
