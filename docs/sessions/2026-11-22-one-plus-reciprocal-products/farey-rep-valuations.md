# p-adic valuations of Rep over the Farey sequence

**Provenance:** Jan, 2026-11-24: "neuměl bys prosím určit p-adické valuace následujícího součinu?"

```wolfram
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a]
seq[n_] := Rep[Drop[FareySequence[n], 1]] // FactorInteger
```

P(n) := Rep[F_n ∖ {0}] = ∏ (h + k)/h over reduced h/k with 1 ≤ h ≤ k ≤ n.
**State of this file:** §1 (proofs) written first and checked by `scripts/60_farey_rep_valuations.wl`
(`data/60_output.txt`), which also showed integrality for n ≤ 80 (unexpected, post hoc). §2 pre-registered before
`scripts/61_farey_integrality.py`; §3 holds its results.

## 1. Closed form ✅

**Step.** P(k)/P(k−1) = ∏_{h<k, (h,k)=1} (k + h)/h (for k = 1: 2). The numerators are the m ∈ (k, 2k) prime to k and the
denominators the m ∈ (0, k) prime to k. With ∏_{m ≤ N, (m,k)=1} m = ∏_{d|k} (d^{⌊N/d⌋} ⌊N/d⌋!)^{μ(d)} (Möbius over the
common divisor) the powers of d cancel:

  P(k)/P(k−1) = ∏_{d | k} C(2k/d, k/d)^{μ(d)}.

**Product.** Putting k = jd and summing μ(d) over d ≤ n/j:

  P(n) = ∏_{j=1}^{n} C(2j, j)^{M(⌊n/j⌋)},  M = Mertens function, M(x) = Σ_{d ≤ x} μ(d).

**Valuations.** With κ_p(j) = v_p(C(2j, j)) = the number of carries when j + j is added in base p (Kummer):

  v_p(P(n)) = Σ_{j ≤ n} M(⌊n/j⌋) κ_p(j).

Equivalently, by Legendre, v_p(P(n)) = Σ_{i≥1} W(n, p^i) with
W(n, m) = Σ_{j ≤ n, j mod m ≥ m/2} M(⌊n/j⌋) = #{coprime h ≤ k ≤ n : m | h + k} − #{coprime h ≤ k ≤ n : m | h}.

**Consequences.**
- p > 2n: v_p = 0. n < p ≤ 2n: v_p = n − (p − 1)/2 (pairs h + k = p; checked n ≤ 200).
- A step k with p | k contributes nothing to v_p (no m prime to k is divisible by p).
- Example n = 10: 2⁵ 3² 5 7 11⁵ 13⁴ 17² 19.

Checks (`data/60_output.txt`): product formula n ≤ 80, step formula k ≤ 80, valuation formula for the first 15 primes
and n ≤ 60, step vanishing p ≤ 13 and k ≤ 300. Not checked in the literature; products of Farey fractions and their
link to the Mertens function are a known theme (the formula is one Möbius inversion), so no claim of novelty.

## 2. Pre-registered hypotheses (before `scripts/61_farey_integrality.py`)

Post hoc observation (script 60): P(n) is an integer for n ≤ 80, although M(⌊n/j⌋) < 0 for many j and the single steps
are not integers (P(4)/P(3) = 35/3).

- **H1 🤔** P(n) is an integer for all n; test n ≤ 3000, all primes p ≤ 2n.
- **H2 🤔 (stronger)** W(n, m) ≥ 0 for every m ≥ 2 (prime power or not), n ≤ 400: among coprime pairs h ≤ k ≤ n, at
  least as many have m | h + k as have m | h. Falsified by any negative value; if it holds, look for an injection.

## 3. Results

`scripts/61_farey_integrality.py` → `data/61_output.txt` (its n = 10 and n = 30 valuations agree with script 60);
post hoc `scripts/62_farey_nonintegral.wl` (direct check with Jan's code) and `scripts/63_farey_nonintegral_list.py`
→ `data/62_output.txt`, `data/63_output.txt`.

- **H1 ❌.** P(n) is an integer for n ≤ 274, but Denominator[P(275)] = 29, directly from Jan's `Rep` and
  `FareySequence` (P(274) has denominator 1); the formula gives v₂₉(P(275)) = −1 as well. Up to 3000, 2136 values of n are
  non-integral: 5 % of [1, 500], 50 % of [501, 1000], 84 % and 89 % of the next two blocks of 500, and 99–100 % of
  [2001, 3000]. The most negative valuation is v₈₃(P(2946)) = −24. Integrality is a small-n effect.
- **Where the denominators sit (post hoc).** Only primes 29 ≤ p ≤ 199 occur for n ≤ 3000, always with p/n between 0.027 and
  0.106. Small primes (p ≤ 23) never: v_p(P(n)) gets many carry terms and stays positive in this range.
  *Heuristic, not tested:* for p > √(2n), v_p = W(n, p) = Σ_{j mod p ≥ p/2} M(⌊n/j⌋). The j > n/2 give +1 each,
  while the j just below p see M on (n/p, 2n/p], which is negative for most arguments of size about 10–40. Mid-size
  primes balance the two.
- **H2 ❌.** W(40, 3) = −1 (first failure; W(400, 3) = −5, and n ≤ 2000 reaches W(1840, 127) = −15). So the per-m
  inequality fails long before integrality, and the injection idea is dead; for n < 275 the higher powers p^i
  compensate.

**Answer to Jan.** v_p(P(n)) = Σ_{j≤n} M(⌊n/j⌋) κ_p(j), with κ_p(j) the number of carries in j + j in base p; P(n) =
∏ C(2j, j)^{M(⌊n/j⌋)}. It is not always an integer: first exception n = 275 (29 in the denominator).

## 4. Prime n; the valuation as a Wolfram function (Jan: "myslel jsem … pro *prvočíselný* argument … dáš mi prosím ten uzavřený tvar pro valuaci jako wolfram funkci?")

`scripts/64_valuation_function.wl`, `data/64_output.txt`. Not pre-registered: the question was decided by the
non-integral list of §3 (419 and 421 are in it) before any new computation; the script only confirms it.

- **❌ Integral for prime n.** P(419) has denominator 29³ (directly from Jan's code; formula v₂₉ = −3). All primes n < 419
  give integers. Up to 3000, 283 of the 430 primes give non-integral P(n): 419, 421, 449, 479, 541, …; the last prime with
  integral P(n) is 1951. Being prime gives no protection; nothing in the formula singles out prime n (the steps P(k)/P(k−1)
  for prime k are C(2k, k)/2, but the product runs over all k ≤ n).
- **Function** (fast form: M(⌊n/j⌋) is constant on O(√n) blocks of j; Σ_{j≤x} κ_p(j) = Σ_i (⌊x/m⌋⌊m/2⌋ +
  max(0, x mod m − ⌈m/2⌉ + 1)), m = p^i, from κ_p(j) = Σ_i [j mod p^i ≥ p^i/2]):

```wolfram
mertensTable[n_] := Accumulate[MoebiusMu[Range[n]]];
carrySum[p_, x_] := Module[{s = 0, m = p},
  While[m <= 2 x, s += Quotient[x, m] Quotient[m, 2] + Max[0, Mod[x, m] - Ceiling[m/2] + 1]; m *= p]; s];
fareyRepValuation[p_?PrimeQ, n_Integer?Positive, M_: Automatic] := Module[{m = If[M === Automatic, mertensTable[n], M],
    j = 1, q, j2, s = 0},
  While[j <= n, q = Quotient[n, j]; j2 = Quotient[n, q]; s += m[[q]] (carrySum[p, j2] - carrySum[p, j - 1]); j = j2 + 1]; s];
fareyRepFactorInteger[n_Integer?Positive] := With[{m = mertensTable[n]},
  Select[{#, fareyRepValuation[#, n, m]} & /@ Prime[Range[PrimePi[2 n]]], #[[2]] != 0 &]];
```

  Checks: equals the direct sum Σ_j M(⌊n/j⌋) κ_p(j) (primes ≤ 2n, n ≤ 200), equals `FactorInteger[P[n]]` for n ≤ 80,
  `Product[Binomial[2j, j]^M(⌊n/j⌋)]` equals P(n) for n ≤ 80. Timing: n = 10⁴ in 6.4 s (min v₂₈₁ = −66),
  n = 10⁵ in 162 s (min v₈₃ = −741), against ~1 min for n = 10⁴ with the direct sum.
