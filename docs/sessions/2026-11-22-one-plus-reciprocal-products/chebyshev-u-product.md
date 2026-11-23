# ∏ (1 + 1/U_n(x)) = 1/(1 − q): Jan's golden-ratio limit, with proof

**Provenance:** Jan, 2026-11-23:

```wolfram
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a]
Table[Rep[ChebyshevU[#, 3/2] & /@ Range@k], {k, 21}] // ListPlot[#, GridLines -> {Automatic, {GoldenRatio}}] &
```

("ověříš prosím ještě tuhle limitu?"). Not pre-registered: the claim is Jan's, the proof below was written before
the check `scripts/56_chebyshev_u_product.wl` (output `data/56_output.txt`) was run, and the check only confirms it.
Mathematica's `Product[1 + 1/ChebyshevU[n, 3/2], {n, 1, Infinity}]` stays unevaluated.

## 1. Statement

For real x > 1 put q = x − √(x² − 1) ∈ (0, 1) (so x = (q + 1/q)/2). Then

  ∏_{n=1}^{N} (1 + 1/U_n(x)) = (1 − q^{N+2}) / ((1 − q)(1 + q^{N+1})),

  ∏_{n=1}^{∞} (1 + 1/U_n(x)) = 1/(1 − q) = (1 + √((x + 1)/(x − 1)))/2.

The partial products increase to the limit, with relative error ≈ q^{N+1}(1 + q).

**Jan's case x = 3/2:** q = φ^{−2}, U_n(3/2) = F_{2n+2} (3, 8, 21, 55, …), limit 1/(1 − φ^{−2}) = φ. The partial products
are F_{N+2}/F_{N+1} for even N and L_{N+2}/L_{N+1} for odd N (4/3, 3/2, 11/7, 8/5, 29/18, 21/13, …): every other one is
a continued-fraction convergent of φ, but only those below φ. Relative error 3.5·10⁻⁵, 2.3·10⁻⁹, 1.0·10⁻¹⁷ at
N = 10, 20, 40. In Fibonacci language: ∏_{n≥2} (1 + 1/F_{2n}) = φ (literature: §5).

## 2. Proof ✅

U_n(x) = (q^{−(n+1)} − q^{n+1})/(q^{−1} − q) = q^{−n}(1 − q^{n+1})(1 + q^{n+1})/(1 − q²), and

  U_n(x) + 1 = q^{−n} (1 + q^n)(1 − q^{n+2}) / (1 − q²)

(expand: (1 + q^n)(1 − q^{n+2}) = (1 − q^{2n+2}) + q^n(1 − q²)). So

  1 + 1/U_n = [(1 + q^n)/(1 + q^{n+1})] · [(1 − q^{n+2})/(1 − q^{n+1})],

and both brackets telescope: ∏_{n=1}^{N} = (1 + q)/(1 + q^{N+1}) · (1 − q^{N+2})/(1 − q²). ∎

Checked exactly (RootReduce) for x ∈ {3/2, 2, 5/3, 7, 11/10, 3, 101/100}, N ≤ 25, and as the q-series identity
∏_{n≥1} (1 + q^n(1 − q²)/(1 − q^{2n+2})) = 1/(1 − q) to O(q⁴⁰). In hyperbolic form, with x = cosh θ, the factor is
[sinh((n+2)θ/2)/sinh((n+1)θ/2)] · [cosh(nθ/2)/cosh((n+1)θ/2)].

## 3. Siblings from the same factorisation

- **✅ Minus sign.** U_n − 1 = q^{−n}(1 − q^n)(1 + q^{n+2})/(1 − q²), so ∏_{n≥1} (1 − 1/U_n(x)) = (1 − q)/(1 + q²).
  At x = 3/2: ∏_{n≥2} (1 − 1/F_{2n}) = φ/3 (checked to 20 digits, FullSimplify).
- **Chebyshev T, no telescoping.** 2T_n(x) = q^{−n}(1 + q^{2n}) and 2T_n + 1 = q^{−n}(1 − q^{3n})/(1 − q^n), so
  ∏_{n≥1} (1 + 1/(2T_n(x))) = (q³; q³)_∞ / ((q; q)_∞ (−q²; q²)_∞), a quotient of infinite q-Pochhammer products
  ((a; q)_∞ = ∏_{k≥0}(1 − a q^k), Wolfram `QPochhammer[a, q]`). Checked to 25 digits at x = 3/2 (value 1.6643765972…).
  Here the shifts do not cancel, so nothing collapses to an elementary number.
- **Same limit as Cantor's doubling product.** README §14: ∏_{k≥0} (1 + q^{2^k}) = 1/(1 − q), and
  √((x+1)/(x−1)) = ∏_{k≥0}(1 + 1/T_{2^k}(x)). So 1/(1 − q) is reached both by U_n over *all* n (linear convergence, rate q)
  and by T_{2^k} over *doubling* indices (quadratic convergence), and the limit here is (1 + that ⊕-square root)/2.

## 4. Where Rep can be evaluated symbolically (answer to Jan: "nabízí se ještě jiné zajímavé symbolické reprezentace?")

Analogy with `ContinuedFractionK`, which Wolfram evaluates when the partial quotients are polynomial in k (the
answers are ratios of hypergeometric or Bessel functions):

1. **a_n polynomial in n → Gamma functions.** ∏ (a(n) + 1)/a(n) is a quotient of Gamma values at the roots of a and
   a + 1 (Weierstrass product). Wolfram's `Product` does this: ∏ (1 + 1/n²) = sinh(π)/π; when the roots differ by
   integers it telescopes to a rational, ∏ (1 + 1/(n(n+2))) = 2.
2. **a_n a Lucas sequence (U_n(x), T_n(x), Fibonacci, Pell, …) → q-Pochhammer quotients**, q = the smaller root.
   Elementary exactly when the factors of a_n + 1 and of a_n cancel up to shifts, as for U_n ± 1 (§2–3). Wolfram's
   `Product` does not find this; writing a_n and a_n + 1 as products of (1 ± c q^m) does.
3. **a_n doubly exponential (a_{n+1} ≈ a_n², Cantor's condition)** → Cantor's infinite products, rational iff
   eventually a_{n+1} = a_n² (README §1), square roots via T_{2^k} (§14).

Other "Fold" representations of the same kind, by the gate of CLAUDE.md:

- **Engel expansion** x = 1/a₁ + 1/(a₁a₂) + 1/(a₁a₂a₃) + …, a nondecreasing, i.e. the fold
  `Fold[(1 + #1)/#2 &, 0, Reverse@a]`. A real alternative with a different symbolic class (e − 1 has Engel digits
  1, 2, 3, …); see `docs/learning/engel-expansion.md`. Its alternating twin is the **Pierce expansion**. Both are
  greedy algorithms like Cantor's product, so they suit the same "digits of a real number" questions.
- **Cantor series** x = Σ d_k/(b₁⋯b_k) (mixed radix, also Cantor 1869): the additive counterpart of the product.
- *Considered and rejected:* nested radicals and power towers. They have no ⊕ or product structure and do not answer
  the question of which a_n can be evaluated.
- Speculative, would need a check before pursuit: classify the integer Lucas-type sequences a_n for which ∏(1 ± 1/a_n)
  is elementary (cancellation of q-Pochhammer shifts). §2–3 suggest U_n ± 1 and few others; nothing tested beyond these.

## 5. Literature, and the product as a Farey path (Jan: "ten dvojí teleskop asi známý je? … ve fibonacci jde jako součin, ale maticový 2x2?")

`scripts/57_farey_chain_view.wl`, `data/57_output.txt`. Jan's form of the identity, checked for n = 0..60:
∏_{k=1}^{2n}(1 + 1/U_k(3/2)) = F_{2n+2}/F_{2n+1}, ∏_{k=1}^{2n+1}(1 + 1/U_k(3/2)) = L_{2n+3}/L_{2n+2}.

**Literature (quick search, 2026-11-23).**
- Melham–Shannon (cited in Adegoke, Fibonacci Quarterly 55(4), 2017, arXiv 1702.08321, copy in `papers/`; Adegoke
  derives infinite Fibonacci/Lucas products by telescoping arctanh identities at powers of 1/φ):
  ∏_{k≥1} (F_{2k+2} + 1)/(F_{2k+2} − 1) = 3. This is exactly the quotient of our two products, φ / (φ/3).
  So the identity class is known; whether ∏(1 + 1/F_{2n}) = φ on its own is stated there was not checked line by line.
- Azarian (Int. Math. Forum 2021) cites ∏_{i≥1} (1 + (−1)^{i+1}/F_{i+1}²) = φ as known: the same φ, with the
  convergents instead of Jan's chain (see below).
- Sondow (arXiv 1106.4246), after Tachiya: ∏ (1 + 1/F_{2^n+1}) = 3/φ, the doubling-index version (Cantor-type).
- The general-x statement with q is the standard q-series telescoping; no claim of novelty.

**The 2×2 matrix and the scalar product are the same information, projected.** For fractions p/q < p′/q′,

  (p′/q′)/(p/q) = 1 + (p′q − pq′)/(pq′),

so a chain r₀ < r₁ < … is a Rep with integer digits a_N = p_{N−1} q_N whenever consecutive members have determinant
p′q − pq′ = 1 (Farey neighbours). The determinant is what the 2×2 matrix of the pair (numerators, denominators) carries.
Jan's chain 1, 4/3, 3/2, 11/7, 8/5, 29/18, … has all consecutive determinants 1 (checked to N = 40) and digits
p_{N−1}q_N = U_N(3/2). It consists of the even convergents F_{2j+2}/F_{2j+1} of φ (those below φ) with their mediants
L_{2j+1}/L_{2j} = (F_{2j} + F_{2j+2})/(F_{2j−1} + F_{2j+1}) inserted between them: a monotone path in the Farey graph.
The ordinary matrix product of the continued fraction [1; 1, 1, …] gives all convergents, alternating around φ; as a
Rep their digits are r_{N−1}/(r_N − r_{N−1}) = (−1)^{n+1} F_{n+1}² (1, −4, 9, −25, …), i.e. Cassini's determinant
(−1)^n turns into a sign, and the product is Azarian's identity above.

*Self-adversarial.* Every increasing sequence r_N is trivially a product of its own ratios; the only content is
integrality of the digits, which is the unimodularity of consecutive pairs. The product form is not faster (error
q^{N+1} per factor, the same rate φ^{−2} per step as the convergents). What it gives: commutativity (factors can be
regrouped, e.g. into ⊕-sums, README §10), one-sided monotone approximation, and a closed form for every x > 1.
Speculative, not pursued: which monotone Farey paths to a quadratic irrational give Lucas-type digits (Jan's path refines
each edge of the lower convergent chain by one mediant; for partial quotients > 1 the semiconvergents would enter).

## 6. General x, Jan's points, and the reverse direction (Jan: "co by z produktu vzniklo … nešlo by naopak … efektivněji spočítat Chebyshev? … umíme limity obecně spočítat?")

`scripts/58_general_x.wl`, `data/58_output.txt`.

- **✅ Partial products as functions of x.** With y = cosh(θ/2) = √((x+1)/2) (half angle),
  P_N(x) = U_{N+1}(y) / (2 T_{N+1}(y)), a rational function of x (U_{N+1}, T_{N+1} have the parity of N+1, so only y² enters):
  P_1 = (2x+1)/(2x), P_2 = 2x/(2x−1), P_3 = (4x²+2x−1)/(2(2x²−1)). Checked symbolically for N ≤ 12. This is §1 in
  hyperbolic form: sinh((N+2)θ/2)/sinh(θ/2) = U_{N+1}(y), cosh((N+1)θ/2) = T_{N+1}(y).
- **✅ Limits in general**: (1 + √((x+1)/(x−1)))/2 = 1/(1 − q) for every x ∉ [−1, 1], including x < −1 and complex x,
  with q the root of q² − 2xq + 1 = 0 of modulus < 1 (U_n(x) + 1 = 0 would need |q| = 1, so no factor vanishes).
  Jan's points: x = 5/4 → 2 (q = 1/2), x = 4/3 → (1 + √7)/2; also x = 2 → (1 + √3)/2, x = −3/2 → (5 + √5)/10, x = 2i checked
  to 12 digits. x = 1 diverges (P_N = (N+2)/2); on (−1, 1) q lies on the unit circle and the factors oscillate.
- **Rational limits** exactly when (x+1)/(x−1) is a rational square, i.e. q rational, x = (q + 1/q)/2: q = 1/n gives
  x = (n²+1)/(2n) and limit n/(n−1) (5/4 → 2, 5/3 → 3/2, 17/8 → 4/3, …); q = 2/3 gives 13/12 → 3.
- **Reverse direction, killed by the channel check.** The limit at x is one algebraic number, a function of q only; it
  does not depend on n, so it carries no information about any single U_n(x) (many sequences have the same product).
  The partial products do carry U_{N+1}/T_{N+1} at the half angle, but computing P_N already costs N factors U_1 … U_N,
  while U_n(x) itself costs O(log n) by doubling (2×2 matrix powers) or the closed form in q. Knowing φ, (1 + √7)/2 or 2
  at a few points does not shorten that; the identity runs one way usefully: from Chebyshev to the limit.
